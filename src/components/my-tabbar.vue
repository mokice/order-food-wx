<template>
  <view class="tabbar">
    <view v-for="(item, i) in tabs" :key="item.key" class="tab" @tap="tap(i)">
      <image class="ico" :src="i === current ? item.iconOn : item.icon" mode="aspectFit" />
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
  background: rgba(255,253,248,.62);
  backdrop-filter: blur(24px) saturate(160%);
  -webkit-backdrop-filter: blur(24px) saturate(160%);
  border-top: 1rpx solid rgba(255,255,255,.7);
}
.tab { display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 6rpx; flex: 1; }
.ico { width: 48rpx; height: 48rpx; }
.label { font-size: 21rpx; color: #8A8A8A; font-weight: 600; }
.label.on { color: #191B20; font-weight: 800; }
</style>
