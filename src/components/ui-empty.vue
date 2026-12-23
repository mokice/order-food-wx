<template>
  <view class="ui-empty">
    <image class="ui-empty-img" src="/static/empty-data.png" mode="aspectFit" />
    <text v-if="text" class="ui-empty-text">{{ text }}</text>
    <slot />
  </view>
</template>

<script>
export default {
  name: 'ui-empty',
  props: {
    text: { type: String, default: '暂无数据' }
  }
}
</script>

<style lang="scss">
@import '../uni.scss';
.ui-empty { display: flex; flex-direction: column; align-items: center; padding: 56rpx 0; }
.ui-empty-img { width: 238rpx; height: 200rpx; }
.ui-empty-text { margin-top: 20rpx; font-size: 26rpx; color: $muted; }
</style>
