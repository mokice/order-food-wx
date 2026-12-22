<template>
  <view class="page">
    <!-- 顶部海景 banner（仅朋友圈） -->
    <view v-if="seg === 0" class="banner">
      <image class="banner-img" src="/static/figma/moments/bitmap_1.png" mode="aspectFill" />
      <view class="seg-tabs light">
        <text class="seg-t" :class="{ on: seg === 0 }" @tap="setSeg(0)">朋友圈</text>
        <text class="seg-t" :class="{ on: seg === 1 }" @tap="setSeg(1)">推荐圈</text>
      </view>
      <text class="banner-name">小满</text>
    </view>

    <!-- 顶部标题栏（推荐圈） -->
    <view v-else class="top-bar">
      <view class="seg-tabs dark">
        <text class="seg-t" :class="{ on: seg === 0 }" @tap="setSeg(0)">朋友圈</text>
        <text class="seg-t" :class="{ on: seg === 1 }" @tap="setSeg(1)">推荐圈</text>
      </view>
      <view class="top-caps">
        <view class="cam glass"><text class="cam-ico">◎</text></view>
        <view class="capsule glass"><text>•••</text><text class="sep"></text><text class="dot">⊙</text></view>
      </view>
    </view>

    <view class="scroll">
      <!-- ===== 朋友圈 ===== -->
      <view v-if="seg === 0">
        <!-- 周屿动态 -->
        <view class="post pad">
          <view class="post-head">
            <image class="avatar" src="/static/figma/moments/bitmap_2.png" mode="aspectFill" />
            <text class="author">周屿</text>
          </view>
          <text class="post-text">说好就跑两圈。结果今天的云太好看，又多绕了三圈。</text>
          <view class="img-grid">
            <image v-for="(im,i) in runImgs" :key="i" class="grid-img" :src="im" mode="aspectFill" @tap="preview(im)" />
          </view>
          <view class="post-foot">
            <text class="loc">📍滨江跑道</text>
            <text class="time">12 分钟前</text>
          </view>
          <view class="actions">
            <view class="act" @tap="like('zhou')"><text class="heart" :class="{ liked: liked.zhou }">♡</text></view>
            <view class="act" @tap="comment"><text class="chat">💬</text></view>
          </view>
          <view class="comments">
            <view class="cm"><text class="cm-like">♡</text> <text class="cm-name">阿树</text></view>
            <text class="cm-body"><text class="cm-name">阿树</text>：第三张像电影！</text>
            <text class="cm-body"><text class="cm-name">周屿</text>：明天一起跑？</text>
          </view>
        </view>

        <view class="divider"></view>

        <!-- 阿树动态 -->
        <view class="post pad">
          <view class="post-head">
            <image class="avatar" src="/static/figma/moments/bitmap_6.png" mode="aspectFill" />
            <text class="author">阿树</text>
          </view>
          <text class="post-text">今晚吃面！小葱熬到这个颜色就刚好。</text>
          <image class="single-img" src="/static/figma/moments/bitmap_7.png" mode="aspectFill" @tap="preview('/static/figma/moments/bitmap_7.png')" />
        </view>
      </view>

      <!-- ===== 推荐圈 ===== -->
      <view v-else>
        <view class="rec-head pad">
          <text class="rec-title">一起动动<text class="rays">//</text></text>
          <image class="rec-shoe" src="/static/img/3d/j2.png" mode="aspectFit" />
        </view>

        <!-- 周屿推荐 -->
        <view class="post pad">
          <view class="post-head">
            <image class="avatar" src="/static/figma/recommend/bitmap_2.png" mode="aspectFill" />
            <text class="author">周屿</text>
          </view>
          <text class="post-text">跑完顺手练这一组，十二分钟正好。</text>
          <view class="card-link" @tap="goRoutine">
            <image class="card-img" src="/static/figma/recommend/bitmap_3.png" mode="aspectFill" />
            <view class="card-meta">
              <text class="card-sub">训练项目 · 12 分钟</text>
              <text class="card-name">髋部灵活性</text>
            </view>
            <view class="play-circle"><text class="play-tri"></text></view>
          </view>
          <view class="post-foot">
            <text class="time">25 分钟前</text>
          </view>
          <view class="actions">
            <view class="act" @tap="like('zhou2')"><text class="heart" :class="{ liked: liked.zhou2 }">♡</text></view>
            <view class="act" @tap="comment"><text class="chat">💬</text></view>
          </view>
          <view class="comments">
            <view class="cm"><text class="cm-like">♡</text> <text class="cm-name">小满、阿树</text></view>
            <text class="cm-body"><text class="cm-name">阿树</text>：已加入周四的计划。</text>
          </view>
        </view>

        <view class="divider"></view>

        <!-- 阿树推荐 -->
        <view class="post pad">
          <view class="post-head">
            <image class="avatar" src="/static/figma/recommend/bitmap_4.png" mode="aspectFill" />
            <text class="author">阿树</text>
          </view>
          <text class="post-text">最近最爱这个转髋动作。左右都慢慢来，我给它配了三分钟的歌。</text>
          <view class="card-link" @tap="goExercise">
            <image class="card-img" src="/static/figma/recommend/bitmap_5.png" mode="aspectFill" />
            <view class="card-meta">
              <text class="card-sub">单个动作 · 3 分钟</text>
              <text class="card-name">90/90 转髋</text>
            </view>
            <view class="play-circle"><text class="play-tri"></text></view>
          </view>
          <view class="post-foot">
            <text class="time">1 小时前</text>
          </view>
          <view class="actions">
            <view class="act" @tap="like('ashu')"><text class="heart" :class="{ liked: liked.ashu }">♡</text></view>
            <view class="act" @tap="comment"><text class="chat">💬</text></view>
          </view>
          <view class="comments">
            <view class="cm"><text class="cm-like">♡</text> <text class="cm-name">周屿</text></view>
          </view>
        </view>
      </view>
      <view class="bottom-space"></view>
    </view>

    <!-- 悬浮迷你播放器（朋友圈） -->
    <view v-if="seg === 0" class="mini-player" @tap="openPlayer">
      <image class="mini-img" src="/static/figma/moments/bitmap_9.png" mode="aspectFill" />
      <view class="mini-play"><text class="play-tri sm"></text></view>
    </view>
  </view>
</template>

<script>
export default {
  name: 'moments',
  data() {
    return {
      seg: 0,
      liked: { zhou: false, zhou2: true, ashu: false },
      runImgs: [
        '/static/figma/moments/bitmap_3.png',
        '/static/figma/moments/bitmap_4.png',
        '/static/figma/moments/bitmap_5.png'
      ]
    }
  },
  mounted() {
    this.$emit('bg-change', '/static/figma/social-bg.png')
  },
  methods: {
    setSeg(i) {
      this.seg = i
      this.$emit('bg-change', '/static/figma/social-bg.png')
    },
    like(k) { this.liked[k] = !this.liked[k] },
    comment() { uni.showToast({ title: '评论（待实现）', icon: 'none' }) },
    preview(src) { uni.previewImage({ urls: [src] }) },
    goRoutine() { uni.showToast({ title: '训练大项（待实现）', icon: 'none' }) },
    goExercise() { uni.showToast({ title: '90/90 转髋（待实现）', icon: 'none' }) },
    openPlayer() { uni.showToast({ title: '播放与歌词（待实现）', icon: 'none' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; background: transparent; position: relative; }
.scroll { display: block; width: 100%; box-sizing: border-box; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.glass { background: rgba(255,255,255,.62); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }

/* banner */
.banner { position: relative; height: 500rpx; }
.banner-img { width: 100%; height: 100%; display: block; }
.seg-tabs { position: absolute; top: 18rpx; left: $gutter; display: flex; gap: 28rpx; }
.seg-t { font-size: 34rpx; font-weight: 800; position: relative; }
.seg-tabs.light .seg-t { color: rgba(255,255,255,.72); }
.seg-tabs.light .seg-t.on { color: $white; }
.seg-tabs.light .seg-t.on::after { content: ''; position: absolute; left: 2rpx; right: 2rpx; bottom: -10rpx; height: 8rpx; border-radius: 4rpx; background: $lime; }
.seg-tabs.dark .seg-t { color: $muted; }
.seg-tabs.dark .seg-t.on { color: $ink; font-size: 38rpx; }
.seg-tabs.dark .seg-t.on::after { content: ''; position: absolute; left: 2rpx; right: 2rpx; bottom: -10rpx; height: 8rpx; border-radius: 4rpx; background: $purple; }
.cam { width: 66rpx; height: 66rpx; border-radius: 50%; display: grid; place-items: center; }
.cam-ico { font-size: 34rpx; color: $ink; }
.banner-name { position: absolute; right: 150rpx; bottom: 26rpx; font-size: 34rpx; font-weight: 900; color: $white; text-shadow: 0 2rpx 8rpx rgba(0,0,0,.4); }
.top-caps { position: absolute; top: 14rpx; right: $gutter; display: flex; align-items: center; gap: 12rpx; }
.capsule { height: 66rpx; padding: 0 24rpx; border-radius: $r-pill; display: flex; align-items: center; gap: 18rpx; font-size: 26rpx; color: $ink; font-weight: 800; }
.sep { width: 1rpx; height: 28rpx; background: rgba(25,27,32,.2); }
.dot { font-size: 30rpx; }

.top-bar { position: relative; height: 130rpx; }
.rec-head { display: flex; align-items: center; justify-content: space-between; padding-top: 40rpx; }
.rec-title { font-size: 60rpx; font-weight: 900; letter-spacing: -2rpx; color: $ink; transform: skewX(-6deg); }
.rays { color: $coral; font-size: 44rpx; margin-left: 8rpx; font-family: Arial; }
.rec-shoe { width: 180rpx; height: 150rpx; }

/* post */
.post { padding-top: 28rpx; padding-bottom: 28rpx; }
.post-head { display: flex; align-items: center; gap: 18rpx; }
.avatar { width: 84rpx; height: 84rpx; border-radius: 50%; }
.author { font-size: 32rpx; font-weight: 800; color: #3E5C8A; }
.post-text { display: block; margin-top: 18rpx; font-size: 31rpx; line-height: 1.5; color: $ink; }
.img-grid { display: flex; gap: 12rpx; margin-top: 22rpx; }
.grid-img { width: 196rpx; height: 196rpx; border-radius: 20rpx; }
.single-img { display: block; width: 100%; height: 320rpx; border-radius: 24rpx; margin-top: 22rpx; }
.post-foot { display: flex; align-items: center; justify-content: space-between; margin-top: 18rpx; }
.loc { font-size: 24rpx; color: #3E5C8A; }
.time { font-size: 24rpx; color: $muted; }
.actions { display: flex; justify-content: flex-end; gap: 28rpx; margin-top: 16rpx; padding-right: 8rpx; }
.act { width: 48rpx; height: 48rpx; display: grid; place-items: center; }
.heart { font-size: 40rpx; color: $ink; }
.heart.liked { color: #FF2E63; }
.chat { font-size: 34rpx; }
.comments { margin-top: 18rpx; padding: 20rpx 24rpx; border-radius: 24rpx; background: rgba(26,21,33,.05); }
.cm { display: flex; align-items: center; gap: 8rpx; margin-bottom: 10rpx; font-size: 25rpx; color: #3E5C8A; }
.cm-like { font-size: 28rpx; }
.cm-name { color: #3E5C8A; font-weight: 700; }
.cm-body { display: block; font-size: 26rpx; line-height: 1.6; color: $ink; }
.divider { height: 1rpx; background: rgba(26,21,33,.08); margin: 0 $gutter; }

/* 推荐卡片 */
.card-link { display: flex; align-items: center; gap: 20rpx; margin-top: 20rpx; padding: 18rpx; border-radius: 28rpx; background: rgba(26,21,33,.05); }
.card-img { flex: none; width: 108rpx; height: 108rpx; border-radius: 20rpx; }
.card-meta { flex: 1; min-width: 0; }
.card-sub { display: block; font-size: 23rpx; color: $muted; }
.card-name { display: block; margin-top: 8rpx; font-size: 31rpx; font-weight: 800; color: $ink; }
.play-circle { flex: none; width: 56rpx; height: 56rpx; border-radius: 50%; border: 3rpx solid $ink; display: grid; place-items: center; }
.play-tri { width: 0; height: 0; margin-left: 4rpx; border-left: 18rpx solid $ink; border-top: 11rpx solid transparent; border-bottom: 11rpx solid transparent; }
.play-tri.sm { border-left-width: 14rpx; border-top-width: 9rpx; border-bottom-width: 9rpx; }

/* 悬浮播放器 */
.mini-player { position: fixed; right: 24rpx; bottom: 152rpx; width: 104rpx; height: 104rpx; border-radius: 50%; z-index: 30; box-shadow: 0 8rpx 24rpx rgba(0,0,0,.2); }
.mini-img { width: 100%; height: 100%; border-radius: 50%; }
.mini-play { position: absolute; right: -4rpx; bottom: -4rpx; width: 42rpx; height: 42rpx; border-radius: 50%; background: $lime; display: grid; place-items: center; }
.bottom-space { height: 180rpx; }
</style>
