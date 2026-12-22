// 图片静态资源基础地址（统一配置，换域名只需改这里）
export const ASSET_BASE = 'https://orderfood1234.oss-cn-beijing.aliyuncs.com/order-food/static/static/'

export const asset = (name) => ASSET_BASE + String(name).replace(/^\//, '')
