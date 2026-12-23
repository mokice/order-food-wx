<template>
  <ui-page bg="/static/bg-routine.png" :extend-top="true">
    <view class="page">
      <view class="cover" :style="{ height: 'calc(' + statusBarHeight + 'px + 620rpx)' }">
        <view class="cover-top" :style="{ top: statusBarHeight + 'px' }">
          <view class="round glass" @tap="back"><image class="back-ico" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" /></view>
          <view class="round glass" @tap="share"><image class="share-ico" src="/static/icon-share.svg" mode="aspectFit" /></view>
        </view>
        <view class="cover-tag">髋部灵活性　/　01</view>
      </view>

      <view class="sheet">
        <view class="title-row">
          <text class="title">90/90 转髋</text>
          <image class="star" src="/static/icon-star-purple.svg" mode="aspectFit" />
        </view>
        <view class="tags">
          <text class="tag"><image class="tag-ico" src="/static/icon-timer.svg" mode="aspectFit" />3 分钟</text>
          <text class="tag">双侧交替</text>
          <text class="tag">约 12 千卡</text>
        </view>

        <text class="block-title">动作要领</text>
        <view v-for="(s, i) in steps" :key="i" class="step-row">
          <text class="step-no">{{ ('0' + (i + 1)) }}</text>
          <text class="step-text">{{ s }}</text>
        </view>
        <text class="tip">动作以舒适为宜，不适时请停止练习。</text>
        <view class="sheet-space"></view>
      </view>

      <view class="dock">
        <view class="recommend" @tap="recommend"><image class="send-ico" src="/static/icon-send.svg" mode="aspectFit" /><text>推荐</text></view>
        <view class="dock-btn" @tap="start"><image class="play-ico" :src="$asset('icon-play.svg')" mode="aspectFit" /><text>开始跟练</text></view>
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
      statusBarHeight: 20,
      steps: [
        '坐姿，两侧屈膝，双手放在身后支撑。',
        '双膝慢慢倒向一侧，前后腿各弯曲约 90°。',
        '回到中间，再换另一侧，保持自然呼吸。'
      ]
    }
  },
  created() {
    try { this.statusBarHeight = uni.getSystemInfoSync().statusBarHeight || 20 } catch (e) {}
  },
  methods: {
    back() { uni.navigateBack() },
    share() { uni.showToast({ title: '分享（待实现）', icon: 'none' }) },
    recommend() { uni.showToast({ title: '已推荐到圈子', icon: 'none' }) },
    start() { uni.navigateTo({ url: '/pages/timer/timer' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.glass { background: rgba(255,255,255,.72); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }
.cover { position: relative; }
.cover-top { position: absolute; left: $gutter; right: $gutter; display: flex; align-items: center; gap: 16rpx; }
.round { width: 70rpx; height: 70rpx; border-radius: 50%; display: grid; place-items: center; }
.back-ico { width: 34rpx; height: 34rpx; transform: rotate(180deg); }
.share-ico { width: 34rpx; height: 34rpx; }
.cover-tag { position: absolute; left: 62rpx; bottom: 62rpx; padding: 14rpx 28rpx; border-radius: $r-pill; background: rgba(255,255,255,.85); color: $ink; font-size: 26rpx; font-weight: 800; }

.sheet { position: relative; margin-top: -44rpx; padding: 40rpx $gutter 0; border-radius: 44rpx 44rpx 0 0; background: linear-gradient(180deg, #DCFBD6 0%, #F4FCF2 40%, #FFFFFF 100%); }
.title-row { display: flex; align-items: center; justify-content: space-between; }
.title { font-size: 62rpx; font-weight: 900; color: $ink; letter-spacing: -2rpx; }
.star { width: 56rpx; height: 56rpx; }
.tags { display: flex; gap: 16rpx; margin-top: 26rpx; }
.tag { display: inline-flex; align-items: center; gap: 8rpx; padding: 14rpx 24rpx; border-radius: $r-pill; background: rgba(255,255,255,.75); color: $ink-soft; font-size: 24rpx; font-weight: 700; }
.tag-ico { width: 28rpx; height: 28rpx; }
.block-title { display: block; margin-top: 50rpx; font-size: 40rpx; font-weight: 900; color: $ink; }
.step-row { display: flex; align-items: flex-start; gap: 24rpx; margin-top: 34rpx; }
.step-no { flex: none; font-size: 38rpx; font-weight: 900; color: $purple; font-family: Arial; font-style: italic; line-height: 1.4; }
.step-text { flex: 1; font-size: 30rpx; line-height: 1.55; color: $ink; }
.tip { display: block; margin-top: 48rpx; font-size: 26rpx; color: $muted; }
.sheet-space { height: 190rpx; }

.dock { position: fixed; left: 0; right: 0; bottom: 0; z-index: 50; display: flex; align-items: center; gap: 20rpx; padding: 20rpx $gutter calc(20rpx + env(safe-area-inset-bottom)); background: #FFFFFF; }
.recommend { flex: none; display: flex; flex-direction: column; align-items: center; gap: 4rpx; padding: 0 20rpx; font-size: 22rpx; font-weight: 700; color: $ink; }
.send-ico { width: 40rpx; height: 40rpx; }
.dock-btn { flex: 1; height: 96rpx; border-radius: $r-pill; background: $lime; display: flex; align-items: center; justify-content: center; gap: 14rpx; font-size: 32rpx; font-weight: 800; color: $ink; }
.play-ico { width: 32rpx; height: 32rpx; }
</style>
