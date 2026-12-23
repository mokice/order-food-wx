// 上传菜品草稿：跨「上传菜品 / 可选口味」页面共享，基于本地缓存
import { asset } from './config'

const KEY = 'recipeDraft'

export const categoryOptions = ['可选', '主食', '热菜', '轻食', '汤羹', '甜品']

export const tasteGroups = [
  ['基础', ['正常', '清淡些', '酱汁另放']],
  ['辣度', ['重辣', '微辣', '少辣', '不要辣']],
  ['调味', ['少盐', '多盐', '少糖', '不加醋', '多加醋']],
  ['忌口', ['不要葱', '不要蒜', '不要香菜', '不要姜']],
  ['酱汁与用油', ['少酱', '多酱', '少油', '多油']]
]
export const tasteList = tasteGroups.flatMap(g => g[1])

export function blankDraft() {
  return { name: '', hearts: '', tags: '', category: 0, intro: '', ingredients: '', options: ['正常'], images: [], detailImages: [] }
}

export function exampleDraft() {
  return {
    name: '柠香蒜蓉虾套餐', hearts: '42', tags: '蒜香，酸甜，夏日限定', category: 2,
    intro: '虾仁煎得焦香，挤半颗柠檬，配一碗冰凉的杨枝甘露。',
    ingredients: '鲜虾、柠檬、蒜、黄油、牛油果、芒果',
    options: ['正常', '清淡些', '微辣', '不要葱', '少油'],
    images: [asset('f3.jpg'), asset('f5.jpg'), asset('f6.jpg')],
    detailImages: [asset('f0.jpg'), asset('f1.jpg')]
  }
}

export function loadDraft() {
  try {
    const raw = uni.getStorageSync(KEY)
    if (raw && typeof raw === 'object') return { ...blankDraft(), ...raw }
  } catch (e) {}
  return blankDraft()
}

export function saveDraft(d) {
  try { uni.setStorageSync(KEY, d) } catch (e) {}
}

export function clearDraft() {
  try { uni.removeStorageSync(KEY) } catch (e) {}
}

export function parseTags(t) {
  return [...new Set(String(t || '').split(/[,，]/).map(x => x.trim()).filter(Boolean))]
}
