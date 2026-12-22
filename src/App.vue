<script>
export default {
  onLaunch() {
    // 小程序启动：演示数据仅保存在内存，不接线上接口
  }
}
</script>

<style>
/* 全局字体与背景 */
page {
  font-family: -apple-system, BlinkMacSystemFont, "PingFang SC", "Microsoft YaHei", sans-serif;
  color: #191B20;
  background: #FCFCF8;
}

/* 原生 tabBar 磨砂玻璃背景（H5 生效） */
.uni-tabbar {
  background: rgba(255,253,248,.62) !important;
  backdrop-filter: blur(24px) saturate(160%);
  -webkit-backdrop-filter: blur(24px) saturate(160%);
  border-top: 1rpx solid rgba(255,255,255,.7) !important;
}
.uni-tabbar__bd { background: transparent !important; }
.uni-tabbar__item { z-index: 1; position: relative; }
</style>
