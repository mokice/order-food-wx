<template>
  <view class="page">
    <view class="scroll">
      <!-- 顶部标题 + 胶囊 -->
      <view class="head pad">
        <text class="title">随身听</text>
        <view class="caps">
          <view class="round glass" @tap="goLists"><text class="list-ico">☰♪</text></view>
          <view class="capsule glass"><text>•••</text><text class="sep"></text><text class="dot">⊙</text></view>
        </view>
      </view>

      <!-- 欢迎大字 + 3D 耳机 -->
      <view class="hero pad">
        <view class="hero-text">
          <text class="big">今天听点</text>
          <text class="big">什么好？</text>
          <text class="scribble"></text>
        </view>
        <text class="star">✦</text>
        <image class="headphone" src="/static/img/3d/j3.png" mode="aspectFit" />
      </view>

      <!-- 每日推荐 -->
      <view class="daily pad" @tap="playDaily">
        <image class="daily-img" :src="daily.img" mode="aspectFill" />
        <view class="daily-shade"></view>
        <view class="daily-text">
          <text class="daily-date">06 / 18　星期四</text>
          <text class="daily-name">每日推荐</text>
        </view>
        <view class="play-btn"><text class="play-tri"></text></view>
      </view>

      <!-- 我的歌单 -->
      <view class="section pad">
        <text class="section-title">我的歌单</text>
        <text class="section-link" @tap="goLists">全部歌单 ›</text>
      </view>
      <scroll-view scroll-x class="playlists">
        <view v-for="(p, i) in playlists" :key="p.name" class="playlist" @tap="openPlaylist(p)">
          <image class="pl-img" :src="p.img" mode="aspectFill" />
          <text class="pl-name">{{ p.name }}</text>
        </view>
      </scroll-view>

      <!-- 最近听过 -->
      <view class="section pad">
        <text class="section-title">最近听过</text>
      </view>
      <view class="recent pad">
        <image class="recent-img" :src="recent.img" mode="aspectFill" />
        <view class="recent-meta">
          <text class="recent-name">{{ recent.name }}</text>
          <text class="recent-artist">{{ recent.artist }}</text>
        </view>
        <text class="more" @tap="moreRecent">•••</text>
      </view>
      <view class="bottom-space"></view>
    </view>
  </view>
</template>

<script>
export default {
  name: 'music',
  data() {
    return {
      daily: { img: '/static/img/music/cover0.jpg' },
      playlists: [
        { name: '我喜欢的音乐', img: '/static/img/music/cover0.jpg' },
        { name: '跑步有风', img: '/static/img/music/cover1.jpg' },
        { name: '洗菜切菜，开火', img: '/static/figma/music/bitmap_5.png' }
      ],
      recent: { name: '零点过后', artist: '徐屿 / 蓝房间', img: '/static/img/music/cover1.jpg' }
    }
  },
  methods: {
    playDaily() { uni.showToast({ title: '播放每日推荐', icon: 'none' }) },
    openPlaylist(p) { uni.showToast({ title: `${p.name}（待实现）`, icon: 'none' }) },
    goLists() { uni.showToast({ title: '我的歌单（待实现）', icon: 'none' }) },
    moreRecent() { uni.showToast({ title: '更多操作（待实现）', icon: 'none' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; background: transparent; position: relative; }
.scroll { display: block; width: 100%; box-sizing: border-box; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.glass { background: rgba(255,255,255,.62); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }

.head { display: flex; align-items: center; justify-content: space-between; padding-top: 20rpx; }
.title { font-size: 40rpx; font-weight: 900; color: $ink; letter-spacing: -1rpx; }
.caps { display: flex; align-items: center; gap: 12rpx; }
.round { width: 66rpx; height: 66rpx; border-radius: 50%; display: grid; place-items: center; }
.list-ico { font-size: 26rpx; color: $ink; font-weight: 700; }
.capsule { height: 66rpx; padding: 0 24rpx; border-radius: $r-pill; display: flex; align-items: center; gap: 18rpx; font-size: 26rpx; color: $ink; font-weight: 800; }
.sep { width: 1rpx; height: 28rpx; background: rgba(25,27,32,.2); }
.dot { font-size: 30rpx; }

.hero { position: relative; min-height: 330rpx; padding-top: 46rpx; }
.hero-text { position: relative; }
.big { display: block; font-size: 76rpx; font-weight: 900; line-height: 1.16; color: $ink; letter-spacing: -3rpx; transform: skewX(-6deg); }
.scribble { position: absolute; left: 0; bottom: 2rpx; width: 240rpx; height: 12rpx; background: $coral; border-radius: 50%; transform: rotate(-3deg); }
.star { position: absolute; top: 96rpx; left: 300rpx; font-size: 68rpx; color: $white; text-shadow: 0 2rpx 12rpx rgba(255,255,255,.6); }
.headphone { position: absolute; top: -60rpx; right: 0; width: 290rpx; height: 290rpx; }

.daily { position: relative; height: 380rpx; border-radius: 40rpx; overflow: hidden; box-shadow: 0 14rpx 32rpx rgba(0,0,0,.14); }
.daily-img { width: 100%; height: 100%; }
.daily-shade { position: absolute; inset: 0; background: linear-gradient(6deg, rgba(20,16,12,.62), rgba(20,16,12,.18) 50%, transparent 75%); }
.daily-text { position: absolute; left: 36rpx; bottom: 38rpx; color: $white; }
.daily-date { display: block; font-size: 24rpx; font-weight: 700; opacity: .92; }
.daily-name { display: block; margin-top: 10rpx; font-size: 56rpx; font-weight: 900; letter-spacing: -1rpx; }
.play-btn { position: absolute; right: 30rpx; bottom: 34rpx; width: 90rpx; height: 90rpx; border-radius: 50%; background: rgba(255,255,255,.94); display: grid; place-items: center; }
.play-tri { width: 0; height: 0; margin-left: 6rpx; border-left: 28rpx solid $ink; border-top: 17rpx solid transparent; border-bottom: 17rpx solid transparent; }

.section { display: flex; align-items: center; justify-content: space-between; margin-top: 44rpx; margin-bottom: 24rpx; }
.section-title { font-size: 40rpx; font-weight: 900; color: $ink; letter-spacing: -1rpx; }
.section-link { font-size: 24rpx; color: $ink-soft; }

.playlists { display: flex; white-space: nowrap; padding: 0 $gutter; }
.playlist { display: inline-block; vertical-align: top; flex: none; width: 210rpx; margin-right: 22rpx; }
.pl-img { width: 210rpx; height: 210rpx; border-radius: 30rpx 46rpx 30rpx 30rpx; }
.pl-name { display: block; margin-top: 16rpx; font-size: 26rpx; font-weight: 700; color: $ink; letter-spacing: -0.5rpx; }

.recent { display: flex; align-items: center; gap: 24rpx; padding: 14rpx 0; }
.recent-img { flex: none; width: 108rpx; height: 108rpx; border-radius: 24rpx; }
.recent-meta { flex: 1; min-width: 0; }
.recent-name { display: block; font-size: 31rpx; font-weight: 800; color: $ink; }
.recent-artist { display: block; margin-top: 8rpx; font-size: 24rpx; color: $muted; }
.more { font-size: 30rpx; color: $ink-soft; letter-spacing: 2rpx; }
.bottom-space { height: 180rpx; }
</style>
