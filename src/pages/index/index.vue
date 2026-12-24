<template>
  <ui-page
    :bg="bg"
    :bgs="allBgs"
    :extend-top="extendTop"
    :show-tabbar="true"
    :tab-current="current"
    @tab-change="onTabChange"
  >
    <!-- 按 tab 懒挂载：首次激活才创建组件（触发其 created 拉取该 tab 数据），之后 v-show 保活不重复请求 -->
    <home v-if="visited.includes(0)" v-show="current === 0" @role-change="onHomeRole" />
    <sport v-if="visited.includes(1)" v-show="current === 1" />
    <music v-if="visited.includes(2)" v-show="current === 2" />
    <moments v-if="visited.includes(3)" v-show="current === 3" @bg-change="onMomentsBg" @seg-change="onMomentsSeg" />
    <me v-if="visited.includes(4)" v-show="current === 4" />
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
      visited: [0], // 已挂载过的 tab：首次激活才创建，切回靠 v-show 保活
      homeRole: 'diner',
      extendTop: false,
      momentsSeg: 0,
      momentsBg: BG[3],
      prefetchTimers: [],
      // 所有背景一次预加载，切换只淡入淡出，避免闪白
      allBgs: [...new Set([...BG, asset('chef-bg.png'), asset('bg-white.png')])]
    }
  },
  onLoad(options) {
    const t = Number(options && options.tab)
    if (Number.isInteger(t) && t >= 0 && t < 5) {
      this.current = t
      this.visited = [t]
      this.extendTop = (t === 3)
    }
    if (options && options.empty === '1') uni.setStorageSync('menu_empty', true)
    this.schedulePrefetch()
  },
  onShow() {
    // 消费返回时携带的目标 tab（navigateBack 不会触发 onLoad，用 onShow 同步）
    const t = takePendingTab()
    if (Number.isInteger(t) && t >= 0 && t < 5) this.onTabChange(t)
  },
  onUnload() {
    this.clearPrefetch()
  },
  computed: {
    bg() {
      if (this.current === 0) return this.homeRole === 'chef' ? asset('chef-bg.png') : BG[0]
      if (this.current === 3) return this.momentsBg
      return BG[this.current]
    }
  },
  methods: {
    // 首屏渲染后空闲错峰预热其余 tab：不抢首屏带宽，用户点过去时已就绪
    schedulePrefetch() {
      const order = [1, 4, 2, 3].filter(i => !this.visited.includes(i))
      order.forEach((i, idx) => {
        this.prefetchTimers.push(setTimeout(() => {
          if (!this.visited.includes(i)) this.visited.push(i)
        }, 600 + idx * 500))
      })
    },
    clearPrefetch() {
      this.prefetchTimers.forEach(clearTimeout)
      this.prefetchTimers = []
    },
    onTabChange(i) {
      if (!this.visited.includes(i)) this.visited.push(i)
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
