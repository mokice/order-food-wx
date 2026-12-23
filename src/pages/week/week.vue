<template>
  <ui-page title="周计划" :show-back="true" :bg="$asset('sport-bg.png')">
    <view class="page">
      <view class="head pad">
        <text class="range">6.15 — 6.21</text>
        <text class="done-tag">已练 3 天</text>
      </view>
      <text class="hint pad">点日期右侧的图标，调整当天安排。</text>

      <view class="list pad">
        <view v-for="(d, i) in days" :key="d.date" class="day-row" :class="{ active: i === 3 }" @tap="tapDay(i)">
          <view class="day-date">
            <text class="day-w">{{ d.w }}</text>
            <text class="day-n">{{ d.date }}</text>
          </view>
          <block v-if="d.name">
            <image class="thumb" :src="d.img" mode="aspectFill" />
            <view class="day-meta">
              <text class="day-name">{{ d.name }}</text>
              <text class="day-sub">{{ d.done ? '已打卡 ' : '' }}{{ d.sub }}</text>
            </view>
          </block>
          <view v-else class="rest">休息日</view>
          <view class="day-act" @tap.stop="tapAct(i)">
            <image v-if="d.done" src="/static/icon-circle-check.svg" mode="aspectFit" />
            <image v-else src="/static/icon-pencil.svg" mode="aspectFit" />
          </view>
        </view>
      </view>
      <view class="bottom-space"></view>
    </view>

    <!-- 调整当天安排弹框 -->
    <view v-if="showPicker" class="picker-mask" @tap="showPicker = false">
      <view class="picker-sheet" @tap.stop>
        <view class="picker-title">{{ pickedDayLabel }}</view>
        <view v-for="(opt, i) in options" :key="i" class="opt-row" @tap="pickOption(opt)">
          <image class="opt-ico" :src="opt.icon" mode="aspectFit" />
          <view class="opt-meta">
            <text class="opt-name">{{ opt.name }}</text>
            <text v-if="opt.sub" class="opt-sub">{{ opt.sub }}</text>
          </view>
          <text class="opt-arrow">›</text>
        </view>
      </view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
import { asset } from '@/common/config'
const T = '/static/figma/week_bitmap_'
export default {
  components: { UiPage },
  data() {
    return {
      days: [
        { w: '周一', date: 15, name: '髋部灵活性', sub: '12 分钟', done: true, img: T + '1.png' },
        { w: '周二', date: 16, name: '轻松跑 3 公里', sub: '30 分钟', done: true, img: T + '2.png' },
        { w: '周三', date: 17, name: '上肢力量', sub: '25 分钟', done: true, img: T + '3.png' },
        { w: '周四', date: 18, name: '髋部灵活性', sub: '12 分钟', done: false, img: T + '4.png' },
        { w: '周五', date: 19, name: '轻松跑 3 公里', sub: '30 分钟', done: false, img: T + '5.png' },
        { w: '周六', date: 20, name: '', sub: '', done: false, img: '' },
        { w: '周日', date: 21, name: '髋部灵活性', sub: '12 分钟', done: false, img: T + '6.png' }
      ],
      showPicker: false,
      pickIndex: -1,
      options: [
        { name: '髋部灵活性', sub: '12 分钟', icon: asset('icon-activity.svg'), img: T + '1.png' },
        { name: '轻松跑 3 公里', sub: '30 分钟', icon: asset('icon-activity.svg'), img: T + '2.png' },
        { name: '上肢力量', sub: '25 分钟', icon: asset('icon-activity.svg'), img: T + '3.png' },
        { name: '休息一天', sub: '', icon: '/static/icon-coffee.svg', img: '' }
      ]
    }
  },
  computed: {
    pickedDayLabel() {
      const d = this.days[this.pickIndex]
      return d ? `${d.w} · 6 月 ${d.date} 日` : ''
    }
  },
  methods: {
    tapDay(i) {
      if (this.days[i].name) uni.navigateTo({ url: '/pages/routine/routine' })
    },
    tapAct(i) {
      const d = this.days[i]
      if (d.done) return uni.navigateTo({ url: '/pages/routine/routine' })
      this.pickIndex = i
      this.showPicker = true
    },
    pickOption(opt) {
      const d = this.days[this.pickIndex]
      d.name = opt.name
      d.sub = opt.sub
      d.img = opt.img
      this.showPicker = false
      uni.showToast({ title: '已更新当天安排', icon: 'none' })
    }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.head { display: flex; align-items: center; justify-content: space-between; margin-top: 20rpx; }
.range { font-size: 56rpx; font-weight: 900; color: $ink; letter-spacing: -2rpx; }
.done-tag { padding: 12rpx 26rpx; border-radius: $r-pill; background: rgba(255,255,255,.6); color: $ink-soft; font-size: 24rpx; font-weight: 700; }
.hint { display: block; margin-top: 20rpx; font-size: 25rpx; color: $ink-soft; }
.list { margin-top: 28rpx; }
.day-row { display: flex; align-items: center; gap: 22rpx; padding: 26rpx 16rpx; margin: 0 -16rpx; border-radius: 28rpx; border-bottom: 1rpx solid rgba(26,21,33,.08); }
.day-row.active { background: #FFFFFF; border-bottom: none; box-shadow: 0 10rpx 30rpx rgba(60,90,80,.07); margin-bottom: 16rpx; }
.day-date { flex: none; width: 76rpx; display: flex; flex-direction: column; }
.day-w { font-size: 24rpx; color: $ink-soft; }
.day-n { font-size: 40rpx; font-weight: 900; color: $ink; font-family: Arial; }
.thumb { flex: none; width: 94rpx; height: 96rpx; border-radius: 22rpx; }
.day-meta { flex: 1; min-width: 0; }
.day-name { display: block; font-size: 31rpx; font-weight: 800; color: $ink; }
.day-sub { display: block; margin-top: 8rpx; font-size: 24rpx; color: $muted; }
.rest { flex: 1; font-size: 31rpx; font-weight: 800; color: $ink; }
.day-act { flex: none; width: 48rpx; height: 48rpx; display: grid; place-items: center; }
.day-act image { width: 44rpx; height: 44rpx; }
.bottom-space { height: 100rpx; }

/* 调整当天安排弹框 */
.picker-mask { position: fixed; inset: 0; z-index: 1000; background: rgba(28,32,30,.42); display: flex; align-items: flex-end; }
.picker-sheet { width: 100%; background: #FFFFFF; border-radius: 36rpx 36rpx 0 0; padding: 40rpx $gutter calc(30rpx + env(safe-area-inset-bottom)); box-sizing: border-box; }
.picker-title { font-size: 36rpx; font-weight: 900; color: $ink; margin-bottom: 24rpx; }
.opt-row { display: flex; align-items: center; gap: 22rpx; height: 112rpx; border-bottom: 1rpx solid rgba(26,21,33,.07); }
.opt-row:last-child { border-bottom: none; }
.opt-ico { flex: none; width: 40rpx; height: 40rpx; }
.opt-meta { flex: 1; display: flex; align-items: center; justify-content: space-between; }
.opt-name { font-size: 31rpx; font-weight: 800; color: $ink; }
.opt-sub { font-size: 25rpx; color: $muted; }
.opt-arrow { font-size: 38rpx; color: $muted; font-weight: 300; }
</style>
