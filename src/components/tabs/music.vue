<template>
  <view class="page">
    <!-- 顶部标题 + 业务歌单入口（右侧留微信原生胶囊占位，不重绘胶囊） -->
    <view class="head pad">
      <text class="title">随身听</text>
      <view class="round glass" @tap="goLists"><image class="list-ico" :src="$asset('icon-playlist.svg')" mode="aspectFit" /></view>
    </view>

    <!-- 欢迎大字 + 3D 耳机 + 星形装饰 -->
    <view class="hero pad">
      <view class="hero-text">
        <text class="big">今天听点</text>
        <text class="big">什么好？</text>
        <text class="scribble"></text>
      </view>
      <image class="star-white" :src="$asset('star-sparkle-white.svg')" mode="aspectFit" />
      <image class="headphone" :src="$asset('j3.png')" mode="aspectFit" />
      <image class="star-lime" :src="$asset('star-sparkle-lime.svg')" mode="aspectFit" />
    </view>

    <!-- 每日推荐 -->
    <view class="daily-wrap pad" @tap="playDaily">
      <view class="daily-card">
        <image class="daily-img" :src="daily.img" mode="aspectFill" />
        <view class="daily-shade"></view>
        <view class="daily-text">
          <text class="daily-date">{{ daily.date }}</text>
          <text class="daily-name">{{ daily.name }}</text>
        </view>
        <view class="play-btn"><image class="play-ico" :src="$asset('icon-play.svg')" mode="aspectFit" /></view>
      </view>
    </view>

    <!-- 我的歌单 -->
    <view class="section pad">
      <text class="section-title">我的歌单</text>
      <text class="section-link" @tap="goLists">全部歌单 ›</text>
    </view>
    <view class="playlists pad">
      <view v-for="p in playlists" :key="p.name" class="playlist" :style="p.tilt ? { transform: 'rotate(' + p.tilt + 'deg)' } : {}" @tap="openPlaylist(p)">
        <image class="pl-img" :src="p.img" mode="aspectFill" />
        <text class="pl-name">{{ p.name }}</text>
      </view>
    </view>
    <ui-empty v-if="!playlists.length" text="还没有歌单" />

    <!-- 最近听过 -->
    <view class="section pad">
      <text class="section-title">最近听过</text>
    </view>
    <view class="recents">
      <view v-for="r in recents" :key="r.name" class="recent pad" @tap="openSong(r)">
        <image class="recent-img" :src="r.img" mode="aspectFill" />
        <view class="recent-meta">
          <text class="recent-name">{{ r.name }}</text>
          <text class="recent-artist">{{ r.artist }}</text>
        </view>
        <text class="more" @tap.stop="moreRecent(r)">•••</text>
      </view>
    </view>
    <ui-empty v-if="!recents.length" text="还没有听过歌曲" />
    <view class="bottom-space"></view>
  </view>
</template>

<script>
import { asset } from '@/common/config'
import UiEmpty from '@/components/ui-empty.vue'
export default {
  name: 'music',
  components: { UiEmpty },
  data() {
    return {
      daily: { date: '06 / 18　星期四', name: '每日推荐', img: asset('cover0.jpg') },
      playlists: [
        { name: '我喜欢的音乐', img: asset('cover0.jpg'), tilt: 0 },
        { name: '跑步有风', img: asset('cover1.jpg'), tilt: 3 },
        { name: '洗菜切菜，开火', img: asset('music_bitmap_5.png'), tilt: 0 }
      ],
      recents: [
        { name: '零点过后', artist: '徐屿 / 蓝房间', img: asset('music_bitmap_6.png') },
        { name: '草地上的星期天', artist: '小川和米粒', img: asset('music_bitmap_5.png') },
        { name: '一万步到海边', artist: '苏——', img: asset('moments_bitmap_5.png') }
      ]
    }
  },
  methods: {
    playDaily() { uni.navigateTo({ url: '/pages/daily/daily' }) },
    openPlaylist(p) { uni.navigateTo({ url: `/pages/playlist/playlist?name=${encodeURIComponent(p.name)}` }) },
    openSong(r) { uni.navigateTo({ url: `/pages/player/player?name=${encodeURIComponent(r.name)}` }) },
    goLists() { uni.navigateTo({ url: '/pages/lists/lists' }) },
    moreRecent(r) { uni.showToast({ title: `${r.name} · 更多操作（待实现）`, icon: 'none' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
/* 背景渐变由 ui-page 的 ui-grad 统一铺满整页（含状态栏），此处保持透明 */
.page { min-height: 100vh; background: transparent; position: relative; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.glass { background: rgba(255,255,255,.62); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }

/* 顶部：右侧 215rpx 留给微信原生胶囊（不自绘） */
.head { display: flex; align-items: center; justify-content: space-between;  padding-right: 192rpx; }
.title { font-size: 40rpx; font-weight: 900; color: $ink; letter-spacing: -1rpx; }
.round { width: 66rpx; height: 66rpx; border-radius: 50%; display: grid; place-items: center; }
.list-ico { width: 34rpx; height: 34rpx; }

/* 欢迎大字 + 耳机 + 双星：高度按设计图对齐每日推荐卡片位置 */
.hero { position: relative; height: 264rpx; padding-top: 32rpx; box-sizing: border-box; }
.hero-text { position: relative; }
.big { display: block; font-size: 76rpx; font-weight: 900; line-height: 1.14; color: $ink; letter-spacing: -3rpx; transform: skewX(-6deg); }
.scribble { position: absolute; left: 0; bottom: -2rpx; width: 196rpx; height: 14rpx; background: $coral; border-radius: 50%; transform: rotate(-4deg); }
.star-white { position: absolute; left: 360rpx; top: 64rpx; width: 80rpx; height: 80rpx; }
.star-lime { position: absolute; left: 668rpx; top: 170rpx; width: 50rpx; height: 50rpx; }
.headphone { position: absolute; right: 24rpx; top: -26rpx; width: 280rpx; height: 280rpx; transform: rotate(6deg); }

/* 每日推荐：容器负责圆角阴影与倾斜，图片只做填充；四角圆角与倾斜角度便于微调 */
.daily-card { position: relative; height: 328rpx; border-radius: 72rpx 46rpx 72rpx 46rpx; overflow: hidden; box-shadow: 0 14rpx 32rpx rgba(0,0,0,.14); transform: rotate(-1.5deg); }
.daily-img { width: 100%; height: 100%; }
.daily-shade { position: absolute; inset: 0; background: linear-gradient(6deg, rgba(20,16,12,.62), rgba(20,16,12,.18) 50%, transparent 75%); }
.daily-text { position: absolute; left: 36rpx; bottom: 38rpx; color: $white; }
.daily-date { display: block; font-size: 24rpx; font-weight: 700; opacity: .92; }
.daily-name { display: block; margin-top: 10rpx; font-size: 56rpx; font-weight: 900; letter-spacing: -1rpx; }
.play-btn { position: absolute; right: 26rpx; bottom: 28rpx; width: 96rpx; height: 96rpx; border-radius: 50%; background: rgba(255,255,255,.94); display: grid; place-items: center; }
.play-ico { width: 56rpx; height: 56rpx; }

.section { display: flex; align-items: center; justify-content: space-between; margin-top: 48rpx; margin-bottom: 24rpx; }
.section-title { font-size: 40rpx; font-weight: 900; color: $ink; letter-spacing: -1rpx; }
.section-link { font-size: 24rpx; color: $ink-soft; }

/* 三个歌单固定布局（无需横向滚动），整体倾斜含图文；上下留白防旋转裁切 */
.playlists { display: flex; align-items: flex-start; padding-top: 18rpx; padding-bottom: 18rpx; }
.playlist { flex: 1; min-width: 0; transform-origin: center center; }
.playlist:not(:last-child) { margin-right: 22rpx; }
.pl-img { display: block; width: 100%; height: 210rpx; border-radius: 30rpx 30rpx 30rpx 30rpx; }
.pl-name { display: block; margin-top: 16rpx; font-size: 26rpx; font-weight: 700; color: $ink; letter-spacing: -0.5rpx; }

/* 最近听过：行内只设上下 padding，左右 gutter 由 .pad 提供，不覆盖 */
.recent { display: flex; align-items: center; gap: 24rpx; padding-top: 14rpx; padding-bottom: 14rpx; }
.recent-img { flex: none; width: 108rpx; height: 108rpx; border-radius: 24rpx; }
.recent-meta { flex: 1; min-width: 0; }
.recent-name { display: block; font-size: 31rpx; font-weight: 800; color: $ink; }
.recent-artist { display: block; margin-top: 8rpx; font-size: 24rpx; color: $muted; }
.more { font-size: 30rpx; color: $ink-soft; letter-spacing: 2rpx; }
.bottom-space { height: 180rpx; }
</style>
