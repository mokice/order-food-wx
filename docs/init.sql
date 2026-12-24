-- ============================================================
-- 碰个饭 · 数据库建表脚本（MySQL 8.0+）
-- 依据：docs/数据库与后台设计.md（共 23 张表）
-- 字符集 utf8mb4，引擎 InnoDB
-- ============================================================
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ------------------------------------------------------------
-- 模块 A：用户
-- ------------------------------------------------------------

-- A1 用户表
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id`          bigint      NOT NULL AUTO_INCREMENT COMMENT '主键 = user_id',
  `openid`      varchar(64) NOT NULL COMMENT '微信 openid，登录唯一标识',
  `nick`        varchar(100) DEFAULT NULL COMMENT '昵称',
  `avatar`      varchar(500) DEFAULT NULL COMMENT '头像 URL',
  `cover`       varchar(500) DEFAULT NULL COMMENT '个人封面（个人主页顶部）',
  `sex`         varchar(10)  DEFAULT NULL COMMENT '男 / 女',
  `city`        varchar(50)  DEFAULT NULL COMMENT '城市',
  `bio`         varchar(255) DEFAULT NULL COMMENT '个性签名',
  `phone`       varchar(20)  DEFAULT NULL COMMENT '手机号（编辑资料可见）',
  `love`        int          NOT NULL DEFAULT 0 COMMENT '当前爱心值余额',
  `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_openid` (`openid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- A2 超管表（单账号）
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin` (
  `id`            bigint      NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username`      varchar(50) NOT NULL COMMENT '登录账号',
  `password_hash` varchar(255) NOT NULL COMMENT '密码哈希',
  `create_time`   datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='超管表（单账号）';

-- ------------------------------------------------------------
-- 模块 B：菜品（共有，带创建人）
-- ------------------------------------------------------------

-- B1 菜品分类表
DROP TABLE IF EXISTS `dish_category`;
CREATE TABLE `dish_category` (
  `id`   bigint      NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(50) NOT NULL COMMENT '分类名',
  `sort` int         NOT NULL DEFAULT 0 COMMENT '排序',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='菜品分类表';

-- B2 菜品表
DROP TABLE IF EXISTS `dish`;
CREATE TABLE `dish` (
  `id`          bigint       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name`        varchar(100) NOT NULL COMMENT '菜名',
  `category_id` bigint       NOT NULL COMMENT '分类ID → dish_category.id',
  `cover`       varchar(1000) DEFAULT NULL COMMENT '菜品图片数组，逗号分隔，首图为封面',
  `detail`      varchar(2000) DEFAULT NULL COMMENT '详情图片数组，逗号分隔',
  `tags`        varchar(255) DEFAULT NULL COMMENT '标签，逗号分隔',
  `hearts`      int          NOT NULL DEFAULT 0 COMMENT '爱心值（每份价格）',
  `brief`       varchar(255) DEFAULT NULL COMMENT '简介',
  `taste`       varchar(500) DEFAULT NULL COMMENT '口味，逗号分隔',
  `ingredients` varchar(500) DEFAULT NULL COMMENT '主要食材',
  `chef_id`     bigint       NOT NULL DEFAULT 0 COMMENT '创建人 user_id（小程序上传时记录）',
  `status`      tinyint      NOT NULL DEFAULT 1 COMMENT '1上架 0下架',
  `sort`        int          NOT NULL DEFAULT 0 COMMENT '排序',
  `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted`     tinyint      NOT NULL DEFAULT 0 COMMENT '逻辑删除 0否 1是',
  PRIMARY KEY (`id`),
  KEY `idx_category` (`category_id`),
  KEY `idx_chef` (`chef_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='菜品表';

-- B3 菜品评价表（评分 + 评论）
DROP TABLE IF EXISTS `dish_review`;
CREATE TABLE `dish_review` (
  `id`          bigint       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dish_id`     bigint       NOT NULL COMMENT '菜品ID',
  `user_id`     bigint       NOT NULL COMMENT '评价人',
  `rating`      int          NOT NULL DEFAULT 5 COMMENT '评分 1~5',
  `content`     varchar(500) DEFAULT NULL COMMENT '评论文本',
  `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '时间',
  PRIMARY KEY (`id`),
  KEY `idx_dish` (`dish_id`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='菜品评价表';

-- B4 一周菜品主表
DROP TABLE IF EXISTS `weekly_dish`;
CREATE TABLE `weekly_dish` (
  `id`          bigint   NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`     bigint   NOT NULL COMMENT '归属用户',
  `week_start`  date     NOT NULL COMMENT '周起始日',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_week` (`user_id`, `week_start`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='一周菜品主表';

-- B5 一周菜品明细表
DROP TABLE IF EXISTS `weekly_dish_item`;
CREATE TABLE `weekly_dish_item` (
  `id`             bigint  NOT NULL AUTO_INCREMENT COMMENT '主键',
  `weekly_dish_id` bigint  NOT NULL COMMENT '关联 weekly_dish.id',
  `day`            tinyint NOT NULL COMMENT '星期 0~6',
  `meal`           tinyint NOT NULL COMMENT '餐次 0~2（早/午/晚）',
  `dish_id`        bigint  NOT NULL COMMENT '菜品ID',
  `sort`           int     NOT NULL DEFAULT 0 COMMENT '该餐内顺序',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_slot_dish` (`weekly_dish_id`, `day`, `meal`, `dish_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='一周菜品明细表';

-- ------------------------------------------------------------
-- 模块 C：点餐下单 + 爱心
-- ------------------------------------------------------------

-- C1 订单主表
DROP TABLE IF EXISTS `food_order`;
CREATE TABLE `food_order` (
  `id`          bigint       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_no`    varchar(40)  NOT NULL COMMENT '订单号',
  `user_id`     bigint       NOT NULL COMMENT '下单用户',
  `day`         tinyint      DEFAULT NULL COMMENT '星期',
  `meal`        tinyint      DEFAULT NULL COMMENT '餐次',
  `total`       int          NOT NULL DEFAULT 0 COMMENT '总爱心值',
  `note`        varchar(255) DEFAULT NULL COMMENT '下单留言',
  `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_no` (`order_no`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单主表';

-- C2 订单明细表（菜品快照）
DROP TABLE IF EXISTS `food_order_item`;
CREATE TABLE `food_order_item` (
  `id`        bigint       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_id`  bigint       NOT NULL COMMENT '关联 food_order.id',
  `dish_id`   bigint       NOT NULL COMMENT '菜品ID',
  `dish_name` varchar(100) NOT NULL COMMENT '菜名快照',
  `qty`       int          NOT NULL DEFAULT 1 COMMENT '份数',
  `taste`     varchar(50)  DEFAULT NULL COMMENT '所选口味',
  `hearts`    int          NOT NULL DEFAULT 0 COMMENT '单价快照',
  PRIMARY KEY (`id`),
  KEY `idx_order` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单明细表';

-- C3 爱心记录表
DROP TABLE IF EXISTS `love_ledger`;
CREATE TABLE `love_ledger` (
  `id`          bigint      NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`     bigint      NOT NULL COMMENT '用户',
  `title`       varchar(100) NOT NULL COMMENT '事由',
  `delta`       int         NOT NULL COMMENT '增减（+赚取 / -消费）',
  `ref_type`    varchar(20) DEFAULT NULL COMMENT 'order / sport_checkin',
  `ref_id`      bigint      DEFAULT NULL COMMENT '关联业务ID',
  `create_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '时间',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`, `create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='爱心记录表';

-- ------------------------------------------------------------
-- 模块 D：锻炼
-- ------------------------------------------------------------

-- D1 锻炼大项表
DROP TABLE IF EXISTS `sport_project`;
CREATE TABLE `sport_project` (
  `id`          bigint       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`     bigint       NOT NULL DEFAULT 0 COMMENT '创建人（后台上传可为 0）',
  `name`        varchar(100) NOT NULL COMMENT '项目名称',
  `cover`       varchar(500) DEFAULT NULL COMMENT '封面图 URL',
  `description` varchar(500) DEFAULT NULL COMMENT '项目说明',
  `duration`    int          NOT NULL DEFAULT 0 COMMENT '总时长（分钟）',
  `sort`        int          NOT NULL DEFAULT 0 COMMENT '排序',
  `status`      tinyint      NOT NULL DEFAULT 1 COMMENT '1启用 0停用',
  `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted`     tinyint      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='锻炼大项表';

-- D2 锻炼小项表（含步骤）
DROP TABLE IF EXISTS `sport_action`;
CREATE TABLE `sport_action` (
  `id`          bigint       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `project_id`  bigint       NOT NULL COMMENT '所属大项 → sport_project.id',
  `name`        varchar(100) NOT NULL COMMENT '动作名称',
  `image`       varchar(500) DEFAULT NULL COMMENT '动作图 URL',
  `description` varchar(500) DEFAULT NULL COMMENT '动作说明',
  `duration`    int          NOT NULL DEFAULT 0 COMMENT '时长（分钟）',
  `kcal`        int          NOT NULL DEFAULT 0 COMMENT '消耗千卡',
  `steps`       text         COMMENT '动作步骤（JSON 数组或换行分隔）',
  `sort`        int          NOT NULL DEFAULT 0 COMMENT '大项内顺序',
  `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted`     tinyint      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_project` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='锻炼小项表';

-- D3 个人一周锻炼计划主表
DROP TABLE IF EXISTS `sport_weekly_plan`;
CREATE TABLE `sport_weekly_plan` (
  `id`          bigint   NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`     bigint   NOT NULL COMMENT '归属用户',
  `week_start`  date     NOT NULL COMMENT '周起始日',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_week` (`user_id`, `week_start`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='个人一周锻炼计划主表';

-- D4 一周计划明细表
DROP TABLE IF EXISTS `sport_weekly_plan_item`;
CREATE TABLE `sport_weekly_plan_item` (
  `id`         bigint  NOT NULL AUTO_INCREMENT COMMENT '主键',
  `plan_id`    bigint  NOT NULL COMMENT '关联 sport_weekly_plan.id',
  `day`        tinyint NOT NULL COMMENT '星期 0~6',
  `project_id` bigint  DEFAULT NULL COMMENT '安排的大项ID（NULL = 休息日）',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_plan_day` (`plan_id`, `day`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='一周计划明细表';

-- D5 大项打卡记录表（当天维度）
DROP TABLE IF EXISTS `sport_project_record`;
CREATE TABLE `sport_project_record` (
  `id`          bigint   NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`     bigint   NOT NULL COMMENT '用户',
  `project_id`  bigint   NOT NULL COMMENT '大项ID',
  `record_date` date     NOT NULL COMMENT '仅当天',
  `status`      tinyint  NOT NULL DEFAULT 0 COMMENT '0进行中 / 1打卡成功',
  `reward`      int      NOT NULL DEFAULT 0 COMMENT '完成后奖励爱心',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_project_date` (`user_id`, `project_id`, `record_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='大项打卡记录表';

-- D6 小项完成记录表
DROP TABLE IF EXISTS `sport_action_record`;
CREATE TABLE `sport_action_record` (
  `id`               bigint   NOT NULL AUTO_INCREMENT COMMENT '主键',
  `project_record_id` bigint  NOT NULL COMMENT '关联 sport_project_record.id',
  `action_id`        bigint   NOT NULL COMMENT '完成的小项ID',
  `create_time`      datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_record_action` (`project_record_id`, `action_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='小项完成记录表';

-- ------------------------------------------------------------
-- 模块 E：音乐
-- ------------------------------------------------------------

-- E1 歌曲表（仅后台维护）
DROP TABLE IF EXISTS `music_song`;
CREATE TABLE `music_song` (
  `id`          bigint       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name`        varchar(100) NOT NULL COMMENT '曲名',
  `artist`      varchar(100) DEFAULT NULL COMMENT '歌手',
  `cover`       varchar(500) DEFAULT NULL COMMENT '封面图 URL',
  `file_url`    varchar(500) NOT NULL COMMENT '音频文件 URL',
  `duration`    int          NOT NULL DEFAULT 0 COMMENT '时长（秒）',
  `file_size`   bigint       NOT NULL DEFAULT 0 COMMENT '文件大小（字节）',
  `lyric`       text         COMMENT '歌词（LRC 内容或 URL）',
  `sort`        int          NOT NULL DEFAULT 0 COMMENT '排序',
  `status`      tinyint      NOT NULL DEFAULT 1 COMMENT '1启用 0停用',
  `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted`     tinyint      NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='歌曲表';

-- E2 歌单表
DROP TABLE IF EXISTS `music_playlist`;
CREATE TABLE `music_playlist` (
  `id`          bigint       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`     bigint       NOT NULL COMMENT '归属用户',
  `name`        varchar(100) NOT NULL COMMENT '歌单名（支持改名）',
  `is_default`  tinyint      NOT NULL DEFAULT 0 COMMENT '1默认「我喜欢的音乐」歌单',
  `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted`     tinyint      NOT NULL DEFAULT 0 COMMENT '逻辑删除（支持删除）',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='歌单表';

-- E3 歌单-歌曲表
DROP TABLE IF EXISTS `music_playlist_song`;
CREATE TABLE `music_playlist_song` (
  `id`          bigint   NOT NULL AUTO_INCREMENT COMMENT '主键',
  `playlist_id` bigint   NOT NULL COMMENT '关联 music_playlist.id',
  `song_id`     bigint   NOT NULL COMMENT '关联 music_song.id',
  `sort`        int      NOT NULL DEFAULT 0 COMMENT '歌单内顺序',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '加入时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_playlist_song` (`playlist_id`, `song_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='歌单-歌曲表';

-- E4 歌曲点赞表
DROP TABLE IF EXISTS `music_song_like`;
CREATE TABLE `music_song_like` (
  `id`          bigint   NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`     bigint   NOT NULL COMMENT '用户',
  `song_id`     bigint   NOT NULL COMMENT '歌曲',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_song` (`user_id`, `song_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='歌曲点赞表';

-- ------------------------------------------------------------
-- 模块 F：朋友圈 / 推荐圈
-- ------------------------------------------------------------

-- F1 动态表
DROP TABLE IF EXISTS `moment`;
CREATE TABLE `moment` (
  `id`           bigint        NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`      bigint        NOT NULL COMMENT '发布人',
  `content`      text          COMMENT '文本内容（可纯文本）',
  `images`       varchar(2000) DEFAULT NULL COMMENT '图片数组，逗号分隔（可空）',
  `is_recommend` tinyint       NOT NULL DEFAULT 0 COMMENT '0朋友圈 / 1推荐圈',
  `loc`          varchar(100)  DEFAULT NULL COMMENT '位置',
  `ref_type`     varchar(20)   DEFAULT NULL COMMENT 'song/playlist/action/project/dish（可空）',
  `ref_id`       bigint        DEFAULT NULL COMMENT '关联内容ID（可空）',
  `create_time`  datetime      NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time`  datetime      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted`      tinyint       NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`),
  KEY `idx_recommend` (`is_recommend`, `create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='动态表（含朋友圈/推荐圈）';

-- F2 动态点赞表
DROP TABLE IF EXISTS `moment_like`;
CREATE TABLE `moment_like` (
  `id`          bigint   NOT NULL AUTO_INCREMENT COMMENT '主键',
  `moment_id`   bigint   NOT NULL COMMENT '动态ID',
  `user_id`     bigint   NOT NULL COMMENT '用户',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_moment_user` (`moment_id`, `user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='动态点赞表';

-- F3 动态评论表（支持回复评论）
DROP TABLE IF EXISTS `moment_comment`;
CREATE TABLE `moment_comment` (
  `id`          bigint       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `moment_id`   bigint       NOT NULL COMMENT '动态ID',
  `user_id`     bigint       NOT NULL COMMENT '评论人',
  `parent_id`   bigint       NOT NULL DEFAULT 0 COMMENT '父评论ID（0=评论动态，>0=回复评论）',
  `content`     varchar(500) NOT NULL COMMENT '评论文本（仅文本）',
  `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '时间',
  PRIMARY KEY (`id`),
  KEY `idx_moment` (`moment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='动态评论表';

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- 初始化数据
-- ============================================================

-- 菜品分类（6 类）
INSERT INTO `dish_category` (`name`, `sort`) VALUES
('主食', 1), ('热菜', 2), ('凉菜', 3), ('海鲜', 4), ('烧烤', 5), ('甜品', 6);

-- 超管账号（password_hash 为示例占位，实际部署请用 bcrypt 等哈希替换）
-- 账号 admin / 密码请在后端用 BCrypt 加密后写入
INSERT INTO `admin` (`username`, `password_hash`) VALUES
('admin', '$2a$10$REPLACE_WITH_REAL_BCRYPT_HASH');
