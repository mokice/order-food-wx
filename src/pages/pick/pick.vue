<template>
  <ui-page title="菜品库" :show-back="true" :bg="'/static/bg-gradient.png'">
    <view class="page">
      <view class="head pad">
        <text class="head-title">今天 · 晚餐</text>
        <text class="selected">已选 {{ selected.length }} 道</text>
      </view>

      <view class="search glass">
        <image class="search-ico" :src="$asset('icon-search.svg')" mode="aspectFit" />
        <input class="search-input" v-model="keyword" placeholder="搜菜名、食材" placeholder-class="ph" />
      </view>

      <scroll-view scroll-x class="chips">
        <view v-for="(c, i) in cats" :key="c" class="chip" :class="{ on: catIndex === i }" @tap="catIndex = i">{{ c }}</view>
      </scroll-view>

      <view class="list pad">
        <view v-for="food in filtered" :key="food.id" class="row" @tap="toggle(food.id)">
          <image class="row-img" :src="food.img" mode="aspectFill" />
          <view class="row-meta">
            <text class="row-name">{{ food.name }}</text>
            <text class="row-brief">{{ food.brief }}</text>
            <view class="row-love">
              <image class="heart-icon" :src="$asset('j1.png')" />
              <text>{{ food.love }}</text>
            </view>
          </view>
          <view class="check-btn" :class="{ on: selected.includes(food.id) }">
            <image v-if="selected.includes(food.id)" class="check-ico" src="/static/icon-check.svg" mode="aspectFit" />
          </view>
        </view>
        <ui-empty v-if="!filtered.length" text="没有相关菜品" />
      </view>

      <view class="bottom-space"></view>
      <view class="dock">
        <view class="upload-btn" @tap="uploadDish"><image class="upload-ico" src="/static/icon-plus.svg" mode="aspectFit" /></view>
        <view class="dock-btn" @tap="confirm">放入菜单 · {{ selected.length }} 道</view>
      </view>
    </view>
  </ui-page>
</template>

<script>
import { foods, cats } from '@/common/data.js'
import UiPage from '@/components/ui-page.vue'
import UiEmpty from '@/components/ui-empty.vue'
export default {
  components: { UiPage, UiEmpty },
  data() {
    return { foods,  cats, keyword: '', catIndex: 0, selected: foods.map(f => f.id) }
  },
  computed: {
    filtered() {
      let list = this.foods
      if (this.keyword.trim()) {
        const k = this.keyword.trim()
        list = list.filter(f => f.name.includes(k) || f.brief.includes(k))
      }
      if (this.catIndex === 6) list = list.filter(f => [0, 3, 6].includes(f.id))
      else if (this.catIndex > 0) list = list.filter(f => f.cat === this.catIndex)
      return list
    }
  },
  methods: {
    toggle(id) {
      const i = this.selected.indexOf(id)
      if (i >= 0) this.selected.splice(i, 1)
      else this.selected.push(id)
    },
    uploadDish() {
      uni.showActionSheet({
        itemList: ['拍照上传菜品', '从相册选择'],
        success: (res) => {
          const source = res.tapIndex === 0 ? ['camera'] : ['album']
          uni.chooseMedia({
            count: 1,
            mediaType: ['image'],
            sourceType: source,
            success: () => uni.showToast({ title: '上传菜品（待实现）', icon: 'none' }),
            fail: () => {}
          })
        }
      })
    },
    confirm() { uni.showToast({ title: `已放入 ${this.selected.length} 道菜`, icon: 'success' }); setTimeout(() => uni.navigateBack(), 600) }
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
.selected { padding: 12rpx 24rpx; border-radius: $r-pill; background: rgba(26,21,33,.06); color: $ink-soft; font-size: 24rpx; font-weight: 700; }
.search { display: flex; align-items: center; gap: 14rpx; height: 90rpx; margin: 26rpx $gutter 0; padding: 0 28rpx; border-radius: $r-pill; }
.search-ico { width: 36rpx; height: 36rpx; }
.search-input { flex: 1; font-size: 28rpx; color: $ink; }
.ph { color: #8A8A8A; }
.chips { display: flex; white-space: nowrap; padding: 24rpx $gutter 16rpx; }
.chip { display: inline-block; flex: none; padding: 16rpx 32rpx; margin-right: 16rpx; border-radius: $r-pill; background: rgba(26,21,33,.06); color: #54565E; font-size: 26rpx; font-weight: 600; }
.chip.on { background: $ink; color: $white; }
.list { margin-top: 8rpx; }
.row { display: flex; align-items: center; gap: 24rpx; padding: 24rpx 0; border-bottom: 1rpx solid rgba(26,21,33,.07); }
.row-img { flex: none; width: 154rpx; height: 156rpx; border-radius: 26rpx; }
.row-meta { flex: 1; min-width: 0; }
.row-name { display: block; font-size: 31rpx; font-weight: 800; color: $ink; }
.row-brief { display: block; margin-top: 8rpx; font-size: 23rpx; color: $muted; }
.row-love { display: flex; align-items: center; gap: 4rpx; margin-top: 14rpx; font-size: 32rpx; font-weight: 800; color: $ink; font-family: Arial; }
.heart-icon { width: 40rpx; height: 40rpx; }
.check-btn { flex: none; width: 62rpx; height: 62rpx; border-radius: 50%; background: rgba(26,21,33,.05); display: grid; place-items: center; }
.check-btn.on { background: $lime; }
.check-ico { width: 32rpx; height: 32rpx; }
.bottom-space { height: 200rpx; }
.dock { position: fixed; left: 0; right: 0; bottom: 0; z-index: 50; display: flex; align-items: center; gap: 20rpx; padding: 24rpx $gutter calc(24rpx + env(safe-area-inset-bottom)); background: linear-gradient(180deg, rgba(252,252,248,0), #FFFFFF 24%); }
.upload-btn { flex: none; width: 96rpx; height: 96rpx; border-radius: 50%; background: $ink; display: grid; place-items: center; }
.upload-ico { width: 36rpx; height: 36rpx; filter: brightness(0) invert(1); }
.dock-btn { flex: 1; height: 96rpx; border-radius: $r-pill; background: $lime; display: grid; place-items: center; font-size: 32rpx; font-weight: 800; color: $ink; }
</style>
