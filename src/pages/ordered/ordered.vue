<template>
  <ui-page :show-back="true" :bg="'/static/bg-gradient.png'" :extend-top="true">
    <view class="page">
      <view class="back-btn glass" @tap="back"><image class="back-ico" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" /></view>

      <!-- 3D 饭团 -->
      <view class="mascot">
        <image class="mascot-img" src="/static/j0.png" mode="aspectFit" />
      </view>

      <view class="congrats">点好啦，等开饭！</view>
      <view class="left-love">
        <text>剩余</text>
        <image class="heart-icon" :src="$asset('j1.png')" />
        <text>{{ user.love }}</text>
        <text>爱心值</text>
      </view>

      <!-- 订单卡 -->
      <view class="order-card">
        <view class="order-head">
          <text class="order-date">6 月 17 日 · 晚餐</text>
          <text class="order-state">已点餐</text>
        </view>
        <view class="order-row">
          <image class="order-img" :src="foods[2].img" mode="aspectFill" />
          <view class="order-meta">
            <text class="order-name">脆底鲜肉煎饺</text>
            <text class="order-sub">正常 × 1</text>
          </view>
          <view class="order-love">
            <image class="heart-icon" :src="$asset('j1.png')" />
            <text>20</text>
          </view>
        </view>
        <view class="order-note">留言　醋多放些</view>
        <view class="order-foot">
          <text class="order-no">编号 0617-02</text>
          <view class="order-total"><text>合计</text><image class="heart-icon" :src="$asset('j1.png')" /><text>20</text></view>
        </view>
      </view>

      <view class="bottom-space"></view>

      <!-- 底部按钮 -->
      <view class="dock">
        <view class="dock-btn" @tap="backTable">回到饭桌</view>
      </view>
    </view>
  </ui-page>
</template>

<script>
import { foods, user } from '@/common/data.js'
import UiPage from '@/components/ui-page.vue'
import { goHomeTab } from '@/common/nav.js'
export default {
  components: { UiPage },
  data() { return { foods, user } },
  methods: {
    back() { uni.navigateBack() },
    backTable() { goHomeTab(0) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.glass { background: rgba(255,255,255,.72); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }
.back-btn { position: absolute; top: 96rpx; left: $gutter; width: 70rpx; height: 70rpx; border-radius: 50%; display: grid; place-items: center; z-index: 5; }
.back-ico { width: 34rpx; height: 34rpx; transform: rotate(180deg); }
.mascot { display: flex; justify-content: center; margin-top: 230rpx; }
.mascot-img { width: 300rpx; height: 300rpx; }
.congrats { margin-top: 30rpx; text-align: center; font-size: 56rpx; font-weight: 900; color: $ink; letter-spacing: -2rpx; }
.left-love { display: flex; align-items: center; justify-content: center; gap: 8rpx; margin-top: 18rpx; font-size: 28rpx; color: $ink-soft; }
.heart-icon { width: 38rpx; height: 38rpx; }
.left-love text:nth-child(3) { font-size: 32rpx; font-weight: 800; color: $ink; font-family: Arial; }
.order-card { margin: 70rpx $gutter 0; padding: 34rpx 30rpx 30rpx; border-radius: 40rpx; background: #FFFFFF; box-shadow: 0 12rpx 34rpx rgba(60,90,80,.07); }
.order-head { display: flex; align-items: center; justify-content: space-between; }
.order-date { font-size: 34rpx; font-weight: 800; color: $ink; }
.order-state { padding: 10rpx 22rpx; border-radius: $r-pill; background: #F3F2EE; color: #54565E; font-size: 23rpx; font-weight: 700; }
.order-row { display: flex; align-items: center; gap: 20rpx; margin-top: 28rpx; }
.order-img { flex: none; width: 110rpx; height: 110rpx; border-radius: 22rpx; }
.order-meta { flex: 1; }
.order-name { display: block; font-size: 30rpx; font-weight: 800; color: $ink; }
.order-sub { display: block; margin-top: 8rpx; font-size: 24rpx; color: $muted; }
.order-love { display: flex; align-items: center; gap: 4rpx; font-size: 34rpx; font-weight: 800; color: $ink; font-family: Arial; }
.order-note { margin-top: 26rpx; font-size: 26rpx; color: $muted; }
.order-foot { display: flex; align-items: center; justify-content: space-between; margin-top: 34rpx; padding-top: 28rpx; border-top: 1rpx solid rgba(26,21,33,.08); }
.order-no { font-size: 24rpx; color: $muted; }
.order-total { display: flex; align-items: center; gap: 6rpx; font-size: 28rpx; font-weight: 800; color: $ink; }
.bottom-space { height: 200rpx; }
.dock { position: fixed; left: 0; right: 0; bottom: 0; z-index: 50; padding: 24rpx $gutter calc(24rpx + env(safe-area-inset-bottom)); background: #FFFFFF; }
.dock-btn { height: 96rpx; border-radius: $r-pill; background: $lime; display: grid; place-items: center; font-size: 32rpx; font-weight: 800; color: $ink; }
</style>
