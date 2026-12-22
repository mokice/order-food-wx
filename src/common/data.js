// 演示数据（严格移植自 设计稿/prototype/data.js，id 即 foods 索引，图片 f{id}.jpg）
export const cats = ['全部', '主食', '热菜', '轻食', '汤羹', '甜品', '喜欢']
export const meals = ['早餐', '午餐', '晚餐']
export const days = ['一', '二', '三', '四', '五', '六', '日']

// 菜品：id 与图片 f{id}.jpg 一一对应
export const foods = [
  { id: 0, name: '照烧鸡腿饭', love: 32, cat: 1, brief: '鸡腿肉 · 西兰花 · 溏心蛋', desc: '鸡腿先煎到皮脆，再收一勺照烧汁。把蛋黄戳开，淋在热米饭上刚刚好。', taste: '咸甜', ingredients: '鸡腿肉、米饭、鸡蛋、西兰花、白芝麻、酱油', minutes: 25, img: '/static/img/food/f0.jpg' },
  { id: 1, name: '番茄炖牛腩', love: 38, cat: 2, brief: '番茄 · 牛腩 · 香葱', desc: '挑熟透的番茄，半份炒出沙，另半份快出锅才下。给你多留了点汤汁拌饭。', taste: '酸甜', ingredients: '番茄、牛腩、姜、香葱、冰糖', minutes: 80, img: '/static/img/food/f1.jpg' },
  { id: 2, name: '脆底鲜肉煎饺', love: 20, cat: 1, brief: '鲜肉 · 白菜 · 黑芝麻', desc: '最后沿锅边浇一点面粉水，揭开盖子，整锅都是薄薄的脆边。', taste: '鲜香', ingredients: '猪肉、小麦粉、白菜、黑芝麻、葱', minutes: 20, img: '/static/img/food/f2.jpg' },
  { id: 3, name: '柠香蒜蓉虾', love: 30, cat: 2, brief: '鲜虾 · 黄油 · 柠檬', desc: '黄油煎到微微冒泡，丢一把蒜末进去。出锅前挤上半个柠檬。', taste: '蒜香', ingredients: '虾、黄油、大蒜、柠檬、欧芹', minutes: 15, img: '/static/img/food/f3.jpg' },
  { id: 4, name: '老上海葱油面', love: 16, cat: 1, brief: '小葱 · 细面 · 酱油', desc: '小火慢熬，葱边刚变焦黄的时候香气最好。趁热拌匀。', taste: '酱香', ingredients: '小麦面、葱、酱油、糖', minutes: 18, img: '/static/img/food/f4.jpg' },
  { id: 5, name: '牛油果田园沙拉', love: 18, cat: 3, brief: '牛油果 · 玉米 · 小番茄', desc: '酱汁单独放，吃之前再拌，生菜还能咔嚓响。', taste: '清爽', ingredients: '生菜、牛油果、番茄、玉米、橄榄油', minutes: 10, img: '/static/img/food/f5.jpg' },
  { id: 6, name: '杨枝甘露', love: 15, cat: 5, brief: '芒果 · 西柚 · 西米', desc: '芒果一半打成果泥，一半切大块。放一小撮红西柚，酸酸甜甜的。', taste: '果香', ingredients: '芒果、椰浆、西米、红西柚', minutes: 15, img: '/static/img/food/f6.jpg' },
  { id: 7, name: '玉米排骨汤', love: 22, cat: 4, brief: '甜玉米 · 排骨 · 姜片', desc: '玉米切厚一点，和排骨一起小火慢炖。汤里有自然的清甜。', taste: '清甜', ingredients: '排骨、玉米、姜、盐', minutes: 60, img: '/static/img/food/f7.jpg' },
  { id: 8, name: '草莓厚吐司', love: 18, cat: 5, brief: '草莓 · 奶油 · 吐司', desc: '黄油把吐司边煎得焦焦的，配上冰奶油和新鲜草莓。', taste: '奶香', ingredients: '小麦面包、鸡蛋、牛奶、奶油、草莓', minutes: 12, img: '/static/img/food/f8.jpg' }
]

// 周四（day 3）晚餐（meal 2）菜单，来自 menu[3][2]
export const currentMenu = [0, 1, 3, 5, 4, 6, 7, 2, 8]

export const user = {
  name: '小满',
  bio: '沿着河跑，顺路买花。',
  sex: '女',
  city: '杭州',
  love: 128
}

export const dateLabel = '6 月 18 日　周四 · 晚餐'
