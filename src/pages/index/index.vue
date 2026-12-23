<template>
  <ui-page
    :bg="bg"
    :bgs="allBgs"
    :extend-top="extendTop"
    :show-tabbar="true"
    :tab-current="current"
    @tab-change="onTabChange"
  >
    <!-- 所有 tab 页作为组件，只渲染一次，通过 v-show 切换 -->
    <home v-show="current === 0" @role-change="onHomeRole" />
    <sport v-show="current === 1" />
    <music v-show="current === 2" />
    <moments v-show="current === 3" @bg-change="onMomentsBg" @seg-change="onMomentsSeg" />
    <me v-show="current === 4" />
  </ui-page>
</template>

<script>
import { asset } from '@/common/config'
import { takePendingTab } from '@/common/nav.js'
import UiPage from '@/components/ui-page.vue'
import Home from '@/components/tabs/home.vue'
import Sport from '@/components/tabs/sport.vue'
import Music from '@/components/tabs/music.vue'
import Moments from '@/components/tabs/moments.vue'
import Me from '@/components/tabs/me.vue'

const BG = [
  asset('home-bg.png'),
  asset('sport-bg.png'),
  asset('music-bg.png'),
  asset('social-bg.png'),
  asset('me-bg.png')
]

export default {
  components: { UiPage, Home, Sport, Music, Moments, Me },
  data() {
    return {
      current: 0,
      homeRole: 'diner',
      extendTop: false,
      momentsSeg: 0,
      momentsBg: BG[3],
      // 所有背景一次预加载，切换只淡入淡出，避免闪白
      allBgs: [...new Set([...BG, asset('chef-bg.png'), asset('bg-white.png')])]
    }
  },
  onLoad(options) {
    const t = Number(options && options.tab)
    if (Number.isInteger(t) && t >= 0 && t < 5) {
      this.current = t
      this.extendTop = (t === 3)
    }
    if (options && options.empty === '1') uni.setStorageSync('menu_empty', true)
  },
  onShow() {
    // 消费返回时携带的目标 tab（navigateBack 不会触发 onLoad，用 onShow 同步）
    const t = takePendingTab()
    if (Number.isInteger(t) && t >= 0 && t < 5) this.onTabChange(t)
  },
  computed: {
    bg() {
      if (this.current === 0) return this.homeRole === 'chef' ? asset('chef-bg.png') : BG[0]
      if (this.current === 3) return this.momentsBg
      return BG[this.current]
    }
  },
  methods: {
    onTabChange(i) {
      this.current = i
      // 圈子页整体延伸：切朋友圈/推荐圈时 ui-body 几何不变，避免状态栏跳变闪动
      this.extendTop = (i === 3)
    },
    onHomeRole(r) { this.homeRole = r },
    onMomentsBg(b) { this.momentsBg = b },
    onMomentsSeg(v) { this.momentsSeg = v }
  }
}
</script>
