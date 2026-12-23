<template>
  <ui-page title="跟练计时" :show-back="true" :bg="$asset('sport-bg.png')">
    <view class="page">
      <view class="ring">
        <image class="ring-img" src="/static/figma/timer_bitmap_1.png" mode="aspectFit" />
      </view>

      <view class="name">90/90 转髋</view>
      <view class="clock">{{ elapsed }}</view>
      <view class="sub">双侧交替 · 3 分钟</view>

      <view class="start-btn" @tap="toggleTimer">
        <image class="play-ico" :src="$asset('icon-play.svg')" mode="aspectFit" />
        <text>{{ running ? '暂停' : '开始' }}</text>
      </view>
      <view class="done-btn" @tap="finish">完成打卡<image class="check-ico" src="/static/icon-check.svg" mode="aspectFit" /></view>
      <view class="bottom-space"></view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
export default {
  components: { UiPage },
  data() {
    return { total: 180, left: 180, running: false, timer: null }
  },
  computed: {
    elapsed() {
      const s = Math.max(0, this.left)
      const m = Math.floor(s / 60)
      const sec = s % 60
      return `${String(m).padStart(2, '0')}:${String(sec).padStart(2, '0')}`
    }
  },
  onUnload() { this.stop() },
  methods: {
    toggleTimer() {
      if (this.running) this.stop()
      else {
        this.running = true
        this.timer = setInterval(() => {
          if (this.left > 0) this.left--
          else { this.stop(); uni.showToast({ title: '计时完成', icon: 'success' }) }
        }, 1000)
      }
    },
    stop() { this.running = false; if (this.timer) { clearInterval(this.timer); this.timer = null } },
    finish() { this.stop(); uni.navigateTo({ url: '/pages/done/done' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; display: flex; flex-direction: column; align-items: center; }
.ring { width: 480rpx; height: 480rpx; margin-top: 40rpx; border-radius: 50%; overflow: hidden; }
.ring-img { width: 100%; height: 100%; }
.name { margin-top: 40rpx; font-size: 52rpx; font-weight: 900; color: $ink; letter-spacing: -1rpx; }
.clock { margin-top: 20rpx; font-size: 132rpx; font-weight: 900; line-height: 1; color: $ink; font-family: Arial; letter-spacing: -4rpx; }
.sub { margin-top: 26rpx; font-size: 28rpx; color: $ink-soft; }
.start-btn { display: flex; align-items: center; justify-content: center; gap: 16rpx; width: 690rpx; height: 106rpx; margin-top: 90rpx; border-radius: $r-pill; background: $ink; color: $white; font-size: 34rpx; font-weight: 800; }
.play-ico { width: 32rpx; height: 32rpx; filter: brightness(0) invert(1); }
.done-btn { display: flex; align-items: center; gap: 10rpx; margin-top: 50rpx; padding: 26rpx 44rpx; border-radius: $r-pill; background: #FFFFFF; color: $ink; font-size: 30rpx; font-weight: 800; box-shadow: 0 8rpx 24rpx rgba(0,0,0,.06); }
.check-ico { width: 30rpx; height: 30rpx; }
.bottom-space { height: 80rpx; }
</style>
