<template>
  <view class="ui-page">
    <!-- 背景图铺满整页底层：所有背景一次性预加载，瞬时切换可见性，避免交叉淡入淡出透底白闪 -->
    <image
      v-for="b in bgLayers"
      :key="b"
      class="ui-bg"
      :class="{ 'ui-bg-on': b === bg }"
      :src="b"
      mode="aspectFill"
    />

    <!-- 顶部区域：状态栏 + 标题栏（背景透明，由底层统一透出） -->
    <view class="ui-top" :class="{ 'ui-top-extend': extendTop }" :style="topStyle">
      <!-- 状态栏占位：高度实测，不放内容 -->
      <view class="ui-status" :style="{ height: statusBarHeight + 'px' }"></view>

      <!-- 标题栏（有 title 才渲染，模拟官方导航栏） -->
      <view v-if="title" class="ui-nav" :style="{ height: navHeight + 'px' }">
        <view v-if="showBack" class="ui-back" @tap="onBack">
          <image class="ui-back-ico" src="/static/figma/icon-chevron-right.svg" mode="aspectFit" />
        </view>
        <text class="ui-title">{{ title }}</text>
      </view>
    </view>

    <!-- 红线以下：正文内容（组件内自监听滚动，状态栏变白由组件自己处理） -->
    <scroll-view scroll-y class="ui-body" :style="bodyStyle" @scroll="onScroll">
      <slot />
    </scroll-view>

    <!-- 底部导航（可选，由 showTabbar 控制） -->
    <my-tabbar
      v-if="showTabbar"
      :current="tabCurrent"
      @change="onTabChange"
    />
  </view>
</template>

<script>
import MyTabbar from '@/components/my-tabbar.vue'

export default {
  name: 'UiPage',
  components: { MyTabbar },
  props: {
    // 标题：不传则不渲染标题栏
    title: { type: String, default: '' },
    // 是否显示返回按钮
    showBack: { type: Boolean, default: false },
    // 背景图：覆盖状态栏 + 标题栏区域
    bg: { type: String, default: '' },
    // 全部候选背景：一次性预加载，切换时只改 opacity，不重新加载
    bgs: { type: Array, default: () => [] },
    // 顶部背景纯色（无 bg 时用）
    bgColor: { type: String, default: '#FCFCF8' },
    // 内容延伸到状态栏：ui-body 从屏幕顶部开始，供页头图片等突破状态栏裁切
    extendTop: { type: Boolean, default: false },
    // 是否显示底部导航栏
    showTabbar: { type: Boolean, default: false },
    // 底部导航当前选中索引
    tabCurrent: { type: Number, default: 0 }
  },
  data() {
    return {
      statusBarHeight: 20,
      navHeight: 44,
      windowHeight: 667,
      scrolled: false
    }
  },
  computed: {
    // 待渲染的背景层：优先用 bgs（全部预加载），否则退回单张 bg
    bgLayers() {
      const list = this.bgs && this.bgs.length ? [...this.bgs] : []
      // 当前 bg 不在预加载列表里时也加入，保证动态切换的背景能渲染
      if (this.bg && !list.includes(this.bg)) list.push(this.bg)
      return list
    },
    // 红线位置 = 状态栏高度 + 标题栏高度（无 title 则只有状态栏）
    topHeight() {
      return this.statusBarHeight + (this.title ? this.navHeight : 0)
    },
    topStyle() {
      // 滚动后顶部栏与底部导航一致：磨砂玻璃；未滚动时透出背景图/纯色
      const bg = this.scrolled ? 'rgba(255,253,248,.62)' : (this.bg ? 'transparent' : this.bgColor)
      const glass = this.scrolled
        ? 'backdrop-filter:blur(24px) saturate(160%);-webkit-backdrop-filter:blur(24px) saturate(160%);border-bottom:1rpx solid rgba(255,255,255,.7);box-shadow:0 2rpx 12rpx rgba(0,0,0,.06)'
        : ''
      return `height:${this.topHeight}px;background:${bg};${glass}`
    },
    bodyStyle() {
      const padBottom = this.showTabbar ? '124rpx' : '0'
      // extendTop：正文从屏幕顶部开始，页头内容可覆盖状态栏区域
      if (this.extendTop) {
        return `margin-top:0;height:100vh;padding-bottom:${padBottom};box-sizing:border-box`
      }
      return `margin-top:${this.topHeight}px;height:calc(100vh - ${this.topHeight}px);padding-bottom:${padBottom};box-sizing:border-box`
    }
  },
  created() {
    try {
      const info = uni.getSystemInfoSync()
      this.statusBarHeight = info.statusBarHeight || 20
      this.windowHeight = info.windowHeight || 667
    } catch (e) {}
  },
  methods: {
    onScroll(e) {
      const top = (e.detail && e.detail.scrollTop) || 0
      this.scrolled = top > 60
    },
    onTabChange(i) {
      this.$emit('tab-change', i)
    },
    onBack() {
      const pages = getCurrentPages()
      if (pages.length > 1) uni.navigateBack()
      else uni.reLaunch({ url: '/pages/index/index' })
    }
  }
}
</script>

<style scoped>
.ui-page { min-height: 100vh; background: transparent; }
.ui-top { position: fixed; top: 0; left: 0; right: 0; z-index: 100; overflow: hidden; }
/* 内容延伸到状态栏时：顶部层不拦截点击、不绘制磨砂，让页头图片与按钮可见可点 */
.ui-top-extend { pointer-events: none; background: transparent !important; border-bottom: none !important; box-shadow: none !important; }
/* 背景瞬时切换：所有层常驻预加载，只切 opacity，无过渡避免半透明中间态透出底色 */
.ui-bg { position: fixed; left: 0; top: 0; width: 100%; height: 100vh; z-index: 0; pointer-events: none; opacity: 0; }
.ui-bg-on { opacity: 1; }
.ui-status { position: relative; z-index: 1; }
.ui-nav {
  position: relative; z-index: 1;
  display: flex; align-items: center; justify-content: center;
}
.ui-back {
  position: absolute; left: 6px; top: 0; bottom: 0;
  width: 48px; display: flex; align-items: center; justify-content: center;
}
.ui-back-ico { width: 30px; height: 30px; transform: rotate(180deg); }
.ui-title { font-size: 18px; font-weight: 600; color: #191B20; }
.ui-body { position: relative; }
</style>
