<template>
  <ui-page title="口味偏好" :show-back="true" bg="/static/bg-gradient.png">
    <template #nav-right>
      <text class="example-btn" @tap="toggleAll">{{ selected.length === tasteList.length ? '清空' : '全选' }}</text>
    </template>
    <view class="page">
      <view class="head pad">
        <text class="head-title">这道菜怎么做？</text>
        <image class="doodle" :src="$asset('doodle-title.svg')" mode="aspectFit" />
        <text class="head-sub">勾选你能做的口味，供点餐人选择。</text>
      </view>

      <view class="groups pad">
        <view v-for="(g, gi) in tasteGroups" :key="gi" class="group">
          <text class="group-title">{{ g[0] }}</text>
          <view class="choices">
            <view
              v-for="t in g[1]"
              :key="t"
              class="choice"
              :class="{ on: selected.includes(t) }"
              @tap="toggle(t)"
            >
              <text>{{ t }}</text>
              <view v-if="selected.includes(t)" class="check-badge"><image class="check" src="/static/icon-check.svg" mode="aspectFit" /></view>
            </view>
          </view>
        </view>
      </view>

      <view class="apply-bar">
        <view class="apply-btn" @tap="apply">确定 · 已选 {{ selected.length }} 项</view>
      </view>
      <view class="bottom-space"></view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
import { tasteGroups, tasteList, loadDraft, saveDraft } from '@/common/recipe.js'

export default {
  components: { UiPage },
  data() {
    return { tasteGroups, tasteList, selected: ['正常'] }
  },
  onShow() {
    const d = loadDraft()
    this.selected = [...d.options]
  },
  methods: {
    toggle(t) {
      const i = this.selected.indexOf(t)
      if (i >= 0) this.selected.splice(i, 1)
      else this.selected.push(t)
    },
    toggleAll() {
      this.selected = this.selected.length === tasteList.length ? [] : [...tasteList]
    },
    apply() {
      if (!this.selected.length) return uni.showToast({ title: '请至少选择一种口味', icon: 'none' })
      const d = loadDraft()
      d.options = tasteList.filter(t => this.selected.includes(t))
      saveDraft(d)
      uni.navigateBack()
    }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.pad { padding-left: $gutter; padding-right: $gutter; }

.example-btn { padding: 8rpx 20rpx; border-radius: $r-pill; background: rgba(255,255,255,.56); border: 1rpx solid rgba(255,255,255,.9); font-size: 22rpx; font-weight: 700; color: $ink-soft; }

.head { margin-top: 34rpx; }
.head-title { font-size: 50rpx; font-weight: 900; color: $ink; letter-spacing: -1.5rpx; transform: skewX(-4deg); }
.doodle { width: 46rpx; height: 46rpx; vertical-align: middle; margin-left: 8rpx; }
.head-sub { display: block; margin-top: 12rpx; font-size: 25rpx; color: $ink-soft; }

.groups { margin-top: 26rpx; }
.group { margin-bottom: 38rpx; }
.group-title { display: block; font-size: 30rpx; font-weight: 800; color: $ink; margin-bottom: 18rpx; }
.choices { display: flex; flex-wrap: wrap; gap: 18rpx 16rpx; }
.choice { position: relative; display: inline-flex; align-items: center; padding: 16rpx 28rpx; border-radius: $r-pill; background: rgba(26,21,33,.06); color: #54565E; font-size: 26rpx; font-weight: 700; }
.choice.on { background: $ink; color: $white; }
.check-badge { position: absolute; top: -10rpx; right: -8rpx; width: 34rpx; height: 34rpx; border-radius: 50%; background: $lime; display: grid; place-items: center; box-shadow: 0 2rpx 6rpx rgba(0,0,0,.12); }
.check { width: 22rpx; height: 22rpx; }

.apply-bar { position: fixed; left: 0; right: 0; bottom: calc(24rpx + env(safe-area-inset-bottom)); z-index: 1000; padding: 0 $gutter; }
.apply-btn { height: 100rpx; border-radius: $r-pill; background: $lime; color: $ink; display: grid; place-items: center; font-size: 32rpx; font-weight: 800; box-shadow: 0 12rpx 30rpx rgba(140,180,50,.28); }
.bottom-space { height: calc(180rpx + env(safe-area-inset-bottom)); }
</style>
