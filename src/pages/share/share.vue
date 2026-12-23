<template>
  <ui-page title="发布动态" :show-back="true" bg="/static/bg-share.png">
    <view class="page">
      <view class="head pad">
        <image class="avatar" :src="$asset('a6.jpg')" mode="aspectFill" />
        <text class="name">小满</text>
        <view class="publish" @tap="publish">发表</view>
      </view>

      <view class="editor pad">
        <textarea class="input" v-model="text" placeholder="这一刻的想法…" placeholder-class="ph" />
      </view>

      <!-- 关联训练卡片 -->
      <view class="attach pad">
        <view class="card">
          <image class="card-img" src="/static/figma/share_bitmap_2.png" mode="aspectFill" />
          <view class="card-meta">
            <text class="card-sub">单个动作 · 3 分钟</text>
            <text class="card-name">90/90 转髋</text>
          </view>
          <image class="play-ico" src="/static/icon-circle-play.svg" mode="aspectFit" />
        </view>
      </view>

      <view class="target pad">
        <text class="target-title">发布到</text>
        <view class="chips">
          <view class="chip" :class="{ on: target === 0 }" @tap="target = 0">朋友圈</view>
          <view class="chip" :class="{ on: target === 1 }" @tap="target = 1">推荐圈</view>
        </view>
        <text class="tip">{{ target === 1 ? '推荐圈里的人可以看到和评论。' : '朋友圈里的人可以看到和评论。' }}</text>
      </view>
      <view class="bottom-space"></view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
export default {
  components: { UiPage },
  data() { return { text: '', target: 1 } },
  methods: {
    publish() {
      uni.showToast({ title: '动态已发布', icon: 'success' })
      setTimeout(() => uni.navigateBack(), 600)
    }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.head { display: flex; align-items: center; gap: 20rpx; margin-top: 20rpx; }
.avatar { width: 76rpx; height: 76rpx; border-radius: 50%; }
.name { flex: 1; font-size: 32rpx; font-weight: 800; color: $ink; }
.publish { padding: 18rpx 36rpx; border-radius: $r-pill; background: $ink; color: $white; font-size: 28rpx; font-weight: 800; }
.editor { margin-top: 30rpx; }
.input { width: 100%; height: 240rpx; font-size: 32rpx; color: $ink; }
.ph { color: #9A9A9A; }
.attach { margin-top: 120rpx; }
.card { display: flex; align-items: center; gap: 22rpx; padding: 22rpx; border-radius: 30rpx; background: #F3F3F5; }
.card-img { flex: none; width: 110rpx; height: 110rpx; border-radius: 20rpx; }
.card-meta { flex: 1; }
.card-sub { display: block; font-size: 24rpx; color: $muted; }
.card-name { display: block; margin-top: 8rpx; font-size: 31rpx; font-weight: 800; color: $ink; }
.play-ico { width: 48rpx; height: 48rpx; }
.target { margin-top: 56rpx; }
.target-title { display: block; font-size: 40rpx; font-weight: 900; color: $ink; }
.chips { display: flex; gap: 20rpx; margin-top: 28rpx; }
.chip { padding: 18rpx 36rpx; border-radius: $r-pill; background: #F0F0F2; color: $ink-soft; font-size: 28rpx; font-weight: 700; }
.chip.on { background: $ink; color: $white; }
.tip { display: block; margin-top: 24rpx; font-size: 25rpx; color: $muted; }
.bottom-space { height: 100rpx; }
</style>
