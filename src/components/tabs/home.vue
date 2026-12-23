<template>
  <view class="page">
    <chef-menu v-if="role === 'chef'" @switch-role="switchRole" />
    <block v-else>
    <!-- 正文第一项：switch 无上边距，与微信胶囊同一行 -->
    <view class="switch glass">
      <view class="seg" :class="{ on: role === 'diner' }" @tap="switchRole('diner')">我要点餐</view>
      <view class="seg" :class="{ on: role === 'chef' }" @tap="switchRole('chef')">设计菜单</view>
    </view>

    <view class="scroll">
      <!-- 欢迎标题 -->
      <view class="welcome pad">
        <view class="welcome-row">
          <view class="title-wrap">
            <text class="welcome-title">今天吃点啥<text class="q">?</text></text>
            <image class="doodle" :src="$asset('doodle-title.svg')" mode="aspectFit" />
          </view>
          <view class="balance glass" @tap="goWallet">
            <image class="heart-icon" :src="$asset('j1.png')" />
            <text class="balance-num">{{ user.love }}</text>
            <text class="balance-arrow">›</text>
          </view>
        </view>
        <view class="date" @tap="changeDate">
          <image class="date-ico" :src="$asset('icon-calendar.svg')" mode="aspectFit" />
          <text class="date-text">{{ dateLabel }}</text>
          <image class="date-arrow" :src="$asset('icon-chevron-down.svg')" mode="aspectFit" />
        </view>
      </view>

      <!-- 空态：本周尚未发布菜单，邀请去设计 -->
      <view v-if="menuEmpty" class="empty-state pad">
        <view class="empty-art">
          <image class="empty-star-l" src="/static/icon-star-orange.svg" mode="aspectFit" />
          <image class="empty-star-r" src="/static/icon-star-purple.svg" mode="aspectFit" />
          <image class="empty-mascot" src="/static/rice-empty.png" mode="aspectFit" />
        </view>
        <text class="empty-title">这一餐还没有安排菜单</text>
        <text class="empty-sub"><br />马上来设计一份专属菜单吧</text>
        <view class="empty-cta" @tap="goDesign">
          <image class="empty-cta-ico" src="/static/icon-pencil.svg" mode="aspectFit" />
          <text>去设计菜单</text>
          <text class="empty-cta-arrow">↗</text>
        </view>
      </view>

      <block v-else>
      <!-- 主厨推荐大图 -->
      <view class="hero-wrap pad">
        <view class="hero" @tap="goDish(hero.id)">
          <image class="hero-img" :src="hero.img" mode="aspectFill" />
          <view class="hero-shade"></view>
          <view class="hand-note-wrap">
            <text class="hand-note">多加了颗蛋</text>
            <image class="hand-arrow" :src="$asset('arrow-hand.svg')" mode="aspectFit" />
          </view>
          <view class="hero-caption">
            <text class="hero-name">{{ hero.name }}</text>
            <view class="hero-love">
              <image class="heart-icon" :src="$asset('j1.png')" />
              <text>{{ hero.love }}</text>
              <text class="hero-unit"> / 份</text>
            </view>
          </view>
        </view>
        <!-- 贴纸漂浮在图片上方，探出左边缘 -->
        <view class="sticker">
          <image class="sticker-star" :src="$asset('doodle-star.svg')" mode="aspectFit" />
          <text>主厨推荐</text>
        </view>
        <view class="hero-add" @tap="addToBasket(hero.id)"><text class="plus">+</text></view>
      </view>

      <!-- 这餐有啥 + 搜索（同一行） -->
      <view class="section pad">
        <text class="section-title">这餐有啥</text>
        <view class="search glass" @tap="goSearch">
          <image class="search-ico" :src="$asset('icon-search.svg')" mode="aspectFit" />
          <text class="search-ph">搜菜名、食材</text>
        </view>
      </view>

      <!-- 分类 chips -->
      <scroll-view scroll-x class="chips">
        <view v-for="(c,i) in cats" :key="c" class="chip" :class="{on:catIndex===i}" @tap="setCat(i)">{{ c }}</view>
      </scroll-view>

      <!-- 双列菜品网格 -->
      <view class="food-grid pad">
        <view v-for="food in filteredFoods" :key="food.id" class="tile" @tap="goDish(food.id)">
          <view class="tile-img-wrap">
            <image class="tile-img" :src="food.img" mode="aspectFill" />
          </view>
          <view class="tile-meta">
            <text class="tile-name">{{ food.name }}</text>
            <view class="tile-bottom">
              <view class="tile-love">
                <image class="heart-icon-sm" :src="$asset('j1.png')"  style="margin-right: 5rpx;"/>
                <text style="line-height: 33rpx;">{{ food.love }}</text>
              </view>
              <view class="tile-add" @tap.stop="addToBasket(food.id)"><text class="plus">+</text></view>
            </view>
          </view>
        </view>
        <view v-if="filteredFoods.length===0" class="empty">这餐还没有安排</view>
      </view>
      <view class="bottom-space"></view>
      </block>
    </view>

    <!-- 餐篮悬浮条：点 + 加入餐篮后弹出，点去确认才进确认点餐页 -->
    <view v-if="basket.length" class="basket-dock">
      <view class="basket-bar">
        <view class="basket-info" @tap="goCart">
          <image class="basket-ico" :src="$asset('icon-soup.svg')" mode="aspectFit" />
          <text class="basket-count">{{ basket.length }} 份</text>
          <image class="heart-icon" :src="$asset('j1.png')" />
          <text class="basket-love">{{ basketLove }}</text>
        </view>
        <view class="basket-go" @tap="goCart"><text>去确认</text><text class="go-arrow">→</text></view>
      </view>
    </view>

    <!-- 选择用餐时间弹框 -->
    <view v-if="showDatePicker" class="picker-mask" @tap="closePicker">
      <view class="picker-sheet" @tap.stop>
        <view class="picker-title">选择用餐时间</view>
        <view class="day-row">
          <view v-for="(d,i) in dayOptions" :key="d.date" class="day-cell" :class="{on:pickedDay===i}" @tap="pickedDay=i">
            <text class="day-w">{{ d.w }}</text><text class="day-n">{{ d.date }}</text>
          </view>
        </view>
        <view class="meal-row">
          <view v-for="(m,i) in meals" :key="m" class="meal-chip" :class="{on:pickedMeal===i}" @tap="pickedMeal=i">{{ m }}</view>
        </view>
        <view class="picker-ok" @tap="confirmDate">选好了</view>
      </view>
    </view>
    </block>
  </view>
</template>

<script>
import { foods, cats, user, dateLabel, currentMenu, meals } from '@/common/data.js'
import ChefMenu from './chef-menu.vue'

export default {
  name: 'home',
  components: { ChefMenu },
  data() {
    return {
      role: 'diner', catIndex: 0, menuEmpty: false,
      user, dateLabel, cats, meals, foods, currentMenu, basket: [],
      showDatePicker: false, pickedDay: 3, pickedMeal: 2,
      dayOptions: [
        { w:'一',date:15 },{ w:'二',date:16 },{ w:'三',date:17 },{ w:'四',date:18 },
        { w:'五',date:19 },{ w:'六',date:20 },{ w:'日',date:21 }
      ]
    }
  },
  created() {
    this.menuEmpty = uni.getStorageSync('menu_empty') === true
  },
  computed: {
    basketLove() { return this.basket.reduce((s, id) => { const f = this.foods.find(x => x.id === id); return s + (f ? f.love : 0) }, 0) },
    hero() { return this.foods.find(f=>f.id===0) || this.foods[0] },
    filteredFoods() {
      let list = this.currentMenu.slice(1).map(id=>this.foods.find(f=>f.id===id)).filter(Boolean)
      if (this.catIndex>0) {
        if (this.catIndex===6) list=list.filter(f=>[0,3,6].includes(f.id))
        else list=list.filter(f=>f.cat===this.catIndex)
      }
      return list
    }
  },
  methods: {
    switchRole(r){ this.role=r; if (r === 'diner') this.menuEmpty = uni.getStorageSync('menu_empty') === true; this.$emit('role-change', r) },
    goDesign(){ this.switchRole('chef') },
    setCat(i){ this.catIndex=i },
    changeDate(){ this.pickedDay=3; this.pickedMeal=2; this.showDatePicker=true },
    closePicker(){ this.showDatePicker=false },
    confirmDate(){ const d=this.dayOptions[this.pickedDay]; this.dateLabel=`6 月 ${d.date} 日　周${d.w} · ${this.meals[this.pickedMeal]}`; this.showDatePicker=false },
    goDish(id){ uni.navigateTo({url:`/pages/dish/dish?id=${id}`}) },
    goSearch(){ uni.navigateTo({url:'/pages/search/search'}) },
    goWallet(){ uni.navigateTo({url:'/pages/wallet/wallet'}) },
    addToBasket(id){ this.basket.push(id) },
    goCart(){ uni.navigateTo({url:'/pages/cart/cart'}) }
  }
}
</script>

<style lang="scss">
@import '../../uni.scss';
.page { min-height:100vh; background:transparent; position:relative; }
.scroll { display:block; width:100%; box-sizing:border-box; }
.pad { padding-left:$gutter; padding-right:$gutter; }
.glass { background:rgba(255,255,255,.68); border:1rpx solid rgba(255,255,255,.9); backdrop-filter:blur(19px) saturate(155%); }

.switch { display:inline-flex; margin-left:$gutter; padding:6rpx; border-radius:$r-pill; }
.welcome { padding-top:24rpx; }
.seg { padding:14rpx 34rpx; font-size:26rpx; font-weight:700; color:$ink-soft; border-radius:$r-pill; white-space:nowrap; }
.seg.on { background:$ink; color:$white; }

.welcome-row { display:flex; align-items:center; justify-content:space-between; }
.title-wrap { display:flex; align-items:center; }
.welcome-title { font-size:$fs-display; font-weight:900; letter-spacing:-2rpx; color:$ink; transform:skewX(-6deg); }
.q { font-family:Arial; font-size:70rpx; margin-left:4rpx; }
.doodle { width:56rpx; height:52rpx; margin-left:9rpx; }
.balance { transform: rotate(3deg); display:flex; align-items:center; gap:8rpx; height:66rpx; padding:0 22rpx; border-radius:$r-pill; }
.heart-icon { width:42rpx; height:42rpx; }
.balance-num { font-size:34rpx; font-weight:800; color:$ink; font-family:Arial; }
.balance-arrow { font-size:34rpx; color:$muted; }
.date { display:flex; align-items:center; gap:8rpx; margin-top:6rpx; margin-bottom:26rpx; height:34rpx; }
.date-ico { width:30rpx; height:30rpx; }
.date-text { font-size:23rpx; color:$ink-soft; }
.date-arrow { width:26rpx; height:26rpx; }

.hero-wrap { position:relative; margin-bottom:16rpx; }
.hero { position:relative; height:415rpx; border-radius:38rpx 96rpx 38rpx 38rpx; overflow:hidden; box-shadow:0 16rpx 36rpx rgba(91,53,36,.14); }
.hero-img { width:100%; height:100%; }
.hero-shade { position:absolute; inset:0; background:linear-gradient(10deg, rgba(20,14,11,.72), transparent 56%); }
.sticker { position:absolute; top:32rpx; left:11rpx; z-index:5; display:flex; align-items:center; gap:6rpx; background:$lime; color:$ink; padding:12rpx 20rpx; border-radius:14rpx; font-size:31rpx; font-weight:800; transform:rotate(-7deg); box-shadow:0 6rpx 16rpx rgba(0,0,0,.14); }
.sticker-star { width:30rpx; height:30rpx; }
.hand-note-wrap { position:absolute; top:30rpx; right:20rpx; }
.hand-note { display:block; color:$white; font-size:36rpx; font-weight:700; font-family:'Kaiti SC',KaiTi,cursive; transform:rotate(8deg); text-shadow:0 2rpx 8rpx rgba(0,0,0,.3); text-align:right; }
.hand-arrow { display:block; width:104rpx; height:64rpx; margin:0 0 0 60rpx; }
.hero-caption { position:absolute; left:40rpx; bottom:36rpx; color:$white; }
.hero-name { display:block; font-size:56rpx; font-weight:900; letter-spacing:-2rpx; }
.hero-love { display:flex; align-items:center; gap:6rpx; margin-top:8rpx; font-size:35rpx;font-weight: 800; }
.hero-unit { font-size:22rpx; opacity:.9; }
.hero-add { position:absolute; right:54rpx; bottom:36rpx; width:96rpx; height:96rpx; border-radius:50%; background:$lime; color:$ink; display:flex; align-items:center; justify-content:center; box-shadow:0 10rpx 24rpx rgba(0,0,0,.18); }
/* 加号用伪元素绘制，避免字体基线导致的偏移 */
.plus { position:relative; display:block; font-size:0; }
.plus::before, .plus::after { content:''; position:absolute; background:currentColor; border-radius:2rpx; }
.plus::before { top:50%; left:0; width:100%; height:4rpx; transform:translateY(-50%); }
.plus::after { left:50%; top:0; width:4rpx; height:100%; transform:translateX(-50%); }
.hero-add .plus { width:32rpx; height:32rpx; }

.section { display:flex; align-items:center; justify-content:space-between; margin-top:28rpx; }
.section-title { font-size:38rpx; font-weight:800; color:$ink; }
.search { display:flex; align-items:center; gap:10rpx; height:68rpx; padding:0 24rpx; border-radius:$r-pill; background:rgba(26,21,33,.06); border:1rpx solid rgba(255,255,255,.9); }
.search-ico { width:32rpx; height:32rpx; }
.search-ph { font-size:24rpx; color:$ink-soft; }

.chips { display:flex; white-space:nowrap; padding:22rpx $gutter 16rpx; }
.chip { display:inline-block; flex:none; padding:14rpx 28rpx; margin-right:16rpx; border-radius:$r-pill; background:rgba(26,21,33,.06); color:#54565e; font-size:26rpx; font-weight:600; }
.chip.on { background:$ink; color:$white; }

.food-grid { display:flex; flex-wrap:wrap; gap:32rpx 24rpx; margin-top:8rpx; }
.tile { width:calc(50% - 20rpx); }
.tile-img { width:100%; height:246rpx; border-radius:26rpx 54rpx 26rpx 26rpx; }
.tile-meta { display:block; margin-top:12rpx; }
.tile-name-love { flex:1; min-width:0; }
.tile-name { margin-bottom: 12rpx;display:block; font-size:29rpx; font-weight:700; color:$ink; letter-spacing:-1rpx; }
.tile-bottom { display:flex; align-items:center; justify-content:space-between; }
.tile-love { display:flex; align-items:center; gap:2rpx; font-size:33rpx; font-weight:700; color:$ink; font-family:Arial; }
.heart-icon-sm { width:40rpx; height:44rpx; }
.tile-add { flex:none; width:62rpx; height:62rpx; border-radius:50%; background:$lime; color:$ink; display:flex; align-items:center; justify-content:center; margin-left:8rpx; }
.tile-add .plus { width:20rpx; height:20rpx; }
.empty { width:100%; text-align:center; color:$muted; padding:80rpx 0; font-size:26rpx; }

/* 空态：邀请设计菜单 */
.empty-state { padding-top: 96rpx; padding-bottom: 60rpx; display: flex; flex-direction: column; align-items: center; }
.empty-art { position: relative; display: flex; justify-content: center; width: 100%; height: 460rpx; }
.empty-mascot { width: 440rpx; height: 440rpx; }
.empty-star-l { position: absolute; left: 20rpx; top: 60rpx; width: 64rpx; height: 64rpx; transform: rotate(20deg); }
.empty-star-r { position: absolute; right: 20rpx; top: 300rpx; width: 72rpx; height: 72rpx; }
.empty-title { margin-top: 40rpx; font-size: 46rpx; font-weight: 900; color: $ink; letter-spacing: -1rpx; }
.empty-sub { margin-top: 20rpx; text-align: center; font-size: 27rpx; line-height: 1.7; color: $ink-soft; }
.empty-cta { display: flex; align-items: center; justify-content: center; gap: 12rpx; margin-top: 56rpx; height: 100rpx; padding: 0 48rpx; border-radius: $r-pill; background: $lime; color: $ink; font-size: 31rpx; font-weight: 800; box-shadow: 0 12rpx 30rpx rgba(140,180,50,.28); }
.empty-cta-ico { width: 34rpx; height: 34rpx; }
.empty-cta-arrow { font-size: 34rpx; font-weight: 900; line-height: 1; }

.bottom-space { height:180rpx; }

.picker-mask { position:fixed; inset:0; z-index:1000; background:rgba(28,32,30,.42); display:flex; align-items:flex-end; }
.picker-sheet { width:100%; background:#fff; border-radius:34rpx 34rpx 0 0; padding:40rpx 38rpx calc(44rpx + env(safe-area-inset-bottom)); }
.picker-title { font-size:34rpx; font-weight:800; color:$ink; margin-bottom:36rpx; }
.day-row { display:flex; justify-content:space-between; margin-bottom:32rpx; }
.day-cell { width:84rpx; height:116rpx; border-radius:60rpx; display:flex; flex-direction:column; align-items:center; justify-content:center; }
.day-cell.on { background:$ink; }
.day-w { font-size:24rpx; color:$ink-soft; }
.day-n { font-size:30rpx; font-weight:800; color:$ink; font-family:Arial; }
.day-cell.on .day-w, .day-cell.on .day-n { color:#fff; }
.meal-row { display:flex; gap:20rpx; margin-bottom:36rpx; }
.meal-chip { flex:1; height:80rpx; border-radius:$r-pill; display:grid; place-items:center; background:#F3F2EE; color:$ink-soft; font-size:27rpx; font-weight:700; }
.meal-chip.on { background:$ink; color:#fff; }
.picker-ok { height:92rpx; border-radius:$r-pill; display:grid; place-items:center; background:$lime; color:$ink; font-size:31rpx; font-weight:800; }

/* 餐篮悬浮条 */
.basket-dock { position:fixed; left:0; right:0; bottom:calc(136rpx + env(safe-area-inset-bottom)); z-index:60; padding:0 $gutter; }
.basket-bar { display:flex; align-items:center; justify-content:space-between; height:112rpx; padding:0 14rpx 0 30rpx; border-radius:$r-pill; background:#1D2024; box-shadow:0 14rpx 34rpx rgba(0,0,0,.28); }
.basket-info { display:flex; align-items:center; gap:12rpx; }
.basket-ico { width:40rpx; height:40rpx; }
.basket-count { font-size:29rpx; font-weight:800; color:#fff; }
.basket-info .heart-icon { width:36rpx; height:36rpx; margin-left:8rpx; }
.basket-love { font-size:33rpx; font-weight:800; color:#fff; font-family:Arial; }
.basket-go { display:flex; align-items:center; gap:6rpx; height:84rpx; padding:0 28rpx; border-radius:$r-pill; background:$lime; color:$ink; font-size:29rpx; font-weight:800; }
.go-arrow { font-size:22rpx; line-height:1; }
</style>
