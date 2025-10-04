# Mind Pilot 快速开始指南 🚀

欢迎！这是一份帮助您快速发布 Mind Pilot 插件的完整指南。

## 📋 当前状态

✅ **已完成**:
- 项目结构创建完成
- TypeScript 配置正确
- 代码编译通过
- Vite 构建成功
- 所有必需文件已准备

⚠️ **待完成**:
- 创建插件图标 (icon.png)
- 在 Logseq 中测试插件
- 创建 GitHub 仓库
- 发布到 GitHub
- 提交到 Logseq 市场

## 🎯 接下来的步骤

### 第一步：创建插件图标 (必需)

您需要创建一个 128x128 像素的 PNG 图标文件。

**方案 A - 使用在线工具** (推荐):
1. 访问 https://www.canva.com/ 或 https://www.photopea.com/
2. 创建 128x128 像素的画布
3. 设计您的图标（建议：🧠 + 🚀 的组合，渐变紫色背景）
4. 导出为 PNG 格式
5. 保存为 `icon.png` 到 mind-pilot 文件夹根目录

**方案 B - 使用命令行工具**:
如果您安装了 ImageMagick：
```bash
cd mind-pilot
# 将 SVG 转为 PNG（我已经创建了一个 SVG 模板）
convert icon.png.svg -resize 128x128 icon.png
```

**方案 C - 使用临时占位符**:
```bash
cd mind-pilot
# 创建一个简单的占位符（仅用于测试）
echo "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==" | base64 -d > icon.png
```

### 第二步：本地测试插件

1. **在 Logseq 中加载插件**:
```bash
# 确保在 mind-pilot 目录
npm run dev
```

2. **在 Logseq 中**:
   - 打开 Logseq
   - 进入 `设置` → `插件` → `加载未打包的插件`
   - 选择 `mind-pilot` 文件夹
   - 查看工具栏是否出现 Mind Pilot 图标

3. **测试功能**:
   - 点击工具栏图标
   - 配置 API Key（在插件设置中）
   - 测试对话功能
   - 确保一切正常

### 第三步：使用发布脚本

我已经为您创建了自动化脚本：

```bash
cd mind-pilot

# 1. 检查发布准备情况
./check-release-ready.sh

# 2. 运行发布脚本（会引导您完成所有步骤）
chmod +x release.sh
./release.sh
```

### 第四步：手动发布步骤

如果您不想使用脚本，可以手动执行：

#### 4.1 初始化 Git
```bash
cd mind-pilot
git init
git add .
git commit -m "Initial commit: Mind Pilot v1.0.0"
```

#### 4.2 在 GitHub 创建仓库
1. 访问 https://github.com/new
2. 仓库名: `logseq-plugin-mind-pilot`
3. 描述: `AI-powered intelligent assistant for Logseq`
4. 公开仓库
5. 不初始化 README
6. 创建仓库

#### 4.3 推送代码
```bash
git remote add origin https://github.com/flysky1288/logseq-plugin-mind-pilot.git
git branch -M main
git push -u origin main
```

#### 4.4 创建 Release
```bash
# 创建 tag
git tag -a v1.0.0 -m "Release v1.0.0"
git push origin v1.0.0

# 创建发布包
zip -r logseq-plugin-mind-pilot-v1.0.0.zip dist/ manifest.json package.json icon.png README.md LICENSE
```

在 GitHub 上:
1. 进入仓库 → Releases → Create a new release
2. 选择 tag: v1.0.0
3. 标题: `v1.0.0 - Mind Pilot Initial Release`
4. 上传 `logseq-plugin-mind-pilot-v1.0.0.zip`
5. 发布

### 第五步：提交到 Logseq 市场

详细步骤请查看 [`MARKETPLACE_SUBMISSION.md`](./MARKETPLACE_SUBMISSION.md)

简要流程：
1. Fork https://github.com/logseq/marketplace
2. 修改 `packages.json` 添加您的插件
3. 创建 Pull Request
4. 等待审核（1-2周）

## 📚 相关文档

- [`RELEASE_GUIDE.md`](./RELEASE_GUIDE.md) - 完整的发布指南
- [`MARKETPLACE_SUBMISSION.md`](./MARKETPLACE_SUBMISSION.md) - 市场提交详细说明
- [`README.md`](./README.md) - 项目说明文档
- [`public/README.md`](./public/README.md) - 图标制作指南

## 🔧 工具脚本

我为您创建了以下实用脚本：

1. **`check-release-ready.sh`** - 检查发布准备情况
2. **`release.sh`** - 自动化发布流程

## ⚡ 快捷命令参考

```bash
# 开发模式
npm run dev

# 构建生产版本
npm run build

# 预览构建结果
npm run preview

# 检查准备情况
./check-release-ready.sh

# 执行发布
./release.sh
```

## ❓ 常见问题

### Q: 我没有设计经验，如何创建图标？
**A**: 使用 Canva 或 Photopea，选择一个模板，添加 emoji（🧠🚀），设置渐变背景即可。

### Q: 本地测试时插件无法加载？
**A**: 确保：
1. 运行了 `npm run build`
2. dist 文件夹存在
3. manifest.json 配置正确
4. icon.png 存在

### Q: GitHub 推送失败？
**A**: 检查：
1. 远程仓库 URL 是否正确
2. 是否有推送权限
3. 是否需要配置 SSH key 或 Personal Access Token

### Q: 市场审核需要注意什么？
**A**: 
1. 代码质量要好
2. README 清晰完整
3. 有实际功能，不是 demo
4. 遵守 Logseq 插件开发规范

## 🎉 完成检查清单

在提交前，确保：

- [ ] icon.png 已创建 (128x128)
- [ ] 在 Logseq 中测试通过
- [ ] Git 仓库已初始化
- [ ] 代码已推送到 GitHub
- [ ] GitHub Release 已创建
- [ ] 发布包已上传
- [ ] README 完整清晰
- [ ] 已提交到 Logseq 市场

## 💪 您已经准备好了！

所有的代码和配置都已经完成，您只需要：
1. 创建 icon.png
2. 在 Logseq 中测试
3. 推送到 GitHub
4. 创建 Release
5. 提交到市场

**加油！您的插件马上就能与世界分享了！** 🚀

---

需要帮助？查看详细文档或在 GitHub Issues 中提问。