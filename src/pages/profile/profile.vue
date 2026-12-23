<template>
  <ui-page bg="/static/bg-profile.png" :extend-top="true">
    <view class="page">
      <!-- 海景 banner -->
      <view class="banner" :style="{ height: 'calc(' + statusBarHeight + 'px + 460rpx)' }">
        <image class="banner-img" :src="$asset('sea-photo.png')" mode="aspectFill" />
        <view class="banner-top" :style="{ top: statusBarHeight + 'px' }">
          <view class="round" @tap="back"><image class="back-ico" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" /></view>
          <view class="round" @tap="goEdit"><image class="edit-ico" src="/static/icon-pencil.svg" mode="aspectFit" /></view>
        </view>
      </view>

      <!-- 头像 + 资料 -->
      <view class="profile pad">
        <image class="avatar" :src="$asset('a6.jpg')" mode="aspectFill" />
        <view class="name-row">
          <text class="name">{{ user.name }}</text>
          <text class="meta">{{ user.sex }} · {{ user.city }}</text>
        </view>
        <text class="bio">{{ user.bio }}</text>
      </view>

      <!-- 喜欢的菜 -->
      <view class="section pad">
        <text class="section-title">喜欢的菜</text>
        <view class="foods">
          <view v-for="(f, i) in foods" :key="i" class="food-item" @tap="goDish(f.id)">
            <image class="food-img" :src="f.img" mode="aspectFill" />
            <text class="food-name">{{ f.name }}</text>
          </view>
        </view>
      </view>

      <!-- 推荐音乐 -->
      <view class="section pad">
        <text class="section-title">推荐音乐</text>
        <view v-for="(s, i) in songs" :key="i" class="song-row" @tap="goPlayer">
          <image class="song-img" :src="s.img" mode="aspectFill" />
          <view class="song-meta">
            <text class="song-name">{{ s.name }}</text>
            <text class="song-artist">{{ s.artist }}</text>
          </view>
          <text class="more">•••</text>
        </view>
      </view>

      <view class="section pad">
        <text class="section-title">生活动态</text>
        <view v-for="(m, i) in moments" :key="i" class="moment">
          <image class="m-avatar" :src="$asset('a6.jpg')" mode="aspectFill" />
          <view class="m-body">
            <text class="m-name">{{ m.name }}</text>
            <text class="m-text">{{ m.text }}</text>
            <view class="m-card" @tap="goExercise">
              <image class="m-card-img" :src="m.img" mode="aspectFill" />
              <view class="m-card-meta">
                <text class="m-card-sub">{{ m.sub }}</text>
                <text class="m-card-name">{{ m.title }}</text>
              </view>
              <image class="m-play" src="/static/icon-circle-play.svg" mode="aspectFit" />
            </view>
            <view class="m-foot">
              <text class="m-time">{{ m.time }}</text>
              <view class="m-acts">
                <image class="m-act" :src="m.liked ? '/static/icon-heart-fill.svg' : '/static/icon-heart-ink.svg'" mode="aspectFit" />
                <image class="m-act" src="/static/icon-message.svg" mode="aspectFit" />
              </view>
            </view>
            <view class="m-likes">
              <image class="m-like-ico" src="/static/icon-heart-ink.svg" mode="aspectFit" />
              <text>{{ m.likes }}</text>
            </view>
          </view>
        </view>
      </view>
      <view class="bottom-space"></view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
import { user, foods } from '@/common/data.js'
import { dailySongs } from '@/common/music.js'
export default {
  components: { UiPage },
  data() {
    return {
      statusBarHeight: 20,
      user,
      foods: [foods[0], foods[3], foods[6]],
      songs: [dailySongs[0], dailySongs[2]],
      moments: [
        {
          name: '小满', text: '坐了一下午，终于想起挪挪腿。',
          sub: '单个动作 · 3 分钟', title: '90/90 转髋', img: '/static/figma/share_bitmap_2.png',
          time: '昨天 18:07', likes: '阿树', liked: false
        },
        {
          name: '小满', text: '江边新路线，约下次。',
          sub: '训练项目 · 30 分钟', title: '轻松跑 3 公里', img: '/static/figma/week_bitmap_2.png',
          time: '周二 20:15', likes: '阿树、周屿、小满', liked: true
        }
      ]
    }
  },
  created() {
    try { this.statusBarHeight = uni.getSystemInfoSync().statusBarHeight || 20 } catch (e) {}
  },
  methods: {
    back() { uni.navigateBack() },
    goEdit() { uni.navigateTo({ url: '/pages/edit/edit' }) },
    goDish(id) { uni.navigateTo({ url: `/pages/dish/dish?id=${id}` }) },
    goPlayer() { uni.navigateTo({ url: '/pages/player/player' }) },
    goExercise() { uni.navigateTo({ url: '/pages/exercise/exercise' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.banner { position: relative; }
.banner-img { width: 100%; height: 100%; border-radius: 0 0 100rpx 0; }
.banner-top { position: absolute; left: $gutter; display: flex; gap: 20rpx; }
.round { width: 70rpx; height: 70rpx; border-radius: 50%; background: rgba(255,255,255,.75); display: grid; place-items: center; }
.back-ico { width: 34rpx; height: 34rpx; transform: rotate(180deg); }
.edit-ico { width: 32rpx; height: 32rpx; }
.profile { position: relative; }
.avatar { width: 180rpx; height: 180rpx; border-radius: 50%; border: 8rpx solid #FFFFFF; margin-top: -90rpx; box-shadow: 0 8rpx 24rpx rgba(0,0,0,.1); }
.name-row { display: flex; align-items: center; gap: 16rpx; margin-top: 20rpx; }
.name { font-size: 60rpx; font-weight: 900; color: $ink; letter-spacing: -2rpx; }
.meta { padding: 10rpx 22rpx; border-radius: $r-pill; background: rgba(26,21,33,.06); color: $ink-soft; font-size: 24rpx; font-weight: 700; }
.bio { display: block; margin-top: 16rpx; font-size: 28rpx; color: $ink-soft; }
.section { margin-top: 50rpx; }
.section-title { display: block; font-size: 40rpx; font-weight: 900; color: $ink; margin-bottom: 26rpx; }
.foods { display: flex; gap: 20rpx; }
.food-item { flex: 1; }
.food-img { width: 100%; height: 210rpx; border-radius: 24rpx; }
.food-name { display: block; margin-top: 12rpx; font-size: 26rpx; font-weight: 700; color: $ink; }
.song-row { display: flex; align-items: center; gap: 22rpx; padding: 16rpx 0; }
.song-img { flex: none; width: 110rpx; height: 110rpx; border-radius: 22rpx; }
.song-meta { flex: 1; }
.song-name { display: block; font-size: 31rpx; font-weight: 800; color: $ink; }
.song-artist { display: block; margin-top: 8rpx; font-size: 24rpx; color: $muted; }
.more { font-size: 32rpx; color: $ink; letter-spacing: 2rpx; }
.moment { display: flex; align-items: flex-start; gap: 20rpx; padding: 30rpx 0 34rpx; border-bottom: 1rpx solid rgba(26,21,33,.08); }
.moment:last-child { border-bottom: none; }
.m-avatar { flex: none; width: 76rpx; height: 76rpx; border-radius: 50%; }
.m-body { flex: 1; min-width: 0; }
.m-name { display: block; font-size: 28rpx; font-weight: 800; color: $ink; }
.m-text { display: block; margin-top: 10rpx; font-size: 29rpx; color: $ink; }
.m-card { display: flex; align-items: center; gap: 20rpx; margin-top: 16rpx; padding: 18rpx; border-radius: 28rpx; background: #F0F2F5; }
.m-card-img { flex: none; width: 104rpx; height: 104rpx; border-radius: 20rpx; }
.m-card-meta { flex: 1; min-width: 0; }
.m-card-sub { display: block; font-size: 22rpx; color: $muted; }
.m-card-name { display: block; margin-top: 8rpx; font-size: 29rpx; font-weight: 800; color: $ink; }
.m-play { flex: none; width: 48rpx; height: 48rpx; }
.m-foot { display: flex; align-items: center; justify-content: space-between; margin-top: 20rpx; }
.m-time { font-size: 23rpx; color: $muted; }
.m-acts { display: flex; align-items: center; gap: 28rpx; }
.m-act { width: 34rpx; height: 34rpx; }
.m-likes { display: inline-flex; align-items: center; gap: 8rpx; margin-top: 20rpx; padding: 12rpx 24rpx; border-radius: $r-pill; background: #F2F4F6; font-size: 23rpx; color: $ink-soft; }
.m-like-ico { width: 26rpx; height: 26rpx; }
.bottom-space { height: 100rpx; }
</style>
