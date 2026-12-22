<template>
  <view class="tabbar">
    <view v-for="(item, i) in tabs" :key="item.key" class="tab" @tap="tap(i)">
      <view class="ico-wrap">
        <view v-if="i === current" class="ico-bg"></view>
        <image class="ico" :class="{ on: i === current }" :src="item.icon" mode="aspectFit" />
      </view>
      <text class="label" :class="{ on: i === current }">{{ item.text }}</text>
    </view>
  </view>
</template>

<script>
import { TABS } from '@/common/tab-mixin.js'

export default {
  props: { current: { type: Number, default: 0 } },
  data() {
    return { tabs: TABS }
  },
  methods: {
    tap(i) {
      if (i === this.current) return
      this.$emit('change', i)
    }
  }
}
</script>

<style scoped>
.tabbar {
  position: fixed; left: 0; right: 0; bottom: 0; z-index: 999;
  height: 124rpx;
  padding-bottom: env(safe-area-inset-bottom);
  display: flex; align-items: center; justify-content: space-around;
  background: rgba(255,253,248,.66);
  backdrop-filter: blur(24px) saturate(160%);
  -webkit-backdrop-filter: blur(24px) saturate(160%);
  border-radius: 44rpx 44rpx 0 0;
  box-shadow: 0 -8rpx 28rpx rgba(60,90,80,.06);
}
.tab { display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 6rpx; flex: 1; }
.ico-wrap { position: relative; width: 68rpx; height: 56rpx; display: grid; place-items: center; }
/* 选中态：荧光绿倾斜椭圆底色，图标不缩放 */
.ico-bg { position: absolute; width: 70rpx; height: 52rpx; border-radius: 40rpx; background: #CDFF52; transform: rotate(-10deg); }
/* 未选中图标降透明度，与灰色文字一致变黯淡；选中态恢复原色 */
.ico { position: relative; width: 48rpx; height: 48rpx; opacity: .75; }
.ico.on { opacity: 1; }
.label { font-size: 21rpx; color: #8A8A8A; font-weight: 600; }
.label.on { color: #191B20; font-weight: 800; }
</style>
