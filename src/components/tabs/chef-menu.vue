<template>
  <view class="page">
    <!-- 正文第一项：switch 无上边距，与微信胶囊同一行 -->
    <view class="switch glass">
      <view class="seg" :class="{ on: role === 'diner' }" @tap="switchRole('diner')">我要点餐</view>
      <view class="seg" :class="{ on: role === 'chef' }" @tap="switchRole('chef')">设计菜单</view>
    </view>

    <view class="scroll">
      <!-- 标题行 -->
      <view class="head pad">
        <view class="title-wrap">
          <text class="title">这周吃什么</text>
          <image class="doodle" :src="$asset('doodle-title.svg')" mode="aspectFit" />
        </view>
        <view class="upload-entry" @tap="uploadDish">
          <image class="upload-ico" src="/static/icon-cloud-upload.svg" mode="aspectFit" />
          <text>上传菜品</text>
        </view>
      </view>
      <view class="range pad">6 月 15 日 — 6 月 21 日</view>

      <!-- 星期条 -->
      <view class="week glass">
        <view
          v-for="(d, i) in dayOptions"
          :key="d.date"
          class="day-cell"
          :class="{ on: pickedDay === i }"
          @tap="pickedDay = i"
        >
          <text class="day-w">{{ d.w }}</text>
          <text class="day-n">{{ d.date }}</text>
        </view>
      </view>

      <!-- 餐次 -->
      <view class="meal-row pad">
        <view
          v-for="(m, i) in meals"
          :key="m"
          class="meal-chip"
          :class="{ on: pickedMeal === i }"
          @tap="pickedMeal = i"
        >{{ m }}</view>
      </view>

      <!-- 今天 · 晚餐 + 添加菜品 -->
      <view class="section pad">
        <text class="section-title">今天 · {{ meals[pickedMeal] }}</text>
        <view class="add-btn" @tap="addDish">
          <text class="plus">+</text>
          <text>添加菜品</text>
        </view>
      </view>

      <!-- 菜品列表 -->
      <view class="dish-list pad">
        <view v-for="food in list" :key="food.id" class="dish-row">
          <image class="dish-img" :src="food.img" mode="aspectFill" />
          <view class="dish-meta">
            <text class="dish-name">{{ food.name }}</text>
            <text class="dish-brief">{{ food.brief }}</text>
            <view class="dish-love">
              <image class="heart-icon" :src="$asset('j1.png')" />
              <text>{{ food.love }}</text>
            </view>
          </view>
          <view class="minus-btn" @tap="removeDish(food.id)"><text class="minus"></text></view>
        </view>
        <ui-empty v-if="list.length === 0" text="这餐还没有安排菜品" />
      </view>

      <!-- 发布按钮 -->
      <view class="publish-bar">
        <view class="publish" @tap="publish">
          <text class="check">✓</text>
          <text>发布一周菜单</text>
        </view>
      </view>
      <view class="bottom-space"></view>
    </view>
  </view>
</template>

<script>
import { foods, meals } from '@/common/data.js'
import UiEmpty from '@/components/ui-empty.vue'

export default {
  name: 'chef-menu',
  components: { UiEmpty },
  data() {
    return {
      role: 'chef',
      meals,
      pickedDay: 3,
      pickedMeal: 2,
      dayOptions: [
        { w: '一', date: 15 }, { w: '二', date: 16 }, { w: '三', date: 17 },
        { w: '四', date: 18 }, { w: '五', date: 19 }, { w: '六', date: 20 }, { w: '日', date: 21 }
      ],
      menuIds: [0, 1, 3, 5]
    }
  },
  computed: {
    list() {
      return this.menuIds.map(id => foods.find(f => f.id === id)).filter(Boolean)
    }
  },
  methods: {
    switchRole(r) {
      this.role = r
      if (r === 'diner') this.$emit('switch-role', 'diner')
    },
    addDish() {
      uni.navigateTo({ url: '/pages/pick/pick' })
    },
    uploadDish() {
      uni.navigateTo({ url: '/pages/upload-dish/upload-dish' })
    },
    removeDish(id) {
      this.menuIds = this.menuIds.filter(x => x !== id)
    },
    publish() {
      uni.setStorageSync('menu_empty', false)
      this.$emit('switch-role', 'diner')
      uni.showToast({ title: '一周菜单已发布', icon: 'success' })
    }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; background: transparent; position: relative; }
.scroll { display: block; width: 100%; box-sizing: border-box; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.glass { background: rgba(255,255,255,.68); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }

.switch { display: inline-flex; margin-left: $gutter; padding: 6rpx; border-radius: $r-pill; }
.seg { padding: 14rpx 34rpx; font-size: 26rpx; font-weight: 700; color: $ink-soft; border-radius: $r-pill; white-space: nowrap; }
.seg.on { background: $ink; color: $white; }

.head { display: flex; align-items: center; justify-content: space-between; margin-top: 24rpx; }
.title-wrap { display: flex; align-items: center; }
.title { font-size: $fs-display; font-weight: 900; letter-spacing: -2rpx; color: $ink; transform: skewX(-6deg); }
.doodle { width: 56rpx; height: 52rpx; margin-left: 9rpx; }
.upload-entry { display: flex; align-items: center; gap: 8rpx; padding: 12rpx 22rpx; border-radius: $r-pill; background: rgba(255,255,255,.72); border: 1rpx solid rgba(255,255,255,.93); color: $ink; font-size: 24rpx; font-weight: 700; box-shadow: 0 6rpx 22rpx rgba(12,122,64,.12); transform: rotate(2deg); }
.upload-ico { width: 30rpx; height: 30rpx; }
.range { margin-top: 8rpx; font-size: 23rpx; color: $ink-soft; }

.week { display: flex; align-items: center; justify-content: space-around; margin: 24rpx $gutter 0; height: 142rpx; border-radius: 40rpx; padding: 0 10rpx; }
.day-cell { width: 84rpx; height: 112rpx; border-radius: 60rpx; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 4rpx; }
.day-cell.on { background: $ink; }
.day-w { font-size: 23rpx; color: $ink-soft; }
.day-n { font-size: 31rpx; font-weight: 800; color: $ink; font-family: Arial; }
.day-cell.on .day-w, .day-cell.on .day-n { color: $white; }

.meal-row { display: flex; gap: 20rpx; margin-top: 28rpx; }
.meal-chip { flex: 1; height: 76rpx; border-radius: $r-pill; display: grid; place-items: center; background: rgba(26,21,33,.05); color: $ink-soft; font-size: 26rpx; font-weight: 700; }
.meal-chip.on { background: $ink; color: $white; }

.section { display: flex; align-items: center; justify-content: space-between; margin-top: 40rpx; margin-bottom: 26rpx; }
.section-title { font-size: 39rpx; font-weight: 800; color: $ink; }
.add-btn { display: flex; align-items: center; gap: 8rpx; height: 66rpx; padding: 0 28rpx; border-radius: $r-pill; background: $ink; color: $white; font-size: 25rpx; font-weight: 700; }
.plus { position: relative; display: block; font-size: 0; width: 22rpx; height: 22rpx; }
.plus::before, .plus::after { content: ''; position: absolute; background: currentColor; border-radius: 2rpx; }
.plus::before { top: 50%; left: 0; width: 100%; height: 3rpx; transform: translateY(-50%); }
.plus::after { left: 50%; top: 0; width: 3rpx; height: 100%; transform: translateX(-50%); }

.dish-row { display: flex; align-items: center; gap: 24rpx; padding: 22rpx 0; border-bottom: 1rpx solid rgba(26,21,33,.06); }
.dish-img { flex: none; width: 138rpx; height: 140rpx; border-radius: 24rpx 34rpx 24rpx 24rpx; }
.dish-meta { flex: 1; min-width: 0; }
.dish-name { display: block; font-size: 31rpx; font-weight: 800; color: $ink; letter-spacing: -1rpx; }
.dish-brief { display: block; margin-top: 8rpx; font-size: 23rpx; color: $muted; }
.dish-love { display: flex; align-items: center; gap: 4rpx; margin-top: 12rpx; font-size: 31rpx; font-weight: 800; color: $ink; font-family: Arial; }
.heart-icon { width: 40rpx; height: 42rpx; }
.minus-btn { flex: none; width: 62rpx; height: 62rpx; border-radius: 50%; background: rgba(26,21,33,.05); display: grid; place-items: center; }
.minus { position: relative; display: block; width: 24rpx; height: 3rpx; background: $ink-soft; border-radius: 2rpx; }

.publish-bar { position: fixed; left: 0; right: 0; bottom: calc(148rpx + env(safe-area-inset-bottom)); z-index: 1000; padding: 0 $gutter; }
.publish { height: 102rpx; border-radius: $r-pill; background: $lime; color: $ink; display: flex; align-items: center; justify-content: center; gap: 12rpx; font-size: 32rpx; font-weight: 800; box-shadow: 0 12rpx 30rpx rgba(140,180,50,.28); }
.check { font-size: 34rpx; font-weight: 900; }
.bottom-space { height: calc(260rpx + env(safe-area-inset-bottom)); }
</style>
