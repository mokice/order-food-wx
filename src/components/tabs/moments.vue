<template>
  <view class="page">
    <!-- 朋友圈：纯白背景 + 圆角海景封面（由 ui-page.extendTop 顶到状态栏，封面可替换） -->
    <view v-if="seg === 0" class="banner" :style="{ height: 'calc(' + statusBarHeight + 'px + 500rpx)' }">
      <image class="banner-img" :src="cover" mode="aspectFill" />
      <view class="banner-name">
        <text class="banner-name-t">小满</text>
        <image class="banner-avatar" src="/static/img/avatar/a6.jpg" mode="aspectFill" />
      </view>
    </view>

    <!-- 共用顶部：switch + 相机；空占位元素撑出状态栏边距，不给本层加 padding -->
    <view class="head" :class="{ 'head-cover': seg === 0 }">
      <view class="status-spacer" :style="{ height: statusBarHeight + 'px' }"></view>
      <view class="head-row pad">
        <view class="seg-tabs" :class="seg === 0 ? 'light' : 'dark'">
          <text class="seg-t" :class="{ on: seg === 0 }" @tap="setSeg(0)">朋友圈</text>
          <text class="seg-t" :class="{ on: seg === 1 }" @tap="setSeg(1)">推荐圈</text>
        </view>
        <!-- 右侧留给微信原生胶囊，不自绘；相机按钮在其左侧 -->
        <view class="cam-wrap">
          <view class="cam glass" @tap="share"><image class="cam-ico" src="/static/figma/icon-camera.svg" mode="aspectFit" /></view>
        </view>
      </view>
    </view>

    <view class="scroll">
      <!-- ===== 朋友圈 ===== -->
      <view v-if="seg === 0">
        <!-- 周屿动态 -->
        <view class="post moment pad">
          <image class="avatar" src="/static/figma/moments/bitmap_2.png" mode="aspectFill" />
          <view class="post-body">
            <text class="author">周屿</text>
            <text class="post-text">说好就跑两圈。结果今天的云太好看，又多绕了三圈。</text>
            <view class="img-grid">
              <image v-for="(im,i) in runImgs" :key="i" class="grid-img" :src="im" mode="aspectFill" @tap="preview(im)" />
            </view>
            <view class="post-foot">
              <text class="time">12 分钟前</text>
              <view class="actions">
                <view class="act" @tap="like('zhou')"><image class="act-ico" :src="liked.zhou ? '/static/figma/icon-heart-fill.svg' : '/static/figma/icon-heart.svg'" mode="aspectFit" /></view>
                <view class="act" @tap="comment"><image class="act-ico" src="/static/figma/icon-comment.svg" mode="aspectFit" /></view>
              </view>
            </view>
            <view class="comments">
              <view class="cm"><image class="cm-ico" src="/static/figma/icon-heart.svg" mode="aspectFit" /><text class="cm-name">阿树</text></view>
              <text class="cm-body"><text class="cm-name">阿树</text>：第三张像电影！</text>
              <text class="cm-body"><text class="cm-name">周屿</text>：明天一起跑？</text>
            </view>
          </view>
        </view>

        <view class="divider"></view>

        <!-- 阿树动态 -->
        <view class="post moment pad">
          <image class="avatar" src="/static/figma/moments/bitmap_6.png" mode="aspectFill" />
          <view class="post-body">
            <text class="author">阿树</text>
            <text class="post-text">今晚吃面！小葱熬到这个颜色就刚好。</text>
            <image class="single-img" src="/static/figma/moments/bitmap_7.png" mode="aspectFill" @tap="preview('/static/figma/moments/bitmap_7.png')" />
          </view>
        </view>

        <view class="divider"></view>

        <!-- 小满 · 分享运动 -->
        <view class="post moment pad">
          <image class="avatar" src="/static/img/avatar/a6.jpg" mode="aspectFill" />
          <view class="post-body">
            <text class="author">小满</text>
            <text class="post-text">坐了一下午，终于想起挪挪腿。</text>
            <view class="card-link" @tap="goExercise">
              <image class="card-img" src="/static/figma/recommend/bitmap_5.png" mode="aspectFill" />
              <view class="card-meta">
                <text class="card-sub">单个动作 · 3 分钟</text>
                <text class="card-name">90/90 转髋</text>
              </view>
              <image class="play-circle" src="/static/figma/icon-play-outline.svg" mode="aspectFit" />
            </view>
            <view class="post-foot">
              <text class="time">昨天 18:07</text>
              <view class="actions">
                <view class="act" @tap="like('manSport')"><image class="act-ico" :src="liked.manSport ? '/static/figma/icon-heart-fill.svg' : '/static/figma/icon-heart.svg'" mode="aspectFit" /></view>
                <view class="act" @tap="comment"><image class="act-ico" src="/static/figma/icon-comment.svg" mode="aspectFit" /></view>
              </view>
            </view>
            <view class="comments">
              <view class="cm"><image class="cm-ico" src="/static/figma/icon-heart.svg" mode="aspectFit" /><text class="cm-name">阿树</text></view>
            </view>
          </view>
        </view>

        <view class="divider"></view>

        <!-- 阿树 · 分享音乐 -->
        <view class="post moment pad">
          <image class="avatar" src="/static/figma/moments/bitmap_6.png" mode="aspectFill" />
          <view class="post-body">
            <text class="author">阿树</text>
            <text class="post-text">每次洗菜都要放这首。</text>
            <view class="card-link music" @tap="openPlayer">
              <image class="card-img" src="/static/figma/music/bitmap_5.png" mode="aspectFill" />
              <view class="card-meta">
                <text class="card-name">草地上的星期天</text>
                <text class="card-sub">小川和米粒</text>
              </view>
              <image class="play-circle" src="/static/figma/icon-play-outline.svg" mode="aspectFit" />
            </view>
            <view class="post-foot">
              <text class="time">昨天 17:30</text>
              <view class="actions">
                <view class="act" @tap="like('ashuMusic')"><image class="act-ico" :src="liked.ashuMusic ? '/static/figma/icon-heart-fill.svg' : '/static/figma/icon-heart.svg'" mode="aspectFit" /></view>
                <view class="act" @tap="comment"><image class="act-ico" src="/static/figma/icon-comment.svg" mode="aspectFit" /></view>
              </view>
            </view>
          </view>
        </view>
      </view>

      <!-- ===== 推荐圈 ===== -->
      <view v-else>
        <view class="rec-head pad">
          <view class="rec-title-wrap">
            <text class="rec-title">一起动动</text>
            <image class="rays" src="/static/figma/icon-rays.svg" mode="aspectFit" />
          </view>
          <image class="rec-shoe" src="/static/img/3d/j2.png" mode="aspectFit" />
        </view>

        <!-- 周屿推荐 -->
        <view class="post moment pad">
          <image class="avatar" src="/static/figma/recommend/bitmap_2.png" mode="aspectFill" />
          <view class="post-body">
            <text class="author">周屿</text>
            <text class="post-text">跑完顺手练这一组，十二分钟正好。</text>
            <view class="card-link" @tap="goRoutine">
              <image class="card-img" src="/static/figma/recommend/bitmap_3.png" mode="aspectFill" />
              <view class="card-meta">
                <text class="card-sub">训练项目 · 12 分钟</text>
                <text class="card-name">髋部灵活性</text>
              </view>
              <image class="play-circle" src="/static/figma/icon-play-outline.svg" mode="aspectFit" />
            </view>
            <view class="post-foot">
              <text class="time">25 分钟前</text>
              <view class="actions">
                <view class="act" @tap="like('zhou2')"><image class="act-ico" :src="liked.zhou2 ? '/static/figma/icon-heart-fill.svg' : '/static/figma/icon-heart.svg'" mode="aspectFit" /></view>
                <view class="act" @tap="comment"><image class="act-ico" src="/static/figma/icon-comment.svg" mode="aspectFit" /></view>
              </view>
            </view>
            <view class="comments">
              <view class="cm"><image class="cm-ico" src="/static/figma/icon-heart.svg" mode="aspectFit" /><text class="cm-name">小满、阿树</text></view>
              <text class="cm-body"><text class="cm-name">阿树</text>：已加入周四的计划。</text>
            </view>
          </view>
        </view>

        <view class="divider"></view>

        <!-- 阿树推荐 -->
        <view class="post moment pad">
          <image class="avatar" src="/static/figma/recommend/bitmap_4.png" mode="aspectFill" />
          <view class="post-body">
            <text class="author">阿树</text>
            <text class="post-text">最近最爱这个转髋动作。左右都慢慢来，我给它配了三分钟的歌。</text>
            <view class="card-link" @tap="goExercise">
              <image class="card-img" src="/static/figma/recommend/bitmap_5.png" mode="aspectFill" />
              <view class="card-meta">
                <text class="card-sub">单个动作 · 3 分钟</text>
                <text class="card-name">90/90 转髋</text>
              </view>
              <image class="play-circle" src="/static/figma/icon-play-outline.svg" mode="aspectFit" />
            </view>
            <view class="post-foot">
              <text class="time">1 小时前</text>
              <view class="actions">
                <view class="act" @tap="like('ashu')"><image class="act-ico" :src="liked.ashu ? '/static/figma/icon-heart-fill.svg' : '/static/figma/icon-heart.svg'" mode="aspectFit" /></view>
                <view class="act" @tap="comment"><image class="act-ico" src="/static/figma/icon-comment.svg" mode="aspectFit" /></view>
              </view>
            </view>
            <view class="comments">
              <view class="cm"><image class="cm-ico" src="/static/figma/icon-heart.svg" mode="aspectFit" /><text class="cm-name">周屿</text></view>
            </view>
          </view>
        </view>
      </view>
      <view class="bottom-space"></view>
    </view>

    <!-- 悬浮迷你播放器（朋友圈） -->

  </view>
</template>

<script>
export default {
  name: 'moments',
  data() {
    return {
      seg: 0,
      statusBarHeight: 20,
      // 个人背景图：替换此路径即可换封面
      cover: '/static/figma/moments/sea-photo.png',
      liked: { zhou: false, zhou2: true, ashu: false, manSport: false, ashuMusic: false },
      runImgs: [
        '/static/figma/moments/bitmap_3.png',
        '/static/figma/moments/bitmap_4.png',
        '/static/figma/moments/bitmap_5.png'
      ]
    }
  },
  mounted() {
    try { this.statusBarHeight = uni.getSystemInfoSync().statusBarHeight || 20 } catch (e) {}
    this.$emit('bg-change', this.bg())
    this.$emit('seg-change', this.seg)
  },
  methods: {
    bg() { return this.seg === 0 ? '/static/figma/moments/bg-white.png' : '/static/figma/social-bg.png' },
    setSeg(i) {
      this.seg = i
      this.$emit('bg-change', this.bg())
      this.$emit('seg-change', this.seg)
    },
    like(k) { this.liked[k] = !this.liked[k] },
    comment() { uni.showToast({ title: '评论（待实现）', icon: 'none' }) },
    share() { uni.showToast({ title: '发布动态（待实现）', icon: 'none' }) },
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
.scroll { display: block; width: 100%; box-sizing: border-box; padding-top: 30rpx; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.glass { background: rgba(255,255,255,.62); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }

/* banner：纯白背景上叠加圆角海景封面，经 extendTop 顶到状态栏；圆角只在封面图上，头像探出不被裁切 */
.banner { position: relative; height: 500rpx; z-index: 2; }
.banner-img { position: absolute; left: -2rpx; top: 0; width: calc(100% + 4rpx); height: 100%; border-radius: 40rpx 40rpx 100rpx 0rpx; }
/* 共用顶部：推荐圈走正常流，朋友圈绝对定位浮在封面上；状态栏让位由空占位元素承担 */
.head { position: relative; z-index: 3; }
.head-cover { position: absolute; left: 0; right: 0; top: 0; }
.status-spacer { pointer-events: none; }
.head-row { display: flex; align-items: center; justify-content: space-between;  }
.seg-tabs { display: flex; gap: 28rpx; }
.seg-t { font-size: 34rpx; font-weight: 800; position: relative; }
.seg-tabs.light .seg-t { color: rgba(255,255,255,.72); }
.seg-tabs.light .seg-t.on { color: $white; }
/* 荧光绿倾斜下划线 */
.seg-tabs.light .seg-t.on::after { content: ''; position: absolute; left: 2rpx; right: 2rpx; bottom: -16rpx; height: 8rpx; border-radius: 4rpx; background: $lime; transform: rotate(-4deg); }
.seg-tabs.dark .seg-t { color: $muted; }
.seg-tabs.dark .seg-t.on { color: $ink; font-size: 38rpx; }
/* 紫色倾斜下划线 */
.seg-tabs.dark .seg-t.on::after { content: ''; position: absolute; left: 2rpx; right: 2rpx; bottom: -19rpx; height: 9rpx; border-radius: 4rpx; background: $purple; transform: rotate(-6deg); }
.cam-wrap { padding-right: 156rpx; }
.cam { width: 66rpx; height: 66rpx; border-radius: 50%; display: grid; place-items: center; }
.cam-ico { width: 34rpx; height: 34rpx; }
.banner-name { position: absolute; right: $gutter; bottom: -26rpx; display: flex; align-items: center; gap: 16rpx; }
.banner-name-t { font-size: 34rpx; font-weight: 900; color: $white; text-shadow: 0 2rpx 8rpx rgba(0,0,0,.4); }
.banner-avatar { width: 116rpx; height: 116rpx; border-radius: 50%; border: 6rpx solid $white; box-shadow: 0 4rpx 16rpx rgba(0,0,0,.15); }

.rec-head { display: flex; align-items: center; justify-content: space-between; padding-top: 24rpx; }
.rec-title-wrap { display: flex; align-items: center; }
.rec-title { font-size: 60rpx; font-weight: 900; letter-spacing: -2rpx; color: $ink; transform: skewX(-6deg); }
.rays { width: 44rpx; height: 34rpx; margin-left: 6rpx; }
.rec-shoe { width: 180rpx; height: 150rpx; transform: rotate(-14deg); margin-right: 10rpx;}

/* post */
.post { padding-top: 28rpx; padding-bottom: 28rpx; }
.moment { display: flex; align-items: flex-start; gap: 20rpx; }
.post-body { flex: 1; min-width: 0; }
.post-head { display: flex; align-items: center; gap: 18rpx; }
.avatar { flex: none; width: 84rpx; height: 84rpx; border-radius: 50%; }
.author { display: block; font-size: 32rpx; font-weight: 800; color: #3E5C8A; }
.post-text { display: block; margin-top: 18rpx; font-size: 31rpx; line-height: 1.5; color: $ink; }
.img-grid { display: flex; gap: 12rpx; margin-top: 22rpx; }
.grid-img { flex: 1; min-width: 0; height: 196rpx; border-radius: 20rpx; }
.single-img { display: block; width: 100%; height: 320rpx; border-radius: 24rpx; margin-top: 22rpx; }
.post-foot { display: flex; align-items: center; justify-content: space-between; margin-top: 18rpx; }
.time { font-size: 24rpx; color: $muted; }
.actions { display: flex; align-items: center; gap: 28rpx; }
.act { width: 48rpx; height: 48rpx; display: grid; place-items: center; }
.act-ico { width: 40rpx; height: 40rpx; }
.comments { margin-top: 18rpx; padding: 20rpx 24rpx; border-radius: 24rpx; background: rgba(26,21,33,.05); }
.cm { display: flex; align-items: center; gap: 8rpx; margin-bottom: 10rpx; font-size: 25rpx; color: #3E5C8A; }
.cm-ico { width: 26rpx; height: 26rpx; }
.cm-name { color: #3E5C8A; font-weight: 700; }
.cm-body { display: block; font-size: 26rpx; line-height: 1.6; color: $ink; }
.divider { height: 1rpx; background: rgba(26,21,33,.08); margin: 0 $gutter; }

/* 推荐卡片 */
.card-link { display: flex; align-items: center; gap: 20rpx; margin-top: 20rpx; padding: 18rpx; border-radius: 28rpx; background: rgba(26,21,33,.05); }
/* 音乐卡片：音乐页淡紫磨砂玻璃质感，与运动卡片的灰底区分 */
.card-link.music { background: linear-gradient(120deg, rgba(224,182,242,.42), rgba(218,235,255,.52)); border: 1rpx solid rgba(255,255,255,.92); backdrop-filter: blur(19px) saturate(155%); -webkit-backdrop-filter: blur(19px) saturate(155%); box-shadow: 0 6rpx 18rpx rgba(175,148,255,.12); padding: 17rpx; }
.card-img { flex: none; width: 108rpx; height: 108rpx; border-radius: 20rpx; }
.card-meta { flex: 1; min-width: 0; }
.card-sub { display: block; font-size: 23rpx; color: $muted; }
.card-name { display: block; margin-top: 8rpx; font-size: 31rpx; font-weight: 800; color: $ink; }
.card-link.music .card-name { margin-top: 0; }
.card-link.music .card-sub { margin-top: 8rpx; }
.play-circle { flex: none; width: 44rpx; height: 44rpx; }

/* 悬浮播放器 */
.mini-player { position: fixed; right: 24rpx; bottom: 152rpx; width: 104rpx; height: 104rpx; border-radius: 50%; z-index: 30; box-shadow: 0 8rpx 24rpx rgba(0,0,0,.2); }
.mini-img { width: 100%; height: 100%; border-radius: 50%; }
.mini-play { position: absolute; right: -4rpx; bottom: -4rpx; width: 42rpx; height: 42rpx; border-radius: 50%; background: $lime; display: grid; place-items: center; }
.mini-play-ico { width: 24rpx; height: 24rpx; }
.bottom-space { height: 180rpx; }
</style>
