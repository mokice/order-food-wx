<template>
  <ui-page bg="/static/bg-login.png" :extend-top="true">
    <view class="page">
      <view class="mascot">
        <image class="star-l" src="/static/icon-star-orange.svg" mode="aspectFit" />
        <image class="star-r" src="/static/icon-star-purple.svg" mode="aspectFit" />
        <image class="mascot-img" src="/static/j0.png" mode="aspectFit" />
      </view>

      <view class="brand">碰个饭</view>
      <view class="slogan">动一动，攒颗心，一起吃顿饭。</view>

      <view class="bottom">
        <view class="wx-btn" @tap="login">
          <image class="wx-ico" src="/static/icon-wechat.svg" mode="aspectFit" />
          <text>微信一键登录</text>
        </view>
        <view class="agree" @tap="agreed = !agreed">
          <view class="checkbox" :class="{ on: agreed }"><view v-if="agreed" class="tick"></view></view>
          <text>我已阅读并同意用户协议与隐私政策</text>
        </view>
        <text class="policy" @tap="viewPolicy">查看协议与隐私说明</text>
      </view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
export default {
  components: { UiPage },
  data() { return { agreed: false } },
  methods: {
    login() {
      if (!this.agreed) return uni.showToast({ title: '请先同意用户协议', icon: 'none' })
      uni.showToast({ title: '微信登录（待实现）', icon: 'none' })
      setTimeout(() => uni.reLaunch({ url: '/pages/index/index' }), 600)
    },
    viewPolicy() { uni.showToast({ title: '协议与隐私说明（待实现）', icon: 'none' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; overflow: hidden; }
.mascot { position: relative; display: flex; justify-content: center; margin-top: 150rpx; height: 680rpx; }
.mascot-img { width: 692rpx; height: 692rpx; }
.star-l { position: absolute; left: 40rpx; top: 90rpx; width: 64rpx; height: 64rpx; transform: rotate(20deg); }
.star-r { position: absolute; right: 4rpx; top: 440rpx; width: 76rpx; height: 76rpx; }
.brand { text-align: center; font-size: 96rpx; font-weight: 900; color: $ink; letter-spacing: -4rpx; }
.slogan { margin-top: 20rpx; text-align: center; font-size: 30rpx; color: $ink-soft; }
.bottom { position: fixed; left: 0; right: 0; bottom: calc(80rpx + env(safe-area-inset-bottom)); padding: 0 $gutter; }
.wx-btn { display: flex; align-items: center; justify-content: center; gap: 16rpx; height: 106rpx; border-radius: $r-pill; background: #07C160; color: #FFFFFF; font-size: 34rpx; font-weight: 800; }
.wx-ico { width: 44rpx; height: 44rpx; filter: brightness(0) invert(1); }
.agree { display: flex; align-items: center; justify-content: center; gap: 12rpx; margin-top: 30rpx; font-size: 24rpx; color: $ink-soft; }
.checkbox { width: 32rpx; height: 32rpx; border-radius: 50%; border: 2rpx solid $muted; display: grid; place-items: center; }
.checkbox.on { border-color: #07C160; }
.tick { width: 16rpx; height: 16rpx; border-radius: 50%; background: #07C160; }
.policy { display: block; margin-top: 18rpx; text-align: center; font-size: 24rpx; color: $muted; text-decoration: underline; }
</style>
