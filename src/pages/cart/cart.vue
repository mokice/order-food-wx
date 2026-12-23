<template>
  <ui-page title="确认点餐" :show-back="true" :bg="'/static/bg-gradient.png'">
    <view class="page">
      <view class="head pad">
        <text class="head-title">今天 · 晚餐</text>
        <view class="balance glass" @tap="goWallet">
          <image class="heart-icon" :src="$asset('j1.png')" />
          <text class="balance-num">{{ user.love }}</text>
          <text class="balance-arrow">›</text>
        </view>
      </view>

      <!-- 菜品列表 -->
      <view class="list pad">
        <view v-for="item in items" :key="item.id" class="row">
          <image class="row-img" :src="item.img" mode="aspectFill" />
          <view class="row-meta">
            <text class="row-name">{{ item.name }}</text>
            <text class="row-sub">正常</text>
            <view class="row-love">
              <image class="heart-icon" :src="$asset('j1.png')" />
              <text>{{ item.love }}</text>
            </view>
          </view>
          <view class="qty-ctrl">
            <view class="qty-btn minus" @tap="item.qty = Math.max(1, item.qty - 1)"><image class="qty-ico" src="/static/icon-minus.svg" mode="aspectFit" /></view>
            <text class="qty-num">{{ item.qty }}</text>
            <view class="qty-btn" @tap="item.qty++"><image class="qty-ico" src="/static/icon-plus.svg" mode="aspectFit" /></view>
          </view>
        </view>
      </view>

      <!-- 给主厨捎句话 -->
      <view class="note pad">
        <text class="note-title">给主厨捎句话</text>
        <view class="note-box">
          <textarea class="note-input" v-model="note" placeholder="比如，米饭少一点就好～" placeholder-class="ph" />
        </view>
      </view>

      <view class="remain pad">
        <text>点餐后剩余</text>
        <view class="remain-love"><image class="heart-icon" :src="$asset('j1.png')" /><text>{{ remain }}</text></view>
      </view>
      <view class="bottom-space"></view>

      <!-- 底部确认栏 -->
      <view class="dock">
        <view class="total">
          <text class="total-label">合计</text>
          <image class="heart-icon" :src="$asset('j1.png')" />
          <text class="total-num">{{ total }}</text>
        </view>
        <view class="dock-btn" @tap="confirm">确认点餐</view>
      </view>
    </view>
  </ui-page>
</template>

<script>
import { foods, user } from '@/common/data.js'
import UiPage from '@/components/ui-page.vue'
export default {
  components: { UiPage },
  data() {
    return {
      user, note: '',
      items: [
        { id: 0, name: '照烧鸡腿饭', love: 32, qty: 1, img: foods[0].img },
        { id: 6, name: '杨枝甘露', love: 15, qty: 1, img: foods[6].img }
      ]
    }
  },
  computed: {
    total() { return this.items.reduce((s, i) => s + i.love * i.qty, 0) },
    remain() { return this.user.love - this.total }
  },
  methods: {
    goWallet() { uni.navigateTo({ url: '/pages/wallet/wallet' }) },
    confirm() { uni.navigateTo({ url: '/pages/ordered/ordered' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.glass { background: rgba(255,255,255,.72); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }
.head { display: flex; align-items: center; justify-content: space-between; margin-top: 12rpx; }
.head-title { font-size: 50rpx; font-weight: 900; color: $ink; letter-spacing: -2rpx; }
.balance { display: flex; align-items: center; gap: 8rpx; height: 66rpx; padding: 0 22rpx; border-radius: $r-pill; }
.heart-icon { width: 40rpx; height: 40rpx; }
.balance-num { font-size: 34rpx; font-weight: 800; color: $ink; font-family: Arial; }
.balance-arrow { font-size: 34rpx; color: $muted; }
.list { margin-top: 34rpx; }
.row { display: flex; align-items: center; gap: 24rpx; padding: 24rpx 0; border-bottom: 1rpx solid rgba(26,21,33,.07); }
.row-img { flex: none; width: 154rpx; height: 156rpx; border-radius: 26rpx; }
.row-meta { flex: 1; min-width: 0; }
.row-name { display: block; font-size: 31rpx; font-weight: 800; color: $ink; }
.row-sub { display: block; margin-top: 8rpx; font-size: 24rpx; color: $muted; }
.row-love { display: flex; align-items: center; gap: 4rpx; margin-top: 14rpx; font-size: 32rpx; font-weight: 800; color: $ink; font-family: Arial; }
.qty-ctrl { display: flex; align-items: center; gap: 16rpx; }
.qty-btn { width: 58rpx; height: 58rpx; border-radius: 50%; background: $lime; display: grid; place-items: center; }
.qty-btn.minus { background: #F0EFEA; }
.qty-ico { width: 26rpx; height: 26rpx; }
.qty-num { font-size: 30rpx; font-weight: 800; color: $ink; font-family: Arial; }
.note { margin-top: 48rpx; }
.note-title { display: block; font-size: 38rpx; font-weight: 800; color: $ink; }
.note-box { margin-top: 26rpx; padding: 30rpx; border-radius: 34rpx; background: rgba(26,21,33,.05); }
.note-input { width: 100%; height: 140rpx; font-size: 28rpx; color: $ink; }
.ph { color: #9A9A9A; }
.remain { display: flex; align-items: center; justify-content: space-between; margin-top: 48rpx; font-size: 27rpx; color: $ink-soft; }
.remain-love { display: flex; align-items: center; gap: 6rpx; font-size: 32rpx; font-weight: 800; color: $ink; font-family: Arial; }
.bottom-space { height: 200rpx; }

.dock { position: fixed; left: 0; right: 0; bottom: 0; z-index: 50; display: flex; align-items: center; gap: 24rpx; padding: 24rpx $gutter calc(24rpx + env(safe-area-inset-bottom)); background: #FFFFFF; }
.total { display: flex; align-items: center; gap: 8rpx; }
.total-label { font-size: 30rpx; font-weight: 800; color: $ink; }
.total-num { font-size: 44rpx; font-weight: 900; color: $ink; font-family: Arial; }
.dock-btn { flex: 1; height: 96rpx; border-radius: $r-pill; background: $lime; display: grid; place-items: center; font-size: 32rpx; font-weight: 800; color: $ink; }
</style>
