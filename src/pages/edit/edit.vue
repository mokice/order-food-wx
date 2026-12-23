<template>
  <ui-page title="编辑个人资料" :show-back="true" bg="/static/bg-edit.png">
    <view class="page">
      <view class="avatar-wrap">
        <image class="avatar" :src="$asset('a6.jpg')" mode="aspectFill" />
        <view class="cam" @tap="changeAvatar"><image class="cam-ico" :src="$asset('icon-camera.svg')" mode="aspectFit" /></view>
      </view>

      <view class="rows pad">
        <view class="row"><text class="label">昵称</text><input class="val" v-model="form.name" /></view>
        <view class="row"><text class="label">手机号</text><text class="val muted">{{ form.phone }}</text></view>
        <view class="row" @tap="switchSex"><text class="label">性别</text><text class="val">{{ form.sex }} ›</text></view>
        <view class="row"><text class="label">个性签名</text><input class="val sign" v-model="form.bio" /></view>
      </view>
      <text class="note pad">手机号仅自己可见</text>
      <view class="bottom-space"></view>

      <view class="dock">
        <view class="save-btn" @tap="save">保存修改</view>
      </view>
    </view>
  </ui-page>
</template>

<script>
import UiPage from '@/components/ui-page.vue'
import { user } from '@/common/data.js'
export default {
  components: { UiPage },
  data() {
    return { form: { name: user.name, phone: '138****0621', sex: user.sex, bio: user.bio } }
  },
  methods: {
    changeAvatar() { uni.showToast({ title: '更换头像（待实现）', icon: 'none' }) },
    switchSex() { this.form.sex = this.form.sex === '女' ? '男' : '女' },
    save() { uni.showToast({ title: '已保存修改', icon: 'success' }); setTimeout(() => uni.navigateBack(), 600) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.avatar-wrap { position: relative; width: 208rpx; height: 208rpx; margin: 60rpx auto 20rpx; }
.avatar { width: 100%; height: 100%; border-radius: 50%; }
.cam { position: absolute; right: 0; bottom: 0; width: 58rpx; height: 58rpx; border-radius: 50%; background: $lime; display: grid; place-items: center; border: 4rpx solid #FFFFFF; }
.cam-ico { width: 30rpx; height: 30rpx; }
.rows { margin-top: 60rpx; }
.row { display: flex; align-items: center; justify-content: space-between; min-height: 130rpx; border-bottom: 1rpx solid rgba(26,21,33,.08); }
.label { font-size: 32rpx; font-weight: 800; color: $ink; }
.val { flex: 1; text-align: right; font-size: 30rpx; color: $ink; }
.val.muted { color: $ink-soft; }
.val.sign { margin-left: 20rpx; }
.note { display: block; margin-top: 26rpx; font-size: 24rpx; color: $muted; }
.bottom-space { height: 180rpx; }
.dock { position: fixed; left: 0; right: 0; bottom: 0; z-index: 50; padding: 24rpx $gutter calc(24rpx + env(safe-area-inset-bottom)); background: #FFFFFF; }
.save-btn { height: 96rpx; border-radius: $r-pill; background: $ink; color: $white; display: grid; place-items: center; font-size: 32rpx; font-weight: 800; }
</style>
