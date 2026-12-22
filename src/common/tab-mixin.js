import { asset } from './config'
// 导航 tab 定义（容器 + 组件共用）
export const TABS = [
  { key: 'index', text: '点餐', icon: asset('food.png'), iconOn: asset('food-on.png') },
  { key: 'sport', text: '运动', icon: asset('sport.png'), iconOn: asset('sport-on.png') },
  { key: 'music', text: '音乐', icon: asset('music.png'), iconOn: asset('music-on.png') },
  { key: 'moments', text: '圈子', icon: asset('orbit.png'), iconOn: asset('orbit-on.png') },
  { key: 'me', text: '我的', icon: asset('user.png'), iconOn: asset('user-on.png') }
]
