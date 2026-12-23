<template>
  <ui-page title="搜索菜品" :show-back="true" :bg="'/static/bg-gradient.png'">
    <view class="page">
      <!-- 今天 · 晚餐 + 爱心胶囊 -->
      <view class="head pad">
        <text class="head-title">今天 · 晚餐</text>
        <view class="balance glass" @tap="goWallet">
          <image class="heart-icon" :src="$asset('j1.png')" />
          <text class="balance-num">{{ user.love }}</text>
          <text class="balance-arrow">›</text>
        </view>
      </view>

      <!-- 搜索框 -->
      <view class="search glass">
        <image class="search-ico" :src="$asset('icon-search.svg')" mode="aspectFit" />
        <input class="search-input" v-model="keyword" placeholder="搜菜名、食材" placeholder-class="ph" />
      </view>

      <!-- 分类 chips -->
      <scroll-view scroll-x class="chips">
        <view v-for="(c, i) in cats" :key="c" class="chip" :class="{ on: catIndex === i }" @tap="catIndex = i">{{ c }}</view>
      </scroll-view>

      <!-- 菜品列表 -->
      <view class="list pad">
        <view v-for="food in filtered" :key="food.id" class="row" @tap="goDish(food.id)">
          <image class="row-img" :src="food.img" mode="aspectFill" />
          <view class="row-meta">
            <text class="row-name">{{ food.name }}</text>
            <text class="row-brief">{{ food.brief }}</text>
            <view class="row-love">
              <image class="heart-icon" :src="$asset('j1.png')" />
              <text>{{ food.love }}</text>
            </view>
          </view>
          <view class="add-btn" @tap.stop="add(food.id)"><image class="plus" src="/static/icon-plus.svg" mode="aspectFit" /></view>
        </view>
        <ui-empty v-if="!filtered.length" text="没找到相关菜品" />
      </view>
      <view class="bottom-space"></view>
    </view>
  </ui-page>
</template>

<script>
import { foods, cats, user } from '@/common/data.js'
import UiPage from '@/components/ui-page.vue'
import UiEmpty from '@/components/ui-empty.vue'
export default {
  components: { UiPage, UiEmpty },
  data() {
    return { foods, cats, user, keyword: '', catIndex: 0 }
  },
  computed: {
    filtered() {
      let list = this.foods
      if (this.keyword.trim()) {
        const k = this.keyword.trim()
        list = list.filter(f => f.name.includes(k) || f.brief.includes(k) || f.ingredients.includes(k))
      }
      if (this.catIndex === 6) list = list.filter(f => [0, 3, 6].includes(f.id))
      else if (this.catIndex > 0) list = list.filter(f => f.cat === this.catIndex)
      return list
    }
  },
  methods: {
    goWallet() { uni.navigateTo({ url: '/pages/wallet/wallet' }) },
    goDish(id) { uni.navigateTo({ url: `/pages/dish/dish?id=${id}` }) },
    add(id) { uni.showToast({ title: '已加入餐篮', icon: 'none' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.glass { background: rgba(255,255,255,.72); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }
.head { display: flex; align-items: center; justify-content: space-between; margin-top: 12rpx; }
.head-title { font-size: 50rpx; font-weight: 900; color: $ink; letter-spacing: -2rpx; }
.balance { display: flex; align-items: center; gap: 8rpx; height: 66rpx; padding: 0 22rpx; border-radius: $r-pill; }
.heart-icon { width: 40rpx; height: 40rpx; }
.balance-num { font-size: 34rpx; font-weight: 800; color: $ink; font-family: Arial; }
.balance-arrow { font-size: 34rpx; color: $muted; }
.search { display: flex; align-items: center; gap: 14rpx; height: 90rpx; margin: 28rpx $gutter 0; padding: 0 28rpx; border-radius: $r-pill; }
.search-ico { width: 36rpx; height: 36rpx; }
.search-input { flex: 1; font-size: 28rpx; color: $ink; }
.ph { color: #8A8A8A; }
.chips { display: flex; white-space: nowrap; padding: 26rpx $gutter 16rpx; }
.chip { display: inline-block; flex: none; padding: 16rpx 32rpx; margin-right: 16rpx; border-radius: $r-pill; background: rgba(26,21,33,.06); color: #54565E; font-size: 26rpx; font-weight: 600; }
.chip.on { background: $ink; color: $white; }
.list { margin-top: 8rpx; }
.row { display: flex; align-items: center; gap: 24rpx; padding: 24rpx 0; border-bottom: 1rpx solid rgba(26,21,33,.07); }
.row-img { flex: none; width: 154rpx; height: 156rpx; border-radius: 26rpx; }
.row-meta { flex: 1; min-width: 0; }
.row-name { display: block; font-size: 31rpx; font-weight: 800; color: $ink; }
.row-brief { display: block; margin-top: 8rpx; font-size: 23rpx; color: $muted; }
.row-love { display: flex; align-items: center; gap: 4rpx; margin-top: 14rpx; font-size: 32rpx; font-weight: 800; color: $ink; font-family: Arial; }
.add-btn { flex: none; width: 62rpx; height: 62rpx; border-radius: 50%; background: $lime; display: grid; place-items: center; }
.plus { width: 28rpx; height: 28rpx; }
.bottom-space { height: 100rpx; }
</style>
