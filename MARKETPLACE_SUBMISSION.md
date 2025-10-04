# Logseq 市场提交信息

## 插件基本信息

```json
{
  "id": "logseq-plugin-mind-pilot",
  "title": "Mind Pilot - AI智能助手",
  "description": "支持最新 Gemini 2.5 Flash/Pro 和 OpenAI GPT-4.1/GPT-4o 模型的智能 AI 助手",
  "author": "flysky1288",
  "repo": "flysky1288/logseq-plugin-mind-pilot",
  "icon": "./icon.png",
  "effect": true
}
```

## 提交到 Logseq Marketplace 的步骤

### 1. Fork Marketplace 仓库
访问并 Fork: https://github.com/logseq/marketplace

### 2. 克隆到本地
```bash
git clone https://github.com/YOUR_USERNAME/marketplace.git
cd marketplace
```

### 3. 修改 packages.json
在 `packages.json` 文件中添加您的插件信息。找到合适的位置（按字母顺序）插入：

```json
{
  "id": "logseq-plugin-mind-pilot",
  "title": "Mind Pilot - AI智能助手",
  "description": "支持最新 Gemini 2.5 Flash/Pro 和 OpenAI GPT-4.1/GPT-4o 模型的智能 AI 助手。提供上下文感知对话、文档智能分析、自动笔记整理等功能。",
  "author": "flysky1288",
  "repo": "flysky1288/logseq-plugin-mind-pilot",
  "icon": "./icon.png",
  "effect": true,
  "theme": false
}
```

### 4. 提交更改
```bash
git add packages.json
git commit -m "Add Mind Pilot plugin"
git push origin main
```

### 5. 创建 Pull Request
1. 访问您 fork 的仓库
2. 点击 "Pull Request"
3. 创建从您的仓库到 logseq/marketplace 的 PR
4. 标题: `Add Mind Pilot - AI智能助手`
5. 描述:

```markdown
## 插件信息

- **名称**: Mind Pilot - AI智能助手
- **作者**: flysky1288
- **仓库**: https://github.com/flysky1288/logseq-plugin-mind-pilot
- **版本**: 1.0.0

## 功能特性

- 🤖 支持最新 AI 模型
  - Google Gemini 2.5 Flash/Pro
  - OpenAI GPT-4.1/GPT-4o
  - OpenRouter 多模型支持

- 💡 智能功能
  - 上下文感知对话
  - 文档智能分析
  - 自动笔记整理
  - 知识图谱增强

- 🎨 用户友好
  - 简洁现代的界面
  - 快捷键支持
  - 多语言支持（中文/英文）

## 测试说明

已在以下环境测试:
- macOS Sequoia
- Logseq 最新版本

## 截图

[如果有截图，在这里添加]

## 许可证

MIT License

## 其他说明

这是一个全新的插件，旨在为 Logseq 用户提供强大的 AI 辅助功能。
```

### 6. 等待审核
- Logseq 团队会审核您的 PR
- 通常需要 1-2 周
- 可能会有修改建议
- 审核通过后会合并到主仓库

### 7. 发布后
- 插件会出现在 Logseq 市场
- 用户可以直接在 Logseq 中搜索安装

## 注意事项

1. **仓库要求**:
   - 必须是公开仓库
   - 需要有 Release
   - manifest.json 配置正确

2. **版本管理**:
   - 遵循语义化版本 (Semantic Versioning)
   - 每次更新需要创建新的 Release
   - 更新 manifest.json 中的版本号

3. **文档完整性**:
   - README.md 清晰完整
   - 包含安装和使用说明
   - 最好有截图展示

4. **代码质量**:
   - 代码规范
   - 无明显 bug
   - 性能良好

## 更新插件

当您需要更新插件时：

1. 更新代码
2. 修改版本号（package.json 和 manifest.json）
3. 创建新的 Git tag 和 Release
4. Marketplace 会自动同步更新

## 常见问题

### Q: 提交后多久能看到？
A: 通常 1-2 周，取决于审核队列

### Q: 如何撤回提交？
A: 关闭 Pull Request 即可

### Q: 可以修改已提交的信息吗？
A: 可以，在 PR 合并前可以继续推送更新

### Q: 审核被拒怎么办？
A: 根据反馈修改后重新提交

## 联系方式

如有问题，可以：
- GitHub Issues: https://github.com/flysky1288/logseq-plugin-mind-pilot/issues
- Logseq Discord: https://discord.gg/logseq

---

**准备好了吗？开始提交吧！** 🚀