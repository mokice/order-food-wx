<template>
  <ui-page bg="/static/bg-routine.png" :extend-top="true">
    <view class="page">
      <!-- 顶部控件浮层：整页背景由 ui-page.bg 提供，突破状态栏 -->
      <view class="cover" :style="{ height: 'calc(' + statusBarHeight + 'px + 620rpx)' }">
        <view class="cover-top" :style="{ top: statusBarHeight + 'px' }">
          <view class="round glass" @tap="back"><image class="back-ico" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" /></view>
          <view class="round glass" @tap="share"><image class="share-ico" src="/static/icon-share.svg" mode="aspectFit" /></view>
        </view>
        <view class="cover-tag">训练项目</view>
      </view>

      <!-- 详情卡 -->
      <view class="sheet">
        <view class="title-row">
          <text class="title">髋部灵活性</text>
          <image class="star" src="/static/icon-star-purple.svg" mode="aspectFit" />
        </view>
        <view class="tags">
          <text class="tag"><image class="tag-ico" src="/static/icon-timer.svg" mode="aspectFit" />12 分钟</text>
          <text class="tag">3 个动作</text>
          <text class="tag">计划训练</text>
        </view>
        <text class="desc">放松一下久坐的髋部。</text>

        <text class="block-title">动作清单</text>
        <view v-for="(a, i) in actions" :key="i" class="act-row" @tap="goExercise(i)">
          <text class="act-no">{{ ('0' + (i + 1)) }}</text>
          <view class="act-meta">
            <text class="act-name">{{ a.name }}</text>
            <text class="act-sub">{{ a.sub }}</text>
          </view>
          <image class="act-arrow" :src="$asset('icon-chevron-right.svg')" mode="aspectFit" />
        </view>
        <ui-empty v-if="!actions.length" text="还没有动作" />
        <view class="sheet-space"></view>
      </view>

      <!-- 底部操作栏 -->
      <view class="dock">
        <view class="recommend" @tap="recommend"><image class="send-ico" src="/static/icon-send.svg" mode="aspectFit" /><text>推荐</text></view>
        <view class="dock-btn" @tap="startAll"><image class="play-ico" :src="$asset('icon-play.svg')" mode="aspectFit" /><text>练完整套</text></view>
      </view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
import UiEmpty from '@/components/ui-empty.vue'
export default {
  components: { UiPage, UiEmpty },
  data() {
    return {
      statusBarHeight: 20,
      actions: [
        { name: '90/90 转髋', sub: '双侧交替 · 3 分钟' },
        { name: '坐姿髋部绕环', sub: '左右各半 · 4 分钟' },
        { name: '坐姿前屈', sub: '轻柔伸展 · 5 分钟' }
      ]
    }
  },
  created() {
    try { this.statusBarHeight = uni.getSystemInfoSync().statusBarHeight || 20 } catch (e) {}
  },
  methods: {
    back() { uni.navigateBack() },
    share() { uni.showToast({ title: '分享（待实现）', icon: 'none' }) },
    goExercise(i) { uni.navigateTo({ url: `/pages/exercise/exercise?i=${i}` }) },
    recommend() { uni.showToast({ title: '已推荐到圈子', icon: 'none' }) },
    startAll() { uni.navigateTo({ url: '/pages/timer/timer' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.glass { background: rgba(255,255,255,.72); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }
.cover { position: relative; }
.cover-top { position: absolute; left: $gutter; right: $gutter; display: flex; align-items: center; gap: 16rpx; }
.round { width: 70rpx; height: 70rpx; border-radius: 50%; display: grid; place-items: center; }
.back-ico { width: 34rpx; height: 34rpx; transform: rotate(180deg); }
.share-ico { width: 34rpx; height: 34rpx; }
.cover-tag { position: absolute; left: 62rpx; bottom: 62rpx; padding: 14rpx 28rpx; border-radius: $r-pill; background: rgba(255,255,255,.85); color: $ink; font-size: 26rpx; font-weight: 800; }

.sheet { position: relative; margin-top: -44rpx; padding: 40rpx $gutter 0; border-radius: 44rpx 44rpx 0 0; background: linear-gradient(180deg, #DCFBD6 0%, #F4FCF2 40%, #FFFFFF 100%); }
.title-row { display: flex; align-items: center; justify-content: space-between; }
.title { font-size: 62rpx; font-weight: 900; color: $ink; letter-spacing: -2rpx; }
.star { width: 56rpx; height: 56rpx; }
.tags { display: flex; gap: 16rpx; margin-top: 26rpx; }
.tag { display: inline-flex; align-items: center; gap: 8rpx; padding: 14rpx 24rpx; border-radius: $r-pill; background: rgba(255,255,255,.75); color: $ink-soft; font-size: 24rpx; font-weight: 700; }
.tag-ico { width: 28rpx; height: 28rpx; }
.desc { display: block; margin-top: 34rpx; font-size: 28rpx; color: #4C5153; }
.block-title { display: block; margin-top: 46rpx; font-size: 40rpx; font-weight: 900; color: $ink; }
.act-row { display: flex; align-items: center; gap: 24rpx; padding: 34rpx 0; border-bottom: 1rpx solid rgba(26,21,33,.08); }
.act-no { font-size: 40rpx; font-weight: 900; color: $purple; font-family: Arial; font-style: italic; }
.act-meta { flex: 1; }
.act-name { display: block; font-size: 33rpx; font-weight: 800; color: $ink; }
.act-sub { display: block; margin-top: 8rpx; font-size: 24rpx; color: $muted; }
.act-arrow { width: 30rpx; height: 30rpx; }
.sheet-space { height: 190rpx; }

.dock { position: fixed; left: 0; right: 0; bottom: 0; z-index: 50; display: flex; align-items: center; gap: 20rpx; padding: 20rpx $gutter calc(20rpx + env(safe-area-inset-bottom)); background: #FFFFFF; }
.recommend { flex: none; display: flex; flex-direction: column; align-items: center; gap: 4rpx; padding: 0 20rpx; font-size: 22rpx; font-weight: 700; color: $ink; }
.send-ico { width: 40rpx; height: 40rpx; }
.dock-btn { flex: 1; height: 96rpx; border-radius: $r-pill; background: $lime; display: flex; align-items: center; justify-content: center; gap: 14rpx; font-size: 32rpx; font-weight: 800; color: $ink; }
.play-ico { width: 32rpx; height: 32rpx; }
</style>
