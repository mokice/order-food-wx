<template>
  <ui-page title="歌单" :show-back="true" :bg="$asset('music-bg.png')">
    <view class="page">
      <view class="hero">
        <view class="cover-wrap">
          <image class="cover" :src="list.img" mode="aspectFill" />
        </view>
        <view class="hero-meta">
          <text class="owner">小满的歌单</text>
          <text class="name">{{ list.name }}</text>
          <text class="count">{{ list.count }}</text>
        </view>
      </view>

      <view class="play-all" @tap="playAll">
        <image class="play-ico" :src="$asset('icon-play.svg')" mode="aspectFit" />
        <text>播放全部</text>
      </view>

      <view class="list pad">
        <view v-for="(s, i) in list.songs" :key="i" class="song-row" @tap="play(s)">
          <image class="song-img" :src="s.img" mode="aspectFill" />
          <view class="song-meta">
            <text class="song-name">{{ s.name }}</text>
            <text class="song-artist">{{ s.artist }}</text>
          </view>
          <text class="more" @tap.stop="more">•••</text>
        </view>
      </view>
      <ui-empty v-if="!list.songs.length" text="歌单里还没有歌曲" />
      <view class="bottom-space"></view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
import UiEmpty from '@/components/ui-empty.vue'
import { playlists } from '@/common/music.js'
export default {
  components: { UiPage, UiEmpty },
  data() { return { list: playlists[1] } },
  onLoad(options) {
    const name = options && options.name
    if (name) {
      const found = playlists.find(p => p.name === decodeURIComponent(name))
      if (found) this.list = found
    }
  },
  methods: {
    playAll() { uni.navigateTo({ url: '/pages/player/player' }) },
    play(s) { uni.navigateTo({ url: '/pages/player/player?name=' + encodeURIComponent(s.name) }) },
    more() { uni.showToast({ title: '更多操作（待实现）', icon: 'none' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.hero { display: flex; align-items: center; gap: 34rpx; margin-top: 24rpx; padding: 0 $gutter; }
.cover-wrap { flex: none; width: 394rpx; height: 394rpx; padding: 14rpx; border-radius: 44rpx; background: #FFFFFF; transform: rotate(-7deg); box-shadow: 0 18rpx 40rpx rgba(80,60,120,.18); box-sizing: border-box; }
.cover { width: 100%; height: 100%; border-radius: 34rpx; }
.hero-meta { flex: 1; min-width: 0; }
.owner { display: block; font-size: 24rpx; color: $ink-soft; }
.name { display: block; margin-top: 16rpx; font-size: 50rpx; font-weight: 900; color: $ink; letter-spacing: -2rpx; }
.count { display: block; margin-top: 16rpx; font-size: 26rpx; color: $ink-soft; }
.play-all { display: flex; align-items: center; justify-content: center; gap: 16rpx; height: 104rpx; margin: 40rpx $gutter 24rpx; border-radius: $r-pill; background: $ink; color: $white; font-size: 32rpx; font-weight: 800; }
.play-ico { width: 30rpx; height: 30rpx; filter: brightness(0) invert(1); }
.list { margin-top: 10rpx; }
.song-row { display: flex; align-items: center; gap: 24rpx; padding: 20rpx 0; }
.song-img { flex: none; width: 110rpx; height: 110rpx; border-radius: 22rpx; }
.song-meta { flex: 1; min-width: 0; }
.song-name { display: block; font-size: 31rpx; font-weight: 800; color: $ink; }
.song-artist { display: block; margin-top: 8rpx; font-size: 24rpx; color: $muted; }
.more { font-size: 32rpx; color: $ink; letter-spacing: 2rpx; }
.bottom-space { height: 100rpx; }
</style>
