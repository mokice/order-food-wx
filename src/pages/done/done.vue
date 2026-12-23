<template>
  <ui-page :bg="$asset('sport-bg.png')" :show-back="true" title="" back-url="/pages/index/index?tab=1">
    <view class="page">
      <view class="shoe">
        <image class="shoe-img" :src="$asset('j2.png')" mode="aspectFit" />
      </view>

      <view class="congrats">今天也练啦！</view>
      <view class="sub">90/90 转髋 · 已打卡</view>
      <view class="gain">
        <text class="plus">+</text>
        <image class="heart" :src="$asset('j1.png')" />
        <text class="gain-num">5</text>
      </view>

      <view class="stats">
        <view class="stat"><text class="stat-num">3</text><text class="stat-label">运动分钟</text></view>
        <view class="stat"><text class="stat-num">12</text><text class="stat-label">消耗千卡</text></view>
        <view class="stat"><text class="stat-num">128</text><text class="stat-label">爱心余额</text></view>
      </view>

      <view class="actions">
        <view class="share-btn" @tap="share">分享到推荐圈</view>
        <view class="order-btn" @tap="goOrder">用爱心点餐<image class="arrow-ico" src="/static/icon-arrow-right.svg" mode="aspectFit" /></view>
      </view>
      <view class="bottom-space"></view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
import { goHomeTab } from '@/common/nav.js'
export default {
  components: { UiPage },
  methods: {
    share() { uni.showToast({ title: '已分享到推荐圈', icon: 'none' }) },
    goOrder() { goHomeTab(0) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.glass { background: rgba(255,255,255,.72); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }
.shoe { display: flex; justify-content: center; margin-top: 220rpx; }
.shoe-img { width: 440rpx; height: 440rpx; }
.congrats { margin-top: 40rpx; text-align: center; font-size: 60rpx; font-weight: 900; color: $ink; letter-spacing: -2rpx; }
.sub { margin-top: 16rpx; text-align: center; font-size: 28rpx; color: $ink-soft; }
.gain { display: flex; align-items: center; justify-content: center; gap: 10rpx; margin-top: 44rpx; font-family: Arial; }
.plus { font-size: 48rpx; font-weight: 900; color: $ink; }
.heart { width: 52rpx; height: 52rpx; }
.gain-num { font-size: 56rpx; font-weight: 900; color: $ink; }
.stats { display: flex; align-items: center; justify-content: space-around; margin: 60rpx $gutter 0; padding: 40rpx 0; border-radius: 40rpx; background: #FFFFFF; box-shadow: 0 10rpx 30rpx rgba(60,90,80,.06); }
.stat { display: flex; flex-direction: column; align-items: center; }
.stat-num { font-size: 56rpx; font-weight: 900; color: $ink; font-family: Arial; line-height: 1; }
.stat-label { margin-top: 14rpx; font-size: 24rpx; color: $muted; }
.actions { margin: 66rpx $gutter 0; }
.share-btn { height: 106rpx; border-radius: $r-pill; background: $ink; color: $white; display: grid; place-items: center; font-size: 32rpx; font-weight: 800; }
.order-btn { display: flex; align-items: center; justify-content: center; gap: 12rpx; height: 106rpx; margin-top: 24rpx; border-radius: $r-pill; background: $lime; color: $ink; font-size: 32rpx; font-weight: 800; }
.arrow-ico { width: 32rpx; height: 32rpx; }
.bottom-space { height: 80rpx; }
</style>
