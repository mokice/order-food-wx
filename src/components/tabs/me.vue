<template>
  <view class="page">
    <view class="scroll">
      <!-- 顶部标题 + 设置 -->
      <view class="head pad">
        <text class="title">我的</text>
        <view class="setting glass" @tap="goEdit"><text class="setting-ico">⚙</text></view>
      </view>

      <!-- 用户资料 -->
      <view class="profile pad" @tap="goProfile">
        <image class="avatar" src="/static/figma/me/bitmap_1.png" mode="aspectFill" />
        <view class="profile-meta">
          <text class="name">{{ user.name }}</text>
          <text class="bio">{{ user.bio }}</text>
        </view>
        <text class="arrow">›</text>
      </view>

      <!-- 两张数据卡 -->
      <view class="stat-row pad">
        <view class="stat-card" @tap="goWallet">
          <view class="stat-text">
            <text class="stat-label">爱心值</text>
            <text class="stat-num">{{ user.love }}</text>
          </view>
          <image class="stat-heart" src="/static/img/3d/j1.png" mode="aspectFit" />
        </view>
        <view class="stat-card" @tap="goWeek">
          <view class="stat-text">
            <text class="stat-label">本周运动</text>
            <view class="stat-line"><text class="stat-num">67</text><text class="stat-unit">分钟</text></view>
          </view>
          <image class="stat-shoe" src="/static/img/3d/j2.png" mode="aspectFit" />
        </view>
      </view>

      <!-- 功能列表 -->
      <view class="menu pad">
        <view v-for="item in menu" :key="item.label" class="menu-row" @tap="item.action">
          <image class="menu-ico" :src="item.icon" mode="aspectFit" />
          <text class="menu-label">{{ item.label }}</text>
          <text v-if="item.extra" class="menu-extra">{{ item.extra }}</text>
          <text class="menu-arrow">›</text>
        </view>
      </view>

      <view class="switch-account pad" @tap="switchAccount">切换微信账号</view>
      <view class="bottom-space"></view>
    </view>
  </view>
</template>

<script>
import { user } from '@/common/data.js'

export default {
  name: 'me',
  data() {
    return {
      user,
      menu: [
        { label: '编辑个人资料', icon: '/static/figma/icon-user.svg', action: () => this.todo('编辑个人资料') },
        { label: '点餐记录', icon: '/static/figma/icon-calendar.svg', action: () => this.todo('点餐记录') },
        { label: '我喜欢的菜', icon: '/static/figma/icon-soup.svg', extra: '3 道', action: () => this.todo('我喜欢的菜') },
        { label: '我的歌单', icon: '/static/figma/icon-headphones.svg', action: () => this.todo('我的歌单') },
        { label: '运动周计划', icon: '/static/figma/icon-activity.svg', action: () => this.todo('运动周计划') }
      ]
    }
  },
  methods: {
    todo(t) { uni.showToast({ title: `${t}（待实现）`, icon: 'none' }) },
    goEdit() { this.todo('编辑个人资料') },
    goProfile() { this.todo('个人主页') },
    goWallet() { this.todo('爱心明细') },
    goWeek() { this.todo('运动周计划') },
    switchAccount() { uni.showToast({ title: '切换微信账号（待实现）', icon: 'none' }) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height: 100vh; background: transparent; position: relative; }
.scroll { display: block; width: 100%; box-sizing: border-box; }
.pad { padding-left: $gutter; padding-right: $gutter; }
.glass { background: rgba(255,255,255,.68); border: 1rpx solid rgba(255,255,255,.9); backdrop-filter: blur(19px) saturate(155%); }

.head { display: flex; align-items: center; justify-content: space-between; padding-top: 20rpx; }
.title { font-size: 40rpx; font-weight: 900; color: $ink; letter-spacing: -1rpx; }
.setting { width: 66rpx; height: 66rpx; border-radius: 50%; display: grid; place-items: center; }
.setting-ico { font-size: 34rpx; color: $ink; }

.profile { display: flex; align-items: center; gap: 26rpx; margin-top: 36rpx; }
.avatar { flex: none; width: 140rpx; height: 140rpx; border-radius: 50%; }
.profile-meta { flex: 1; min-width: 0; }
.name { display: block; font-size: 58rpx; font-weight: 900; color: $ink; letter-spacing: -2rpx; }
.bio { display: block; margin-top: 10rpx; font-size: 26rpx; color: $ink-soft; }
.arrow { font-size: 44rpx; color: $ink; font-weight: 300; }

.stat-row { display: flex; gap: 20rpx; margin-top: 42rpx; }
.stat-card { flex: 1; height: 220rpx; border-radius: 38rpx; background: rgba(255,255,255,.72); border: 1rpx solid rgba(255,255,255,.95); backdrop-filter: blur(18px); padding: 30rpx 26rpx; box-sizing: border-box; position: relative; overflow: hidden; }
.stat-text { position: relative; z-index: 2; }
.stat-label { display: block; font-size: 27rpx; font-weight: 700; color: $ink-soft; }
.stat-num { display: block; margin-top: 14rpx; font-size: 62rpx; font-weight: 900; color: $ink; font-family: Arial; line-height: 1; }
.stat-line { display: flex; align-items: baseline; gap: 6rpx; margin-top: 14rpx; }
.stat-unit { font-size: 23rpx; font-weight: 700; color: $ink; }
.stat-heart { position: absolute; right: 10rpx; bottom: 18rpx; width: 120rpx; height: 120rpx; z-index: 1; }
.stat-shoe { position: absolute; right: -14rpx; bottom: 6rpx; width: 148rpx; height: 148rpx; z-index: 1; }

.menu { margin-top: 34rpx; padding-top: 10rpx; padding-bottom: 10rpx; border-radius: 42rpx; background: rgba(255,255,255,.85); border: 1rpx solid rgba(255,255,255,.95); box-shadow: 0 10rpx 30rpx rgba(60,90,80,.05); }
.menu-row { display: flex; align-items: center; gap: 22rpx; height: 114rpx; padding: 0 28rpx; border-bottom: 1rpx solid rgba(26,21,33,.06); }
.menu-row:last-child { border-bottom: none; }
.menu-ico { flex: none; width: 42rpx; height: 42rpx; }
.menu-label { flex: 1; font-size: 30rpx; font-weight: 700; color: $ink; }
.menu-extra { font-size: 25rpx; color: $muted; }
.menu-arrow { font-size: 38rpx; color: $ink; font-weight: 300; }

.switch-account { margin-top: 40rpx; text-align: center; font-size: 28rpx; font-weight: 700; color: $ink; }
.bottom-space { height: 180rpx; }
</style>
