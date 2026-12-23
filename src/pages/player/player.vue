<template>
  <ui-page bg="/static/bg-player.png" :extend-top="true">
    <view class="page">
      <!-- 顶部栏：白色下拉 + 标题 + 分享（右上角留给原生胶囊） -->
      <view class="top" :style="{ paddingTop: statusBarHeight + 'px' }">
        <view class="top-left" @tap="back"><image class="down-ico" :src="$asset('icon-chevron-down.svg')" mode="aspectFit" /><text>正在播放</text></view>
        <image class="share-ico" src="/static/icon-send.svg" mode="aspectFit" @tap="share" />
      </view>

      <!-- 唱片封面 -->
      <view class="disc-wrap">
        <view class="vinyl"></view>
        <view class="cover-wrap">
          <image class="cover" :src="$asset('cover0.jpg')" mode="aspectFill" />
        </view>
      </view>

      <!-- 歌名 + 爱心 -->
      <view class="song-head pad">
        <view>
          <text class="song-name">{{ song.name }}</text>
          <text class="song-artist">{{ song.artist }}</text>
        </view>
        <image class="fav" :src="$asset('icon-heart-fill.svg')" mode="aspectFit" @tap="toggleFav" />
      </view>

      <!-- 当前歌词 -->
      <view class="lyric pad">
        <text class="lyric-on">你推着单车说再走一里</text>
        <text class="lyric-off">风就从肩膀落进手心</text>
      </view>

      <!-- 进度条 -->
      <view class="progress pad">
        <view class="bar"><view class="bar-on"></view><view class="knob"></view></view>
        <view class="times"><text>00:50</text><text>03:00</text></view>
      </view>

      <!-- 控制栏 -->
      <view class="controls">
        <image class="ctrl-ico" src="/static/icon-repeat.svg" mode="aspectFit" />
        <image class="ctrl-ico" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" style="transform:rotate(180deg)" />
        <view class="play-btn" @tap="togglePlay"><image class="play-ico" :src="$asset('icon-play.svg')" mode="aspectFit" /></view>
        <image class="ctrl-ico" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" />
        <image class="ctrl-ico" src="/static/icon-list-music.svg" mode="aspectFit" />
      </view>

      <view class="lyric-btn" @tap="openLyrics">歌词</view>
      <view class="bottom-space"></view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
import { dailySongs } from '@/common/music.js'
export default {
  components: { UiPage },
  data() {
    return { statusBarHeight: 20, song: dailySongs[0], fav: true, playing: false }
  },
  created() {
    try { this.statusBarHeight = uni.getSystemInfoSync().statusBarHeight || 20 } catch (e) {}
  },
  onLoad(options) {
    if (options && options.name) {
      const found = dailySongs.find(s => s.name === decodeURIComponent(options.name))
      if (found) this.song = found
    }
  },
  methods: {
    back() { uni.navigateBack() },
    share() { this.$emit('share') },
    toggleFav() { this.fav = !this.fav },
    togglePlay() { this.playing = !this.playing },
    openLyrics() { uni.navigateTo({ url: '/pages/lyrics/lyrics?name=' + encodeURIComponent(this.song.name) }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; color: #FFFFFF; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.top { display: flex; align-items: center; justify-content: space-between; height: 96rpx; padding-left: 20rpx; padding-right: 260rpx; box-sizing: border-box; }
.top-left { display: flex; align-items: center; gap: 12rpx; font-size: 30rpx; font-weight: 700; color: #FFFFFF; }
.down-ico { width: 30rpx; height: 30rpx; filter: brightness(0) invert(1); }
.share-ico { width: 40rpx; height: 40rpx; filter: brightness(0) invert(1); }
.disc-wrap { position: relative; display: flex; justify-content: center; margin-top: 40rpx; height: 620rpx; }
.vinyl { position: absolute; right: 60rpx; top: 90rpx; width: 400rpx; height: 400rpx; border-radius: 50%; background: repeating-radial-gradient(circle, #1a1a1e 0 4rpx, #26262c 4rpx 8rpx); box-shadow: 0 16rpx 40rpx rgba(0,0,0,.35); }
.cover-wrap { position: relative; z-index: 2; width: 590rpx; height: 590rpx; padding: 14rpx; border-radius: 40rpx; background: #FFFFFF; transform: rotate(-8deg); box-shadow: 0 24rpx 50rpx rgba(0,0,0,.3); box-sizing: border-box; }
.cover { width: 100%; height: 100%; border-radius: 30rpx; }
.song-head { display: flex; align-items: center; justify-content: space-between; margin-top: 40rpx; }
.song-name { display: block; font-size: 56rpx; font-weight: 900; color: #FFFFFF; letter-spacing: -2rpx; }
.song-artist { display: block; margin-top: 12rpx; font-size: 28rpx; color: rgba(255,255,255,.75); }
.fav { width: 52rpx; height: 52rpx; }
.lyric { margin-top: 56rpx; }
.lyric-on { display: block; font-size: 36rpx; font-weight: 800; color: #FFFFFF; }
.lyric-off { display: block; margin-top: 18rpx; font-size: 28rpx; color: rgba(255,255,255,.55); }
.progress { margin-top: 54rpx; }
.bar { position: relative; height: 6rpx; border-radius: 4rpx; background: rgba(255,255,255,.35); }
.bar-on { width: 28%; height: 100%; border-radius: 4rpx; background: #FFFFFF; }
.knob { position: absolute; left: 28%; top: 50%; width: 24rpx; height: 24rpx; border-radius: 50%; background: #FFFFFF; transform: translate(-50%,-50%); }
.times { display: flex; justify-content: space-between; margin-top: 16rpx; font-size: 24rpx; color: rgba(255,255,255,.7); }
.controls { display: flex; align-items: center; justify-content: space-around; margin-top: 44rpx; padding: 0 20rpx; }
.ctrl-ico { width: 44rpx; height: 44rpx; filter: brightness(0) invert(1); }
.play-btn { width: 136rpx; height: 136rpx; border-radius: 50%; background: #FFFFFF; display: grid; place-items: center; }
.play-ico { width: 54rpx; height: 54rpx; }
.lyric-btn { display: table; margin: 48rpx auto 0; padding: 16rpx 40rpx; border-radius: $r-pill; background: rgba(255,255,255,.22); color: #FFFFFF; font-size: 26rpx; font-weight: 700; }
.bottom-space { height: 100rpx; }
</style>
