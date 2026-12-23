<template>
  <ui-page title="我的爱心" :show-back="true" :bg="'/static/bg-gradient.png'">
    <view class="page">
      <!-- 爱心值大卡 -->
      <view class="hero-card">
        <view class="hero-text">
          <text class="hero-label">可用爱心值</text>
          <text class="hero-num">{{ user.love }}</text>
          <view class="earn-btn" @tap="goSport">
            <text>去运动赚爱心</text>
            <image class="earn-ico" src="/static/icon-arrow-up-right.svg" mode="aspectFit" />
          </view>
        </view>
        <image class="big-heart" :src="$asset('j1.png')" mode="aspectFit" />
      </view>

      <!-- 收支明细 -->
      <text class="section-title">收支明细</text>
      <view class="records pad">
        <view v-for="r in records" :key="r.id" class="rec-row">
          <image class="rec-ico" :src="$asset(r.icon)" mode="aspectFit" />
          <view class="rec-meta">
            <text class="rec-name">{{ r.name }}</text>
            <text class="rec-date">{{ r.date }}</text>
          </view>
          <text class="rec-num" :class="{ plus: r.delta > 0 }">{{ r.delta > 0 ? '+' : '' }}{{ r.delta }}</text>
        </view>
      </view>
      <view class="bottom-space"></view>
    </view>
  </ui-page>
</template>

<script>
import { user } from '@/common/data.js'
import UiPage from '@/components/ui-page.vue'
import { goHomeTab } from '@/common/nav.js'
export default {
  components: { UiPage },
  data() {
    return {
      user,
      records: [
        { id: 1, name: '上肢力量打卡', date: '06.17', delta: 15, icon: 'icon-activity.svg' },
        { id: 2, name: '脆底鲜肉煎饺', date: '06.17', delta: -20, icon: 'icon-soup.svg' },
        { id: 3, name: '轻松跑打卡', date: '06.16', delta: 18, icon: 'icon-activity.svg' },
        { id: 4, name: '髋部灵活性打卡', date: '06.15', delta: 8, icon: 'icon-activity.svg' }
      ]
    }
  },
  methods: {
    goSport() { goHomeTab(1) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.hero-card { position: relative; display: flex; align-items: center; margin: 24rpx $gutter 0; height: 390rpx; padding: 38rpx; border-radius: 44rpx; box-sizing: border-box; overflow: hidden; background: linear-gradient(115deg, #F7C8E8 0%, #E5C8F7 48%, #BFE9F5 100%); }
.hero-text { position: relative; z-index: 2; display: flex; flex-direction: column; }
.hero-label { font-size: 26rpx; font-weight: 700; color: #4E5752; }
.hero-num { margin-top: 10rpx; font-size: 116rpx; font-weight: 900; line-height: 1; color: $ink; font-family: Arial; letter-spacing: -4rpx; }
.earn-btn { display: inline-flex; align-items: center; gap: 10rpx; align-self: flex-start; margin-top: 28rpx; height: 68rpx; padding: 0 28rpx; border-radius: $r-pill; background: $ink; color: $white; font-size: 25rpx; font-weight: 700; }
.earn-ico { width: 26rpx; height: 26rpx; }
.big-heart { position: absolute; right: 24rpx; bottom: 20rpx; width: 340rpx; height: 340rpx; z-index: 1; }
.section-title { display: block; margin: 48rpx $gutter 20rpx; font-size: 40rpx; font-weight: 900; color: $ink; }
.records { background: transparent; }
.rec-row { display: flex; align-items: center; gap: 24rpx; padding: 28rpx 0; border-bottom: 1rpx solid rgba(26,21,33,.08); }
.rec-ico { flex: none; width: 44rpx; height: 44rpx; }
.rec-meta { flex: 1; }
.rec-name { display: block; font-size: 30rpx; font-weight: 800; color: $ink; }
.rec-date { display: block; margin-top: 8rpx; font-size: 23rpx; color: $muted; }
.rec-num { font-size: 36rpx; font-weight: 900; color: $ink; font-family: Arial; }
.rec-num.plus { color: #0E9F6E; }
.bottom-space { height: 100rpx; }
</style>
