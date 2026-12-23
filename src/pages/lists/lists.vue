<template>
  <ui-page title="我的歌单" :show-back="true" :bg="$asset('music-bg.png')">
    <view class="page">
      <view class="head pad">
        <text class="head-title">收藏与创建</text>
        <text class="new-btn" @tap="createList">新建歌单 ›</text>
      </view>
      <view class="list pad">
        <view v-for="(p, i) in playlists" :key="i" class="row" @tap="open(p)">
          <image class="row-img" :src="p.img" mode="aspectFill" />
          <view class="row-meta">
            <text class="row-name">{{ p.name }}</text>
            <text class="row-count">{{ p.count }}</text>
          </view>
          <image class="arrow" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" />
        </view>
      </view>
      <ui-empty v-if="!playlists.length" text="还没有歌单" />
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
  data() { return { playlists } },
  methods: {
    createList() { uni.showToast({ title: '新建歌单（待实现）', icon: 'none' }) },
    open(p) { uni.navigateTo({ url: `/pages/playlist/playlist?name=${encodeURIComponent(p.name)}` }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.head { display: flex; align-items: center; justify-content: space-between; margin-top: 30rpx; }
.head-title { font-size: 46rpx; font-weight: 900; color: $ink; letter-spacing: -1rpx; }
.new-btn { font-size: 26rpx; color: $ink-soft; }
.list { margin-top: 34rpx; }
.row { display: flex; align-items: center; gap: 26rpx; padding: 22rpx 0; }
.row-img { flex: none; width: 110rpx; height: 110rpx; border-radius: 22rpx; }
.row-meta { flex: 1; }
.row-name { display: block; font-size: 32rpx; font-weight: 800; color: $ink; }
.row-count { display: block; margin-top: 8rpx; font-size: 24rpx; color: $muted; }
.arrow { width: 28rpx; height: 28rpx; }
.bottom-space { height: 100rpx; }
</style>
