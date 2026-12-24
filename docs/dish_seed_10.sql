-- 菜品测试数据 10 条（图片取自 OSS 现有 f0~f8，详情图可重复）
-- 分类：1 主食 / 2 热菜 / 3 凉菜 / 4 海鲜 / 5 烧烤 / 6 甜品
INSERT INTO `dish`
  (`name`, `category_id`, `cover`, `detail`, `tags`, `sort`, `status`, `create_time`, `update_time`, `deleted`, `hearts`, `brief`, `taste`, `ingredients`, `chef_id`)
VALUES
('蜜汁叉烧饭', 1,
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f0.jpg',
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f0.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f4.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f1.jpg',
 '招牌,下饭,人气', 1, 1, '2026-12-24 11:30:00', '2026-12-24 11:30:00', 0, 32,
 '叉烧肉 · 溏心蛋 · 菜心', '咸甜,酱香', '叉烧肉、米饭、鸡蛋、菜心、蜂蜜、生抽', 1),

('黑椒牛柳意面', 1,
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f4.jpg',
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f4.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f1.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f0.jpg',
 '西式,快手,浓香', 2, 1, '2026-12-24 11:31:00', '2026-12-24 11:31:00', 0, 28,
 '嫩牛柳 · 黑椒汁 · 意面', '黑椒,咸鲜', '牛里脊、意大利面、黑胡椒、洋葱、彩椒', 2),

('番茄滑蛋牛肉', 2,
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f1.jpg',
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f1.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f0.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f7.jpg',
 '家常,酸甜,下饭', 3, 1, '2026-12-24 11:32:00', '2026-12-24 11:32:00', 0, 36,
 '番茄出沙 · 牛肉嫩滑 · 蛋香', '酸甜,鲜香', '番茄、牛腩、鸡蛋、香葱、冰糖', 1),

('玉米排骨汤', 2,
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f7.jpg',
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f7.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f1.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f5.jpg',
 '暖胃,清甜,慢炖', 4, 1, '2026-12-24 11:33:00', '2026-12-24 11:33:00', 0, 24,
 '甜玉米 · 排骨 · 姜片', '清甜,清淡', '排骨、甜玉米、姜片、盐', 3),

('牛油果鸡胸沙拉', 3,
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f5.jpg',
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f5.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f6.jpg',
 '轻食,低脂,清爽', 5, 1, '2026-12-24 11:34:00', '2026-12-24 11:34:00', 0, 20,
 '牛油果 · 鸡胸 · 圣女果', '清爽,低脂', '鸡胸肉、牛油果、生菜、圣女果、玉米、橄榄油', 2),

('蒜香黄油大虾', 4,
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f3.jpg',
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f3.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f2.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f0.jpg',
 '海鲜,蒜香,招牌', 6, 1, '2026-12-24 11:35:00', '2026-12-24 11:35:00', 0, 42,
 '鲜虾 · 黄油 · 柠檬', '蒜香,奶香', '鲜虾、黄油、大蒜、柠檬、欧芹', 1),

('香煎柠檬三文鱼', 4,
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f3.jpg',
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f3.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f5.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f1.jpg',
 '海鲜,煎烤,鲜香', 7, 1, '2026-12-24 11:36:00', '2026-12-24 11:36:00', 0, 45,
 '三文鱼 · 柠檬 · 时蔬', '鲜香,清淡', '三文鱼、柠檬、芦笋、土豆、橄榄油', 2),

('炭烤孜然羊肉串', 5,
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f2.jpg',
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f2.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f0.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f1.jpg',
 '烧烤,夜宵,重口', 8, 1, '2026-12-24 11:37:00', '2026-12-24 11:37:00', 0, 38,
 '羊肉 · 孜然 · 炭火香', '孜然,微辣', '羊肉、孜然粉、辣椒面、洋葱、竹签', 3),

('芒果椰奶西米露', 6,
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f6.jpg',
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f6.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f8.jpg',
 '甜品,冰凉,果香', 9, 1, '2026-12-24 11:38:00', '2026-12-24 11:38:00', 0, 18,
 '芒果 · 椰浆 · 西米', '果香,清甜', '芒果、椰浆、西米、红西柚', 1),

('草莓奶油厚吐司', 6,
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f8.jpg',
 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f8.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f6.jpg,https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/f5.jpg',
 '甜品,下午茶,奶香', 10, 1, '2026-12-24 11:39:00', '2026-12-24 11:39:00', 0, 22,
 '草莓 · 奶油 · 厚吐司', '奶香,酸甜', '厚吐司、草莓、淡奶油、黄油、鸡蛋、牛奶', 2);
