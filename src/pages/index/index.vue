<template>
  <ui-page
    :bg="bg"
    :bgs="allBgs"
    :show-tabbar="true"
    :tab-current="current"
    @tab-change="onTabChange"
  >
    <!-- 所有 tab 页作为组件，只渲染一次，通过 v-show 切换 -->
    <home v-show="current === 0" @role-change="onHomeRole" />
    <sport v-show="current === 1" />
    <music v-show="current === 2" />
    <moments v-show="current === 3" @bg-change="onMomentsBg" />
    <me v-show="current === 4" />
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
import Home from '@/components/tabs/home.vue'
import Sport from '@/components/tabs/sport.vue'
import Music from '@/components/tabs/music.vue'
import Moments from '@/components/tabs/moments.vue'
import Me from '@/components/tabs/me.vue'

const BG = [
  '/static/img/home-bg.png',
  '/static/figma/sport-bg.png',
  '/static/figma/music-bg.png',
  '/static/figma/social-bg.png',
  '/static/figma/me-bg.png'
]

export default {
  components: { UiPage, Home, Sport, Music, Moments, Me },
  data() {
    return {
      current: 0,
      homeRole: 'diner',
      momentsBg: BG[3],
      // 所有背景一次预加载，切换只淡入淡出，避免闪白
      allBgs: [...new Set([...BG, '/static/figma/chef-bg.png'])]
    }
  },
  computed: {
    bg() {
      if (this.current === 0) return this.homeRole === 'chef' ? '/static/figma/chef-bg.png' : BG[0]
      if (this.current === 3) return this.momentsBg
      return BG[this.current]
    }
  },
  methods: {
    onTabChange(i) { this.current = i },
    onHomeRole(r) { this.homeRole = r },
    onMomentsBg(b) { this.momentsBg = b }
  }
}
</script>
