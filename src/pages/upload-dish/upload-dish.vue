<template>
  <ui-page title="上传菜品" :show-back="true" bg="/static/bg-gradient.png">
    <template #nav-right>
      <text class="example-btn" @tap="fillOrClear">{{ draft.images.length || draft.name ? '清空表单' : '填入示例' }}</text>
    </template>
    <view class="page">
      <!-- 菜品图片标题 -->
      <view class="photo-head pad">
        <text class="photo-title">菜品图片</text>
        <image class="doodle" :src="$asset('doodle-title.svg')" mode="aspectFit" />
        <text v-if="draft.images.length" class="manage" @tap="openManager('images')">管理 {{ draft.images.length }} 张 ›</text>
      </view>

      <!-- 图片模块：未上传虚线大框 / 上传后横排缩略图 + 添加图片 -->
      <view class="pad">
        <view v-if="!draft.images.length" class="photo-empty" @tap="chooseImages('images')">
          <image class="empty-ico" src="/static/icon-image-plus.svg" mode="aspectFit" />
          <text class="empty-title">上传菜品图片</text>
          <text class="empty-sub">可一次选多张，首图作为封面</text>
        </view>
        <view v-else class="photo-strip">
          <view v-for="(im, i) in draft.images.slice(0, 3)" :key="i" class="preview-pic" @tap="openManager('images')">
            <image class="preview-img" :src="im" mode="aspectFill" />
            <view v-if="i === 0" class="cover-label"><text>★ 封面</text></view>
            <view v-else-if="i === 2 && draft.images.length > 3" class="more-photo"><text>+{{ draft.images.length - 3 }}</text></view>
          </view>
          <view class="photo-add" @tap="chooseImages('images')">
            <image class="add-ico" src="/static/icon-camera.svg" mode="aspectFit" />
            <text>添加图片</text>
          </view>
        </view>
      </view>

      <!-- 磨砂表单卡 -->
      <view class="recipe-form pad">
        <view class="form-card">
          <view class="name-row">
            <view class="field">
              <text class="label">菜名</text>
              <input class="entry" v-model="draft.name" placeholder="给这道菜起个名" />
            </view>
            <view class="field hearts-field">
              <text class="label">爱心值</text>
              <view class="entry hearts-entry">
                <image class="heart-ico" :src="$asset('j1.png')" mode="aspectFit" />
                <input class="hearts-input" v-model="draft.hearts" type="number" placeholder="每份" />
              </view>
            </view>
          </view>

          <!-- 分类：独立一行，放在标签上面，点击弹自定义选择框 -->
          <view class="field block-field">
            <text class="label">分类</text>
            <view class="entry select-entry" @tap="showCategory = true">
              <text :class="{ placeholder: draft.category === 0 }">{{ categoryOptions[draft.category] }}</text>
              <image class="chev" src="/static/icon-chevron-down.svg" mode="aspectFit" />
            </view>
          </view>

          <!-- 标签 -->
          <view class="field block-field">
            <text class="label">标签 <text class="label-hint">用逗号隔开</text></text>
            <input class="entry" v-model="draft.tags" placeholder="如 家常菜，微辣" @input="onTags" />
            <view v-if="tags.length" class="tag-sample">
              <text v-for="(t, i) in tags" :key="i" class="tag-preview"># {{ t }}</text>
            </view>
          </view>

          <view class="field block-field">
            <text class="label">简介</text>
            <textarea class="entry area" v-model="draft.intro" placeholder="一句话介绍这道菜" />
          </view>

          <view class="field block-field">
            <text class="label">主要食材</text>
            <input class="entry" v-model="draft.ingredients" placeholder="写下主要食材" />
          </view>

          <!-- 口味偏好：进入可选口味页 -->
          <view class="option-line" @tap="goTaste">
            <view class="option-meta">
              <text class="label">口味偏好</text>
              <text class="option-val">{{ draft.options.join('、') }}</text>
            </view>
            <text class="option-count">{{ draft.options.length }} 项 ›</text>
          </view>

          <!-- 菜品详情：多图上传 -->
          <view class="field block-field">
            <view class="detail-head">
              <text class="label">菜品详情</text>
              <text v-if="draft.detailImages.length" class="manage" @tap="openManager('detailImages')">管理 {{ draft.detailImages.length }} 张 ›</text>
            </view>
            <view v-if="!draft.detailImages.length" class="detail-empty" @tap="chooseImages('detailImages')">
              <image class="empty-ico" src="/static/icon-image-plus.svg" mode="aspectFit" />
              <text class="detail-empty-title">上传菜品详情图</text>
              <text class="empty-sub">可一次选多张</text>
            </view>
            <view v-else class="photo-strip">
              <view v-for="(im, i) in draft.detailImages.slice(0, 3)" :key="i" class="preview-pic" @tap="openManager('detailImages')">
                <image class="preview-img" :src="im" mode="aspectFill" />
                <view v-if="i === 2 && draft.detailImages.length > 3" class="more-photo"><text>+{{ draft.detailImages.length - 3 }}</text></view>
              </view>
              <view class="photo-add" @tap="chooseImages('detailImages')">
                <image class="add-ico" src="/static/icon-camera.svg" mode="aspectFit" />
                <text>添加图片</text>
              </view>
            </view>
          </view>
        </view>
      </view>

      <!-- 底部仅上传按钮（去掉预览） -->
      <view class="upload-bar">
        <view class="upload-btn" @tap="store">
          <image class="upload-ico" src="/static/icon-cloud-upload.svg" mode="aspectFit" />
          <text>上传到菜品库</text>
        </view>
      </view>
      <view class="bottom-space"></view>
    </view>

    <template #overlay>
      <!-- 分类选择弹框（沿用首页弹层风格） -->
      <view v-if="showCategory" class="picker-mask" @tap="showCategory = false" @touchmove.stop>
        <view class="picker-sheet" @tap.stop>
          <view class="picker-title">选择分类</view>
          <view class="cat-grid">
            <view
              v-for="(c, i) in categoryOptions"
              :key="i"
              class="cat-chip"
              :class="{ on: draft.category === i }"
              @tap="pickCategory(i)"
            >{{ c }}</view>
          </view>
          <view class="picker-ok" @tap="showCategory = false">选好了</view>
        </view>
      </view>

      <!-- 图片管理弹框（原生 movable-view 拖拽排序插件） -->
      <view v-if="managerType" class="picker-mask" @tap="closeManager" @touchmove.stop>
        <view class="picker-sheet" @tap.stop>
          <view class="picker-title">图片拖拽排序</view>
          <text class="mgr-tip">长按图片拖动排序，首图为封面</text>
          <shmily-drag-image
            :model-value="managerPhotos"
            :number="12"
            :cols="3"
            :border-radius="18"
            :padding="10"
            :scale="1.08"
            :opacity="0.85"
            @update:model-value="onManagerUpdate"
          />
          <view class="picker-ok" @tap="closeManager">完成 · {{ managerPhotos.length }} 张</view>
        </view>
      </view>
    </template>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
import ShmilyDragImage from '@/components/shmily-drag-image/shmily-drag-image.vue'
import { categoryOptions, parseTags, loadDraft, saveDraft, clearDraft, blankDraft, exampleDraft } from '@/common/recipe.js'

export default {
  components: { UiPage, ShmilyDragImage },
  data() {
    return { draft: blankDraft(), categoryOptions, tags: [], showCategory: false, managerType: '' }
  },
  computed: {
    managerPhotos() {
      return this.managerType ? this.draft[this.managerType] : []
    }
  },
  onShow() {
    this.draft = loadDraft()
    this.tags = parseTags(this.draft.tags)
  },
  methods: {
    fillOrClear() {
      if (this.draft.images.length || this.draft.name) {
        this.draft = blankDraft()
        this.tags = []
        clearDraft()
        uni.showToast({ title: '已清空表单', icon: 'none' })
      } else {
        this.draft = exampleDraft()
        this.tags = parseTags(this.draft.tags)
        saveDraft(this.draft)
      }
    },
    pickCategory(i) {
      this.draft.category = i
      saveDraft(this.draft)
      this.showCategory = false
    },
    onTags() {
      this.tags = parseTags(this.draft.tags)
      saveDraft(this.draft)
    },
    chooseImages(type, keepManager = false) {
      uni.chooseImage({
        count: 9,
        sizeType: ['compressed'],
        sourceType: ['album', 'camera'],
        success: (res) => {
          this.draft[type] = this.draft[type].concat(res.tempFilePaths || res.tempFilePath || [])
          saveDraft(this.draft)
          if (!keepManager) this.managerType = ''
        },
        fail: () => {}
      })
    },
    openManager(type) {
      this.managerType = type
    },
    closeManager() {
      this.managerType = ''
      saveDraft(this.draft)
    },
    onManagerUpdate(list) {
      this.draft[this.managerType] = list
      saveDraft(this.draft)
    },
    goTaste() {
      saveDraft(this.draft)
      uni.navigateTo({ url: '/pages/taste-options/taste-options' })
    },
    store() {
      const d = this.draft
      if (!d.name.trim()) return uni.showToast({ title: '请填写菜名', icon: 'none' })
      if (!/^\d+$/.test(d.hearts) || Number(d.hearts) < 1) return uni.showToast({ title: '爱心值请填正整数', icon: 'none' })
      if (!d.images.length) return uni.showToast({ title: '请至少添加一张菜品图', icon: 'none' })
      if (!d.options.length) return uni.showToast({ title: '请至少选择一种口味', icon: 'none' })
      saveDraft(d)
      uni.showToast({ title: '已上传到菜品库', icon: 'success' })
      setTimeout(() => uni.navigateBack(), 600)
    }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.pad { padding-left: $gutter; padding-right: $gutter; }

.example-btn { padding: 8rpx 20rpx; border-radius: $r-pill; background: rgba(255,255,255,.56); border: 1rpx solid rgba(255,255,255,.9); font-size: 22rpx; font-weight: 700; color: $ink-soft; }

.photo-head { display: flex; align-items: center; gap: 10rpx; margin-top: 34rpx; margin-bottom: 20rpx; }
.photo-title { font-size: 44rpx; font-weight: 900; color: $ink; letter-spacing: -1rpx; transform: skewX(-4deg); }
.doodle { width: 40rpx; height: 40rpx; }
.manage { margin-left: auto; font-size: 23rpx; color: $ink-soft; }

.photo-empty { display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 14rpx; height: 276rpx; border: 3rpx dashed rgba(26,21,33,.22); border-radius: 34rpx; background: rgba(255,255,255,.32); }
.empty-ico { width: 60rpx; height: 60rpx; }
.empty-title { font-size: 30rpx; font-weight: 800; color: $ink; }
.empty-sub { font-size: 23rpx; color: $muted; }

.photo-strip { display: flex; align-items: center; gap: 16rpx; }
.preview-pic { position: relative; flex: none; width: 148rpx; height: 156rpx; border: 4rpx solid #FFFFFF; border-radius: 24rpx; overflow: hidden; box-shadow: 0 6rpx 18rpx rgba(26,21,33,.1); }
.preview-img { width: 100%; height: 100%; }
.cover-label { position: absolute; left: 10rpx; bottom: 10rpx; padding: 4rpx 12rpx; border-radius: $r-pill; background: $lime; color: $ink; font-size: 20rpx; font-weight: 800; }
.more-photo { position: absolute; inset: 0; display: grid; place-items: center; background: rgba(25,27,32,.48); color: #FFFFFF; font-size: 34rpx; font-weight: 800; }
.photo-add { flex: none; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 8rpx; width: 148rpx; height: 156rpx; border: 2rpx dashed rgba(26,21,33,.25); border-radius: 24rpx; background: rgba(255,255,255,.4); color: $ink-soft; font-size: 21rpx; font-weight: 700; }
.add-ico { width: 44rpx; height: 44rpx; }

.recipe-form { margin-top: 28rpx; }
.form-card { padding: 28rpx; border-radius: 36rpx; background: rgba(255,255,255,.72); border: 1rpx solid rgba(255,255,255,.92); backdrop-filter: blur(19px) saturate(155%); }
.name-row { display: flex; gap: 18rpx; }
.field { flex: 1; min-width: 0; }
.hearts-field { flex: none; width: 156rpx; }
.block-field { margin-top: 26rpx; }
.label { display: block; font-size: 26rpx; font-weight: 800; color: $ink; margin-bottom: 12rpx; }
.label-hint { font-size: 21rpx; font-weight: 500; color: $muted; }
.entry { width: 100%; box-sizing: border-box; height: 82rpx; padding: 0 22rpx; border-radius: 22rpx; background: rgba(32,32,53,.06); font-size: 27rpx; color: $ink; }
.entry.area { height: auto; min-height: 120rpx; padding: 20rpx 22rpx; line-height: 1.5; }
.placeholder, .entry-placeholder { color: #A0A3A8; }
.hearts-entry { display: flex; align-items: center; gap: 8rpx; padding: 0 16rpx; }
.heart-ico { flex: none; width: 34rpx; height: 34rpx; }
.hearts-input { flex: 1; min-width: 0; font-size: 27rpx; color: $ink; }
.select-entry { display: flex; align-items: center; justify-content: space-between; font-size: 27rpx; color: $ink; }
.chev { width: 28rpx; height: 28rpx; }
.detail-head { display: flex; align-items: center; justify-content: space-between; }
.detail-head .label { margin-bottom: 12rpx; }
.detail-empty { display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 12rpx; height: 220rpx; border: 3rpx dashed rgba(26,21,33,.2); border-radius: 26rpx; background: rgba(32,32,53,.03); }
.detail-empty-title { font-size: 27rpx; font-weight: 800; color: $ink; }

/* 图片拖拽排序弹层 */
.mgr-tip { display: block; font-size: 22rpx; color: $muted; margin: -16rpx 0 24rpx; }

/* 分类选择弹框（与首页弹层同风格） */
.picker-mask { position: fixed; inset: 0; z-index: 2000; background: rgba(28,32,30,.42); display: flex; align-items: flex-end; }
.picker-sheet { width: 100%; background: #fff; border-radius: 34rpx 34rpx 0 0; padding: 40rpx 38rpx calc(44rpx + env(safe-area-inset-bottom)); box-sizing: border-box; }
.picker-title { font-size: 34rpx; font-weight: 800; color: $ink; margin-bottom: 36rpx; }
.cat-grid { display: flex; flex-wrap: wrap; gap: 20rpx; margin-bottom: 36rpx; }
.cat-chip { padding: 18rpx 40rpx; border-radius: $r-pill; background: #F3F2EE; color: $ink-soft; font-size: 27rpx; font-weight: 700; }
.cat-chip.on { background: $ink; color: #fff; }
.picker-ok { height: 92rpx; border-radius: $r-pill; display: grid; place-items: center; background: $lime; color: $ink; font-size: 31rpx; font-weight: 800; }
.tag-sample { display: flex; flex-wrap: wrap; gap: 12rpx; margin-top: 14rpx; }
.tag-preview { font-size: 22rpx; color: $ink-soft; }

.option-line { display: flex; align-items: center; justify-content: space-between; margin-top: 26rpx; padding: 20rpx 22rpx; border-radius: 22rpx; background: rgba(32,32,53,.06); }
.option-meta { flex: 1; min-width: 0; }
.option-meta .label { margin-bottom: 6rpx; }
.option-val { display: block; font-size: 23rpx; color: $muted; }
.option-count { flex: none; font-size: 23rpx; font-weight: 700; color: $ink-soft; }

.upload-bar { position: fixed; left: 0; right: 0; bottom: calc(24rpx + env(safe-area-inset-bottom)); z-index: 1000; padding: 0 $gutter; }
.upload-btn { display: flex; align-items: center; justify-content: center; gap: 12rpx; height: 100rpx; border-radius: $r-pill; background: $lime; color: $ink; font-size: 32rpx; font-weight: 800; box-shadow: 0 12rpx 30rpx rgba(140,180,50,.28); }
.upload-ico { width: 36rpx; height: 36rpx; }
.bottom-space { height: calc(180rpx + env(safe-area-inset-bottom)); }
</style>
