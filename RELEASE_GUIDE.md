# Mind Pilot 插件发布完整指南

## 📋 发布前检查清单

### 1. 必需文件检查
- [x] `package.json` - 项目配置
- [x] `manifest.json` - Logseq 插件元数据
- [x] `README.md` - 项目说明
- [x] `LICENSE` - MIT 许可证
- [x] `.gitignore` - Git 忽略规则
- [ ] `icon.png` - 插件图标 (128x128)
- [ ] `screenshot.png` - 截图（推荐）

### 2. 代码完整性
- [x] TypeScript 编译通过
- [x] Vite 构建成功
- [ ] 本地测试通过

## 🚀 发布步骤

### 步骤 1: 准备图标文件

**重要**: 您需要创建 `icon.png` 文件（128x128 像素）

**临时方案**：
```bash
# 如果您有 ImageMagick，可以将 SVG 转换为 PNG
convert icon.png.svg -resize 128x128 icon.png

# 或者使用在线工具：
# 1. 访问 https://www.photopea.com/ 或 https://www.canva.com/
# 2. 创建 128x128 的图标
# 3. 保存为 icon.png
```

**图标建议**：
- 简洁明了
- 使用 🧠🚀 或 🤖💭 等 emoji 组合
- 渐变紫色/蓝色背景
- 白色前景图标

### 步骤 2: 测试本地开发

```bash
cd mind-pilot

# 安装依赖（如果还没安装）
npm install

# 开发模式测试
npm run dev

# 在 Logseq 中加载插件：
# 1. 打开 Logseq
# 2. 进入设置 → 插件 → 加载未打包的插件
# 3. 选择 mind-pilot 文件夹
# 4. 测试所有功能
```

### 步骤 3: 构建生产版本

```bash
# 清理之前的构建
rm -rf dist

# 构建
npm run build

# 检查构建输出
ls -la dist/
```

### 步骤 4: 初始化 Git 仓库

```bash
cd mind-pilot

# 初始化 Git
git init

# 添加所有文件
git add .

# 首次提交
git commit -m "Initial commit: Mind Pilot v1.0.0"
```

### 步骤 5: 创建 GitHub 仓库

**在 GitHub 上操作**:
1. 访问 https://github.com/new
2. 仓库名称: `logseq-plugin-mind-pilot`
3. 描述: `AI-powered intelligent assistant for Logseq with Gemini 2.5 and GPT-4.1`
4. 公开仓库 (Public)
5. 不要初始化 README（我们已经有了）
6. 点击 "Create repository"

**本地关联并推送**:
```bash
# 添加远程仓库
git remote add origin https://github.com/flysky1288/logseq-plugin-mind-pilot.git

# 推送到 GitHub
git branch -M main
git push -u origin main
```

### 步骤 6: 创建 GitHub Release

```bash
# 创建 tag
git tag -a v1.0.0 -m "Release v1.0.0: Initial release"
git push origin v1.0.0
```

**在 GitHub 上操作**:
1. 进入仓库页面
2. 点击 "Releases" → "Create a new release"
3. 选择 tag: `v1.0.0`
4. Release 标题: `v1.0.0 - Mind Pilot Initial Release`
5. 描述内容：

```markdown
# Mind Pilot v1.0.0 🚀

## ✨ 特性

- 🤖 支持最新 AI 模型
  - Google Gemini 2.5 Flash
  - Google Gemini 2.5 Pro
  - OpenAI GPT-4.1
  - OpenAI GPT-4o
  - OpenRouter 多模型支持

- 💡 智能功能
  - 上下文感知对话
  - 文档智能分析
  - 自动笔记整理

- 🎨 用户友好
  - 简洁现代界面
  - 多语言支持（中文/英文）

## 📦 安装

### 从 Logseq 市场安装
即将上线到 Logseq 市场

### 手动安装
1. 下载下方的 `logseq-plugin-mind-pilot.zip`
2. 解压到 Logseq 插件目录
3. 在 Logseq 中启用插件

## ⚙️ 配置

在插件设置中配置您的 API Keys：
- Gemini API Key
- OpenAI API Key
- OpenRouter API Key（可选）
```

6. 上传文件：将构建好的 `dist` 文件夹打包为 `logseq-plugin-mind-pilot.zip`

```bash
# 创建发布包
cd mind-pilot
zip -r logseq-plugin-mind-pilot.zip dist/ manifest.json package.json icon.png README.md LICENSE
```

7. 点击 "Publish release"

### 步骤 7: 提交到 Logseq 市场

**准备材料**:
1. 仓库 URL: `https://github.com/flysky1288/logseq-plugin-mind-pilot`
2. 插件描述（中英文）
3. 截图（推荐）
4. Release tag: `v1.0.0`

**提交流程**:
1. Fork https://github.com/logseq/marketplace
2. 在 `packages.json` 中添加您的插件信息：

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

3. 创建 Pull Request
4. 等待 Logseq 团队审核

## ✅ 发布后验证

### 在 Logseq 中测试
1. 从 Release 下载插件包
2. 手动安装测试
3. 验证所有功能正常

### GitHub 检查
- [x] 代码已推送
- [x] Release 已创建
- [x] README 清晰完整
- [x] 许可证正确

### 市场申请
- [ ] PR 已提交
- [ ] 审核通过
- [ ] 插件上线

## 📝 后续维护

### 版本更新流程
1. 修改代码
2. 更新版本号（`package.json` 和 `manifest.json`）
3. 更新 `README.md` 的更新日志
4. 提交代码
5. 创建新的 tag 和 release
6. 更新市场信息

### 问题处理
- 在 GitHub Issues 中回复用户问题
- 及时修复 bug
- 收集功能建议

## 🆘 常见问题

### Q: 如何创建图标？
A: 可以使用在线工具如 Canva、Photopea，或者使用 emoji 作为临时图标。

### Q: Release 文件包含什么？
A: 主要包含 `dist/` 文件夹、`manifest.json`、`package.json`、图标和说明文件。

### Q: 市场审核需要多久？
A: 通常 1-2 周，取决于 Logseq 团队的工作量。

### Q: 如何更新插件？
A: 修改代码后，更新版本号，重新构建，创建新的 Release 即可。

## 📞 需要帮助？

- GitHub Issues: https://github.com/flysky1288/logseq-plugin-mind-pilot/issues
- Logseq 论坛: https://discuss.logseq.com/

---

**祝发布顺利！** 🎉