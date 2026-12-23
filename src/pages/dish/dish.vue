<template>
  <ui-page :bg="'/static/bg-white.png'" :extend-top="true">
    <view class="page">
      <!-- 顶部大图（突破状态栏） -->
      <view class="cover">
        <image class="cover-img" :src="food.img" mode="aspectFill" />
        <view class="cover-top">
          <view class="round glass" @tap="back"><image class="back-ico" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" /></view>
          <view class="round glass fav" @tap="toggleFav"><image class="fav-ico" :src="$asset('icon-heart-fill.svg')" mode="aspectFit" /></view>
        </view>
      </view>

      <!-- 白色圆角详情卡 -->
      <view class="sheet">
        <view class="title-row">
          <text class="dish-name">{{ food.name }}</text>
          <view class="dish-love">
            <image class="heart-icon" :src="$asset('j1.png')" />
            <text>{{ food.love }}</text>
          </view>
        </view>

        <view class="tags">
          <text class="tag">{{ food.taste }}</text>
          <text class="tag">{{ food.minutes }} 分钟</text>
          <text class="tag">{{ catName }}</text>
        </view>

        <text class="desc">{{ food.desc }}</text>

        <view class="chef">
          <image class="chef-avatar" src="/static/a7.jpg" mode="aspectFill" />
          <text class="chef-name">阿树</text>
          <text class="chef-role">本周掌勺</text>
        </view>

        <text class="block-title">主要食材</text>
        <text class="block-body">{{ food.ingredients }}</text>

        <text class="block-title">口味偏好</text>
        <view class="tastes">
          <view v-for="(t, i) in tasteOpts" :key="t" class="taste-chip" :class="{ on: tasteIndex === i }" @tap="tasteIndex = i">{{ t }}</view>
        </view>

        <view class="qty-row">
          <text class="qty-label">份数</text>
          <view class="qty-ctrl">
            <view class="qty-btn minus" @tap="qty = Math.max(1, qty - 1)"><image class="qty-ico" src="/static/icon-minus.svg" mode="aspectFit" /></view>
            <text class="qty-num">{{ qty }}</text>
            <view class="qty-btn" @tap="qty++"><image class="qty-ico" src="/static/icon-plus.svg" mode="aspectFit" /></view>
          </view>
        </view>

        <text class="block-title">详情</text>
        <view class="detail-imgs">
          <image v-for="(im, i) in detailImgs" :key="i" class="detail-img" :src="im" mode="aspectFill" @tap="preview(i)" />
        </view>
        <view class="sheet-space"></view>
      </view>

      <!-- 底部确认栏 -->
      <view class="dock">
        <image class="dock-heart" :src="$asset('icon-heart-fill.svg')" mode="aspectFit" />
        <view class="dock-btn" @tap="confirm">
          <text>选好了</text>
          <image class="heart-icon" :src="$asset('j1.png')" />
          <text>{{ food.love * qty }}</text>
        </view>
      </view>
    </view>
  </ui-page>
</template>

<script>
import { foods, cats } from '@/common/data.js'
import UiPage from '@/components/ui-page.vue'
export default {
  components: { UiPage },
  data() {
    return {
      foods, foodId: 0,
      tasteOpts: ['正常', '清淡些', '酱汁另放'], tasteIndex: 0, qty: 1, fav: false,
      detailImgs: [foods[0].img, foods[1].img]
    }
  },
  onLoad(options) {
    this.foodId = Number(options && options.id !== undefined ? options.id : 0)
  },
  computed: {
    food() {
      return this.foods.find(f => f.id === this.foodId) || this.foods[0]
    },
    catName() { return cats[this.food.cat] || '主食' }
  },
  methods: {
    back() { uni.navigateBack() },
    toggleFav() { this.fav = !this.fav; uni.showToast({ title: this.fav ? '已收藏' : '已取消', icon: 'none' }) },
    preview(i) { uni.previewImage({ urls: this.detailImgs, current: i }) },
    confirm() { uni.navigateTo({ url: '/pages/cart/cart' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.glass { background: rgba(255,255,255,.72); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }
.cover { position: relative; height: 590rpx; }
.cover-img { width: 100%; height: 100%; }
.cover-top { position: absolute; top: 96rpx; left: $gutter; right: $gutter; display: flex; align-items: center; gap: 16rpx; }
.round { width: 70rpx; height: 70rpx; border-radius: 50%; display: grid; place-items: center; }
.back-ico { width: 34rpx; height: 34rpx; transform: rotate(180deg); }
.fav-ico { width: 36rpx; height: 36rpx; }

.sheet { position: relative; margin-top: -44rpx; padding: 40rpx $gutter 30rpx; border-radius: 44rpx 44rpx 0 0; background: #FFFFFF; }
.title-row { display: flex; align-items: center; justify-content: space-between; }
.dish-name { font-size: 54rpx; font-weight: 900; color: $ink; letter-spacing: -2rpx; }
.dish-love { display: flex; align-items: center; gap: 6rpx; font-size: 44rpx; font-weight: 900; color: $ink; font-family: Arial; }
.heart-icon { width: 44rpx; height: 44rpx; }
.tags { display: flex; gap: 16rpx; margin-top: 26rpx; }
.tag { padding: 12rpx 26rpx; border-radius: $r-pill; background: #F3F2EE; color: #54565E; font-size: 24rpx; font-weight: 700; }
.desc { display: block; margin-top: 34rpx; font-size: 28rpx; line-height: 1.65; color: #4C5153; }
.chef { display: flex; align-items: center; gap: 14rpx; margin-top: 30rpx; }
.chef-avatar { width: 72rpx; height: 72rpx; border-radius: 50%; }
.chef-name { font-size: 28rpx; font-weight: 800; color: $ink; }
.chef-role { font-size: 24rpx; color: $muted; }
.block-title { display: block; margin-top: 42rpx; font-size: 38rpx; font-weight: 800; color: $ink; }
.block-body { display: block; margin-top: 18rpx; font-size: 27rpx; line-height: 1.6; color: #5A5F62; }
.tastes { display: flex; gap: 18rpx; margin-top: 22rpx; }
.taste-chip { padding: 16rpx 30rpx; border-radius: $r-pill; background: #F3F2EE; color: #54565E; font-size: 26rpx; font-weight: 700; }
.taste-chip.on { background: $ink; color: $white; }
.qty-row { display: flex; align-items: center; justify-content: space-between; margin-top: 46rpx; padding-top: 34rpx; border-top: 1rpx solid rgba(26,21,33,.08); }
.qty-label { font-size: 32rpx; font-weight: 800; color: $ink; }
.qty-ctrl { display: flex; align-items: center; gap: 24rpx; }
.qty-btn { width: 64rpx; height: 64rpx; border-radius: 50%; background: $lime; display: grid; place-items: center; }
.qty-btn.minus { background: #F0EFEA; }
.qty-ico { width: 28rpx; height: 28rpx; }
.qty-num { font-size: 32rpx; font-weight: 800; color: $ink; font-family: Arial; }
.detail-imgs { display: flex; flex-direction: column; gap: 0; margin: 24rpx (-$gutter) 0; }
.detail-img { width: 100%; height: 440rpx; }
.sheet-space { height: 180rpx; }

.dock { position: fixed; left: 0; right: 0; bottom: 0; z-index: 50; display: flex; align-items: center; gap: 20rpx; padding: 24rpx $gutter calc(24rpx + env(safe-area-inset-bottom)); background: #FFFFFF; }
.dock-heart { width: 48rpx; height: 48rpx; }
.dock-btn { flex: 1; height: 96rpx; border-radius: $r-pill; background: $lime; display: flex; align-items: center; justify-content: center; gap: 12rpx; font-size: 32rpx; font-weight: 800; color: $ink; }
</style>
