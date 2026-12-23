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

      <!-- 标题栏：有 title 或需要返回按钮时渲染；title 为空时只显示左上角返回按钮 -->
      <view v-if="title || showBack" class="ui-nav" :class="{ 'ui-nav-back': showBack && title }" :style="{ height: navHeight + 'px' }">
        <view v-if="showBack" class="ui-back" @tap="onBack">
          <image class="ui-back-ico" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" />
        </view>
        <text v-if="title" class="ui-title">{{ title }}</text>
        <view class="ui-nav-right"><slot name="nav-right" /></view>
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

    <!-- 浮层插槽：置于 scroll-view 之外，避免小程序 touchmove 穿透导致底层滚动 -->
    <slot name="overlay" />
  </view>
</template>

<script>
import MyTabbar from '@/components/my-tabbar.vue'
import { backTo } from '@/common/nav.js'

export default {
  name: 'UiPage',
  components: { MyTabbar },
  props: {
    // 标题：不传则不渲染标题栏
    title: { type: String, default: '' },
    // 是否显示返回按钮
    showBack: { type: Boolean, default: false },
    // 返回目标路由：不传则默认返回上一级（navigateBack），传了则 reLaunch 到指定路由
    backUrl: { type: String, default: '' },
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
    // 顶部层高度：有 title 或 showBack 时容纳标题栏/返回按钮
    topHeight() {
      return this.statusBarHeight + ((this.title || this.showBack) ? this.navHeight : 0)
    },
    // 正文起点：只有真实标题才占正文高度；仅返回按钮时浮在内容上方，不撑下正文
    bodyTop() {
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
      return `margin-top:${this.bodyTop}px;height:calc(100vh - ${this.bodyTop}px);padding-bottom:${padBottom};box-sizing:border-box`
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
      if (this.backUrl) return backTo(this.backUrl)
      const pages = getCurrentPages()
      if (pages.length > 1) uni.navigateBack()
      else backTo('/pages/index/index')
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
  display: flex; align-items: center; justify-content: flex-start;
  padding-left: 20px;
}
.ui-nav-back { padding-left: 52px; }
.ui-back {
  position: absolute; left: 6px; top: 0; bottom: 0;
  width: 48px; display: flex; align-items: center; justify-content: center;
}
.ui-back-ico { width: 30px; height: 30px; transform: rotate(180deg); }
.ui-title { font-size: 18px; font-weight: 800; color: #191B20; letter-spacing: -0.5px; }
.ui-nav-right { margin-left: auto; margin-right: 100px; display: flex; align-items: center; }
.ui-body { position: relative; }
</style>
