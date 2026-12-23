import { asset } from './config'
// 歌曲封面用从 SVG 提取的纯封面图（本地 static），无占位印记
const C = '/static/figma/daily_bitmap_'
export const dailySongs = [
  { name: '晚风来信', artist: '南岸电台', img: C + '3.png' },
  { name: '零点过后', artist: '徐屿 / 蓝房间', img: C + '4.png' },
  { name: '草地上的星期天', artist: '小川和米粒', img: C + '5.png' },
  { name: '一万步到海边', artist: '苏一一', img: C + '6.png' },
  { name: '蓝色呼吸', artist: '浮游岛', img: C + '7.png' },
  { name: '单车慢行', artist: '小川和米粒', img: C + '8.png' }
]
export const playlists = [
  { name: '我喜欢的音乐', count: '4 首', img: asset('cover0.jpg'), songs: dailySongs },
  { name: '跑步有风', count: '3 首', img: asset('cover1.jpg'), songs: [
    { name: '零点过后', artist: '徐屿 / 蓝房间', img: C + '4.png' },
    { name: '一万步到海边', artist: '苏一一', img: C + '6.png' },
    { name: '单车慢行', artist: '小川和米粒', img: C + '8.png' }
  ] },
  { name: '洗菜切菜，开火', count: '3 首', img: asset('music_bitmap_5.png'), songs: [
    { name: '草地上的星期天', artist: '小川和米粒', img: C + '5.png' },
    { name: '蓝色呼吸', artist: '浮游岛', img: C + '7.png' },
    { name: '晚风来信', artist: '南岸电台', img: C + '3.png' }
  ] }
]
export const lyrics = [
  '把今天的云折进信里',
  '等末班车慢慢开过街心',
  '你推着单车说再走一里',
  '风就从肩膀落进手心',
  '沿着河岸数到第七盏灯',
  '月亮刚好浮出水面',
  '我把夏天写成一句晚安',
  '明天再念给你听'
]
