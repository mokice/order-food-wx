import { createSSRApp } from 'vue'
import App from './App.vue'
import { asset } from './common/config'

export function createApp() {
  const app = createSSRApp(App)
  app.config.globalProperties.$asset = asset
  return { app }
}
