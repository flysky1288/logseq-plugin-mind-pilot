import '@logseq/libs'
import { createRoot } from 'react-dom/client'
import App from './App'
import { settingsSchema } from './lib/settings'

function main() {
  console.log('Mind Pilot plugin loaded')

  // 注册设置
  logseq.useSettingsSchema(settingsSchema)

  // 注册工具栏图标
  logseq.App.registerUIItem('toolbar', {
    key: 'mind-pilot',
    template: `
      <a data-on-click="openMindPilot" class="button">
        <i class="ti ti-brain"></i>
      </a>
    `
  })

  // 打开主界面
  logseq.provideModel({
    openMindPilot() {
      logseq.showMainUI()
    }
  })

  // 创建主 UI
  const root = document.getElementById('app')
  if (root) {
    createRoot(root).render(<App />)
  }
}

logseq.ready(main).catch(console.error)
