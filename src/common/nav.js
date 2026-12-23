// 返回/跳转导航：目标页已在页面栈中时直接退回已有实例，避免 reLaunch 重建首页白屏
// 用模块级 pendingTab 传递目标 tab，由首页 onShow 消费，兼容 H5 与微信小程序（不依赖页面实例结构）

let pendingTab = null

export function takePendingTab() {
  const t = pendingTab
  pendingTab = null
  return t
}

export function backTo(url) {
  const [path, query] = String(url || '').split('?')
  const targetPath = path.replace(/^\//, '')
  const params = {}
  if (query) {
    query.split('&').forEach(kv => {
      const [k, v] = kv.split('=')
      if (k) params[k] = v
    })
  }
  const pages = getCurrentPages()
  const idx = pages.findIndex(p => (p.route || '') === targetPath)
  if (idx >= 0 && idx < pages.length - 1) {
    if (params.tab !== undefined) pendingTab = Number(params.tab)
    uni.navigateBack({ delta: pages.length - 1 - idx })
    return
  }
  uni.reLaunch({ url })
}

// 回到首页指定 tab（tab 默认 0 点餐）
export function goHomeTab(tab = 0) {
  backTo(`/pages/index/index?tab=${tab}`)
}
