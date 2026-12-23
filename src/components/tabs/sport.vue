<template>
  <view class="page">
    <view class="scroll">
      <!-- 顶部标题 + 爱心胶囊（微信胶囊为原生，不绘制） -->
      <view class="head pad">
        <text class="title">我的运动</text>
        <view class="balance glass" @tap="goWallet">
          <image class="heart-icon" :src="$asset('j1.png')" />
          <text class="balance-num">{{ user.love }}</text>
          <text class="balance-arrow">›</text>
        </view>
      </view>

      <!-- 运动概览 -->
      <view class="summary pad">
        <view class="streak">
          <image class="star-ico" :src="$asset('streak-star.svg')" mode="aspectFit" />
          <text>连续打卡 3 天</text>
        </view>
        <view class="metric">
          <text class="metric-num">67</text>
          <text class="metric-unit">分钟</text>
        </view>
        <view class="burn">本周运动　/　消耗 <text class="burn-num">368</text> 千卡</view>
        <!-- 鞋子模块：整体定位，移动时只调 shoe-wrap -->
        <view class="shoe-wrap">
          <image class="shoe" :src="$asset('j2.png')" mode="aspectFit" />
          <image class="shoe-sparkle" :src="$asset('shoe-sparkle.svg')" mode="aspectFit" />
        </view>
      </view>

      <!-- 本周计划白卡 -->
      <view class="plan-card">
        <view class="plan-head">
          <text class="plan-title">本周已练 3 天</text>
          <text class="plan-link" @tap="goWeek">周计划 ›</text>
        </view>
        <view class="week-row">
          <view
            v-for="(d, i) in dayOptions"
            :key="d.date"
            class="day-cell"
            :class="{ on: pickedDay === i }"
            @tap="pickedDay = i"
          >
            <text class="day-w">{{ d.w }}</text>
            <text class="day-n">{{ d.date }}</text>
            <text class="day-dot" :class="{ done: d.done }"></text>
          </view>
        </view>
      </view>

      <!-- 今天练什么 -->
      <view class="section pad">
        <text class="section-title">今天练什么</text>
        <text class="section-link" @tap="goRecommend">推荐圈 ›</text>
      </view>

      <view class="today-card" @tap="goRoutine">
        <image class="today-img" :src="today.img" mode="aspectFill" />
        <view class="today-shade"></view>
        <view class="today-text">
          <text class="today-tag">TODAY</text>
          <text class="today-name">{{ today.name }}</text>
          <text class="today-meta">{{ today.meta }}</text>
        </view>
        <view class="today-go"><text class="arrow">↗</text></view>
      </view>

      <!-- 我的训练项目 -->
      <view class="section pad">
        <text class="section-title">我的训练项目</text>
        <text class="section-link" @tap="goArrange">安排训练 ›</text>
      </view>
      <view class="routine-list pad">
        <view v-for="item in routines" :key="item.name" class="routine-row" @tap="goRoutineItem(item)">
          <image class="routine-img" :src="item.img" mode="aspectFill" />
          <view class="routine-meta">
            <text class="routine-name">{{ item.name }}</text>
            <text class="routine-sub">{{ item.sub }}</text>
          </view>
          <text class="routine-arrow">›</text>
        </view>
      </view>
      <ui-empty v-if="!routines.length" text="还没有训练项目" />
      <view class="bottom-space"></view>
    </view>
  </view>
</template>

<script>
import { asset } from '@/common/config'
import { user } from '@/common/data.js'
import { TABS } from '@/common/tab-mixin.js'
import UiEmpty from '@/components/ui-empty.vue'

export default {
  name: 'sport',
  components: { UiEmpty },
  data() {
    return {
      user,
      pickedDay: 3,
      dayOptions: [
        { w: '一', date: 15, done: true }, { w: '二', date: 16, done: true },
        { w: '三', date: 17, done: true }, { w: '四', date: 18, done: false },
        { w: '五', date: 19, done: false }, { w: '六', date: 20, done: false },
        { w: '日', date: 21, done: false }
      ],
      today: { name: '髋部灵活性', meta: '3 个动作　·　12 分钟', img: asset('s0.jpg') },
      routines: [
        { name: '髋部灵活性', sub: '12 分钟 · 放松一下久坐的腰部', img: asset('s0.jpg') },
        { name: '90/90 转髋', sub: '3 分钟 · 慢慢来，左右都照顾到', img: asset('s1.jpg') },
        { name: '跑前动态热身', sub: '8 分钟 · 出门前把身体叫醒', img: asset('s2.jpg') },
        { name: '核心唤醒', sub: '10 分钟 · 稳稳地收住核心', img: asset('s3.jpg') }
      ]
    }
  },
  methods: {
    goWallet() { uni.navigateTo({ url: '/pages/wallet/wallet' }) },
    goWeek() { uni.navigateTo({ url: '/pages/week/week' }) },
    goRecommend() { this.$emit('go-recommend', TABS[3].key) },
    goRoutine() { uni.navigateTo({ url: '/pages/routine/routine' }) },
    goRoutineItem(item) { uni.navigateTo({ url: '/pages/exercise/exercise?name=' + encodeURIComponent(item.name) }) },
    goArrange() { uni.navigateTo({ url: '/pages/week/week' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; background: transparent; position: relative; }
.scroll { display: block; width: 100%; box-sizing: border-box; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.glass { background: rgba(255,255,255,.68); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }

.head { display: flex; align-items: center; justify-content: space-between; padding-top: 2rpx; }
.title { font-size: 40rpx; font-weight: 900; color: $ink; letter-spacing: -1rpx; line-height: 40rpx;}
.balance { display: flex; align-items: center; gap: 8rpx; height: 64rpx; padding: 0 20rpx; border-radius: $r-pill;margin-right: 159rpx; }
.heart-icon { width: 40rpx; height: 40rpx; }
.balance-num { font-size: 34rpx; font-weight: 800; color: $ink; font-family: Arial; }
.balance-arrow { font-size: 34rpx; color: $muted; }

.summary { position: relative; min-height: 280rpx; padding-top: 34rpx; }
.streak { display: flex; align-items: center; gap: 10rpx; font-size: 27rpx; font-weight: 700; color: $ink; }
.star-ico { width: 42rpx; height: 42rpx; }
.metric { display: flex; align-items: baseline; gap: 16rpx; margin-top: 8rpx; }
.metric-num { font-size: 128rpx; font-weight: 900; line-height: 1; color: $ink; font-family: Arial; letter-spacing: -6rpx; font-style: italic; }
.metric-unit { font-size: 30rpx; font-weight: 800; color: $ink; }
.burn { margin-top: 22rpx; font-size: 25rpx; color: $ink-soft; }
.burn-num { font-weight: 800; color: $ink; font-family: Arial; }
/* 鞋子模块：整体定位在概览右上，移动时只调 .shoe-wrap 的 top/right */
.shoe-wrap { position: absolute; top: -2rpx; right: 43rpx; width: 320rpx; height: 320rpx; }
.shoe { width: 320rpx; height: 320rpx; transform: skewX(5deg); }
.shoe-sparkle { position: absolute; top: 11rpx; right: 72rpx; width: 66rpx; height: 66rpx; z-index: 2; }

.plan-card { margin: 8rpx $gutter 0; padding: 28rpx 24rpx 24rpx; border-radius: 42rpx; background: rgba(255,255,255,.82); border: 1rpx solid rgba(255,255,255,.95); box-shadow: 0 10rpx 30rpx rgba(60,90,80,.06); }
.plan-head { display: flex; align-items: center; justify-content: space-between; padding: 0 8rpx; }
.plan-title { font-size: 29rpx; font-weight: 800; color: $ink; }
.plan-link { font-size: 24rpx; color: $ink-soft; }
.week-row { display: flex; justify-content: space-between; margin-top: 24rpx; }
.day-cell { position: relative; width: 84rpx; height: 108rpx; border-radius: 60rpx; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 6rpx; }
.day-cell.on { background: $ink; }
.day-w { font-size: 23rpx; color: $ink-soft; }
.day-n { font-size: 32rpx; font-weight: 800; color: $ink; font-family: Arial; }
.day-cell.on .day-w, .day-cell.on .day-n { color: $white; }
.day-dot { width: 10rpx; height: 10rpx; border-radius: 50%; background: transparent; margin-top: 2rpx; }
.day-dot.done { background: $lime; }
.day-cell.on .day-dot { background: rgba(255,255,255,.5); }

.section { display: flex; align-items: center; justify-content: space-between; margin-top: 36rpx; margin-bottom: 20rpx; }
.section-title { font-size: 39rpx; font-weight: 900; color: $ink; letter-spacing: -1rpx; }
.section-link { font-size: 24rpx; color: $ink-soft; }

.today-card { position: relative; height: 360rpx; margin: 0 $gutter; border-radius: 38rpx 38rpx 130rpx 38rpx; overflow: hidden; }
.today-img { width: 100%; height: 100%; }
.today-shade { position: absolute; inset: 0; background: linear-gradient(6deg, rgba(20,18,16,.74), transparent 58%); }
.today-text { position: absolute; left: 36rpx; bottom: 34rpx; color: $white; }
.today-tag { display: block; font-size: 24rpx; font-weight: 900; color: $lime; font-family: Arial; letter-spacing: 1rpx; text-transform: uppercase; }
.today-name { display: block; margin-top: 8rpx; font-size: 46rpx; font-weight: 900; letter-spacing: -1rpx; }
.today-meta { display: block; margin-top: 8rpx; font-size: 24rpx; opacity: .9; }
.today-go { position: absolute; right: 63rpx; bottom: 42rpx; width: 84rpx; height: 84rpx; border-radius: 50%; background: $lime; display: flex; align-items: center; justify-content: center; }
.arrow { font-size: 44rpx; font-weight: 700; color: $ink; line-height: 1; }

.routine-list { display: flex; flex-direction: column; }
.routine-row { display: flex; align-items: center; gap: 22rpx; padding: 18rpx 0; border-bottom: 1rpx solid rgba(26,21,33,.06); }
.routine-row:last-child { border-bottom: none; }
.routine-img { flex: none; width: 120rpx; height: 112rpx; border-radius: 24rpx 34rpx 24rpx 24rpx; }
.routine-meta { flex: 1; min-width: 0; }
.routine-name { display: block; font-size: 31rpx; font-weight: 800; color: $ink; }
.routine-sub { display: block; margin-top: 8rpx; font-size: 24rpx; color: $muted; }
.routine-arrow { flex: none; font-size: 40rpx; color: $muted; font-weight: 300; line-height: 1; }
.bottom-space { height: 180rpx; }
</style>
