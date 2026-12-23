<template>
  <ui-page bg="/static/bg-player.png" :extend-top="true">
    <view class="page">
      <view class="top" :style="{ paddingTop: statusBarHeight + 'px' }">
        <view class="top-left" @tap="back"><image class="down-ico" :src="$asset('icon-chevron-down.svg')" mode="aspectFit" /><text>歌词</text></view>
        <image class="share-ico" src="/static/icon-send.svg" mode="aspectFit" @tap="share" />
      </view>

      <view class="song-head pad">
        <image class="song-img" :src="$asset('cover0.jpg')" mode="aspectFill" />
        <view class="song-meta">
          <text class="song-name">{{ song.name }}</text>
          <text class="song-artist">{{ song.artist }}</text>
        </view>
      </view>

      <view class="lyrics pad">
        <text v-for="(line, i) in lines" :key="i" class="line" :class="{ on: i === 2 }">{{ line }}</text>
      </view>

      <view class="progress pad">
        <view class="bar"><view class="bar-on"></view><view class="knob"></view></view>
        <view class="times"><text>00:50</text><text>03:00</text></view>
      </view>

      <view class="controls">
        <image class="ctrl-ico" src="/static/icon-repeat.svg" mode="aspectFit" />
        <image class="ctrl-ico" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" style="transform:rotate(180deg)" />
        <view class="play-btn" @tap="togglePlay"><image class="play-ico" :src="$asset('icon-play.svg')" mode="aspectFit" /></view>
        <image class="ctrl-ico" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" />
        <image class="ctrl-ico" src="/static/icon-list-music.svg" mode="aspectFit" />
      </view>

      <view class="cover-btn" @tap="back">封面</view>
      <view class="bottom-space"></view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
import { dailySongs, lyrics } from '@/common/music.js'
export default {
  components: { UiPage },
  data() {
    return { statusBarHeight: 20, song: dailySongs[0], lines: lyrics, playing: false }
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
    share() { uni.showToast({ title: '分享（待实现）', icon: 'none' }) },
    togglePlay() { this.playing = !this.playing }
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
.song-head { display: flex; align-items: center; gap: 24rpx; margin-top: 40rpx; }
.song-img { flex: none; width: 110rpx; height: 110rpx; border-radius: 22rpx; }
.song-name { display: block; font-size: 34rpx; font-weight: 800; color: #FFFFFF; }
.song-artist { display: block; margin-top: 8rpx; font-size: 24rpx; color: rgba(255,255,255,.7); }
.lyrics { margin-top: 90rpx; }
.line { display: block; margin-bottom: 44rpx; font-size: 40rpx; font-weight: 700; color: rgba(255,255,255,.45); line-height: 1.4; }
.line.on { color: #FFFFFF; font-size: 44rpx; font-weight: 900; }
.progress { position: fixed; left: 0; right: 0; bottom: 240rpx; }
.bar { position: relative; height: 6rpx; border-radius: 4rpx; background: rgba(255,255,255,.35); }
.bar-on { width: 28%; height: 100%; border-radius: 4rpx; background: #FFFFFF; }
.knob { position: absolute; left: 28%; top: 50%; width: 24rpx; height: 24rpx; border-radius: 50%; background: #FFFFFF; transform: translate(-50%,-50%); }
.times { display: flex; justify-content: space-between; margin-top: 16rpx; font-size: 24rpx; color: rgba(255,255,255,.7); }
.controls { position: fixed; left: 0; right: 0; bottom: 110rpx; display: flex; align-items: center; justify-content: space-around; padding: 0 20rpx; }
.ctrl-ico { width: 44rpx; height: 44rpx; filter: brightness(0) invert(1); }
.play-btn { width: 136rpx; height: 136rpx; border-radius: 50%; background: #FFFFFF; display: grid; place-items: center; }
.play-ico { width: 54rpx; height: 54rpx; }
.cover-btn { position: fixed; left: 50%; bottom: 36rpx; transform: translateX(-50%); padding: 14rpx 36rpx; border-radius: $r-pill; background: rgba(255,255,255,.22); color: #FFFFFF; font-size: 26rpx; font-weight: 700; }
</style>
