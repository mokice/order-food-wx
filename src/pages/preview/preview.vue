<template>
  <ui-page title="点餐" :show-back="true" :scrolled="scrolled" bg="/static/img/home-bg.png">
    <view class="pad">
      <!-- 分段切换 -->
      <view class="switch glass">
        <view class="seg on">我要点餐</view>
        <view class="seg">设计菜单</view>
      </view>

      <!-- 标题 -->
      <view class="welcome-row">
        <text class="welcome-title">今天吃点啥?</text>
        <view class="balance glass">
          <image class="heart" src="/static/img/3d/j1.png" />
          <text class="balance-num">128</text>
          <text class="balance-arrow">›</text>
        </view>
      </view>
      <view class="date">📅 6 月 18 日　周四 · 晚餐 ⌄</view>

      <!-- 大图 -->
      <view class="hero">
        <image class="hero-img" src="/static/img/food/f0.jpg" mode="aspectFill" />
        <view class="sticker">✳ 主厨推荐</view>
        <view class="hero-caption">
          <text class="hero-name">照烧鸡腿饭</text>
          <text class="hero-love">💗 32 / 份</text>
        </view>
      </view>

      <view class="section-title">这餐有啥</view>
      <!-- 菜品网格 -->
      <view class="grid">
        <view class="tile" v-for="f in foods" :key="f.id">
          <image class="tile-img" :src="f.img" mode="aspectFill" />
          <text class="tile-name">{{ f.name }}</text>
          <text class="tile-love">💗 {{ f.love }}</text>
        </view>
      </view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
export default {
  components: { UiPage },
  data() {
    return {
      scrolled: false,
      foods: [
        { id: 1, name: '番茄炖牛腩', love: 38, img: '/static/img/food/f1.jpg' },
        { id: 3, name: '柠香蒜蓉虾', love: 30, img: '/static/img/food/f3.jpg' },
        { id: 5, name: '牛油果沙拉', love: 18, img: '/static/img/food/f5.jpg' },
        { id: 4, name: '老上海葱油面', love: 16, img: '/static/img/food/f4.jpg' }
      ]
    }
  },
  onPageScroll(e) {
    this.scrolled = e.scrollTop > 60
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.pad { padding: 0 $gutter; }
.glass { background: rgba(255,255,255,.68); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px); }
.switch { display: inline-flex; padding: 6rpx; border-radius: $r-pill; margin: 16rpx 0 24rpx; }
.seg { padding: 14rpx 34rpx; font-size: 26rpx; font-weight: 700; color: $ink-soft; border-radius: $r-pill; }
.seg.on { background: $ink; color: #fff; }
.welcome-row { display: flex; align-items: center; justify-content: space-between; }
.welcome-title { font-size: 40rpx; font-weight: 900; color: $ink; }
.balance { display: flex; align-items: center; gap: 8rpx; height: 64rpx; padding: 0 20rpx; border-radius: $r-pill; }
.heart { width: 38rpx; height: 38rpx; }
.balance-num { font-size: 32rpx; font-weight: 800; font-family: Arial; }
.balance-arrow { font-size: 32rpx; color: $muted; }
.date { margin-top: 8rpx; margin-bottom: 24rpx; font-size: 23rpx; color: $ink-soft; }
.hero { position: relative; height: 440rpx; border-radius: 24rpx 96rpx 24rpx 24rpx; overflow: hidden; }
.hero-img { width: 100%; height: 100%; }
.sticker { position: absolute; top: 28rpx; left: 12rpx; background: $lime; color: $ink; font-size: 25rpx; font-weight: 800; padding: 12rpx 20rpx; border-radius: 14rpx; transform: rotate(-7deg); }
.hero-caption { position: absolute; left: 32rpx; bottom: 32rpx; color: #fff; }
.hero-name { display: block; font-size: 48rpx; font-weight: 900; }
.hero-love { font-size: 26rpx; }
.section-title { font-size: 34rpx; font-weight: 800; margin: 32rpx 0 20rpx; }
.grid { display: flex; flex-wrap: wrap; gap: 24rpx; }
.tile { width: calc(50% - 12rpx); }
.tile-img { width: 100%; height: 220rpx; border-radius: 30rpx; }
.tile-name { display: block; font-size: 28rpx; font-weight: 700; margin-top: 10rpx; }
.tile-love { font-size: 25rpx; color: $ink; }
</style>
