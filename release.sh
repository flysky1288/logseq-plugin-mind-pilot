#!/bin/bash

# Mind Pilot 快速发布脚本
# 这个脚本会帮助您完成发布的主要步骤

set -e  # 遇到错误立即退出

echo "======================================"
echo "  Mind Pilot 快速发布向导"
echo "======================================"
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 步骤 1: 检查图标
echo -e "${BLUE}步骤 1/7: 检查图标文件${NC}"
if [ ! -f "icon.png" ]; then
    echo -e "${YELLOW}⚠ icon.png 不存在${NC}"
    echo "请按照以下方式创建 icon.png:"
    echo "  1. 访问 https://www.canva.com/ 或 https://www.photopea.com/"
    echo "  2. 创建 128x128 像素的图标"
    echo "  3. 保存为 icon.png 到当前目录"
    echo ""
    read -p "已创建 icon.png 吗? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${RED}请先创建 icon.png 后再继续${NC}"
        exit 1
    fi
fi
echo -e "${GREEN}✓ 图标文件检查完成${NC}"
echo ""

# 步骤 2: 清理并重新构建
echo -e "${BLUE}步骤 2/7: 清理并重新构建${NC}"
rm -rf dist
npm run build
echo -e "${GREEN}✓ 构建完成${NC}"
echo ""

# 步骤 3: 初始化 Git（如果尚未初始化）
echo -e "${BLUE}步骤 3/7: 初始化 Git 仓库${NC}"
if [ ! -d ".git" ]; then
    git init
    echo -e "${GREEN}✓ Git 仓库已初始化${NC}"
else
    echo -e "${GREEN}✓ Git 仓库已存在${NC}"
fi
echo ""

# 步骤 4: 添加所有文件并提交
echo -e "${BLUE}步骤 4/7: 提交代码${NC}"
git add .
git commit -m "Release v1.0.0: Initial release of Mind Pilot" || echo "没有新的更改需要提交"
echo -e "${GREEN}✓ 代码已提交${NC}"
echo ""

# 步骤 5: 设置远程仓库
echo -e "${BLUE}步骤 5/7: 配置 GitHub 远程仓库${NC}"
if ! git remote | grep -q "origin"; then
    echo "请输入您的 GitHub 仓库 URL:"
    echo "格式: https://github.com/flysky1288/logseq-plugin-mind-pilot.git"
    read -p "GitHub URL: " github_url
    git remote add origin "$github_url"
    echo -e "${GREEN}✓ 远程仓库已配置${NC}"
else
    origin_url=$(git remote get-url origin)
    echo -e "${GREEN}✓ 远程仓库已存在: ${origin_url}${NC}"
fi
echo ""

# 步骤 6: 推送到 GitHub
echo -e "${BLUE}步骤 6/7: 推送到 GitHub${NC}"
echo "即将推送代码到 GitHub..."
read -p "继续? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    git branch -M main
    git push -u origin main --force
    echo -e "${GREEN}✓ 代码已推送到 GitHub${NC}"
else
    echo -e "${YELLOW}跳过推送步骤${NC}"
fi
echo ""

# 步骤 7: 创建发布包
echo -e "${BLUE}步骤 7/7: 创建发布包${NC}"
RELEASE_NAME="logseq-plugin-mind-pilot-v1.0.0.zip"
if [ -f "$RELEASE_NAME" ]; then
    rm "$RELEASE_NAME"
fi

# 创建临时目录
TMP_DIR="tmp_release"
rm -rf "$TMP_DIR"
mkdir -p "$TMP_DIR"

# 复制必要文件
cp -r dist "$TMP_DIR/"
cp manifest.json "$TMP_DIR/"
cp package.json "$TMP_DIR/"
cp icon.png "$TMP_DIR/" 2>/dev/null || echo "警告: icon.png 不存在"
cp README.md "$TMP_DIR/"
cp LICENSE "$TMP_DIR/"

# 创建 zip 文件
cd "$TMP_DIR"
zip -r "../$RELEASE_NAME" ./*
cd ..
rm -rf "$TMP_DIR"

echo -e "${GREEN}✓ 发布包已创建: ${RELEASE_NAME}${NC}"
echo ""

# 完成
echo "======================================"
echo -e "${GREEN}  🎉 发布准备完成！${NC}"
echo "======================================"
echo ""
echo "下一步操作:"
echo ""
echo "1. 在 GitHub 上创建 Release:"
echo "   - 访问: https://github.com/flysky1288/logseq-plugin-mind-pilot/releases/new"
echo "   - Tag: v1.0.0"
echo "   - 标题: v1.0.0 - Mind Pilot Initial Release"
echo "   - 上传文件: $RELEASE_NAME"
echo ""
echo "2. 提交到 Logseq 市场:"
echo "   - Fork: https://github.com/logseq/marketplace"
echo "   - 在 packages.json 添加插件信息"
echo "   - 创建 Pull Request"
echo ""
echo "详细步骤请查看: RELEASE_GUIDE.md"
echo ""