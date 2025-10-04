#!/bin/bash

echo "======================================"
echo "  Mind Pilot 发布准备检查"
echo "======================================"
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查计数
checks_passed=0
checks_failed=0

# 检查函数
check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} $2"
        ((checks_passed++))
        return 0
    else
        echo -e "${RED}✗${NC} $2 - 文件不存在: $1"
        ((checks_failed++))
        return 1
    fi
}

check_dir() {
    if [ -d "$1" ]; then
        echo -e "${GREEN}✓${NC} $2"
        ((checks_passed++))
        return 0
    else
        echo -e "${RED}✗${NC} $2 - 目录不存在: $1"
        ((checks_failed++))
        return 1
    fi
}

echo "1. 检查必需文件..."
echo "-----------------------------------"
check_file "package.json" "package.json"
check_file "manifest.json" "manifest.json"
check_file "README.md" "README.md"
check_file "LICENSE" "LICENSE"
check_file ".gitignore" ".gitignore"
check_file "tsconfig.json" "tsconfig.json"
check_file "tsconfig.node.json" "tsconfig.node.json"
check_file "vite.config.ts" "vite.config.ts"
check_file "index.html" "index.html"

echo ""
echo "2. 检查源代码文件..."
echo "-----------------------------------"
check_file "src/index.tsx" "src/index.tsx"
check_file "src/App.tsx" "src/App.tsx"
check_file "src/App.css" "src/App.css"
check_file "src/types/models.ts" "src/types/models.ts"
check_file "src/types/global.d.ts" "src/types/global.d.ts"
check_file "src/lib/apiClient.ts" "src/lib/apiClient.ts"
check_file "src/lib/settings.ts" "src/lib/settings.ts"

echo ""
echo "3. 检查图标文件..."
echo "-----------------------------------"
if check_file "icon.png" "icon.png (128x128)"; then
    # 检查图标尺寸（如果有 file 命令）
    if command -v file &> /dev/null; then
        file_info=$(file icon.png)
        if [[ $file_info == *"128 x 128"* ]]; then
            echo -e "  ${GREEN}→${NC} 图标尺寸正确 (128x128)"
        else
            echo -e "  ${YELLOW}⚠${NC} 图标尺寸可能不正确，建议使用 128x128"
        fi
    fi
else
    echo -e "  ${YELLOW}⚠${NC} 建议: 创建 icon.png 文件 (128x128 像素)"
    echo "  临时方案: 使用在线工具如 https://www.canva.com/ 创建"
fi

echo ""
echo "4. 检查 node_modules..."
echo "-----------------------------------"
if check_dir "node_modules" "node_modules"; then
    echo -e "  ${GREEN}→${NC} 依赖已安装"
else
    echo -e "  ${YELLOW}⚠${NC} 需要运行: npm install"
fi

echo ""
echo "5. 测试构建..."
echo "-----------------------------------"
if npm run build > /dev/null 2>&1; then
    echo -e "${GREEN}✓${NC} 构建成功"
    ((checks_passed++))
    
    # 检查构建输出
    if check_dir "dist" "dist 目录"; then
        if [ -f "dist/index.html" ]; then
            echo -e "  ${GREEN}→${NC} dist/index.html 存在"
        fi
        
        # 检查文件大小
        dist_size=$(du -sh dist 2>/dev/null | cut -f1)
        if [ -n "$dist_size" ]; then
            echo -e "  ${GREEN}→${NC} 构建输出大小: $dist_size"
        fi
    fi
else
    echo -e "${RED}✗${NC} 构建失败"
    ((checks_failed++))
    echo "  运行 'npm run build' 查看详细错误"
fi

echo ""
echo "6. 检查 Git 状态..."
echo "-----------------------------------"
if [ -d ".git" ]; then
    echo -e "${GREEN}✓${NC} Git 仓库已初始化"
    ((checks_passed++))
    
    # 检查远程仓库
    if git remote -v &> /dev/null; then
        remote=$(git remote get-url origin 2>/dev/null)
        if [ -n "$remote" ]; then
            echo -e "  ${GREEN}→${NC} 远程仓库: $remote"
        else
            echo -e "  ${YELLOW}⚠${NC} 未设置远程仓库"
        fi
    fi
else
    echo -e "${YELLOW}⚠${NC} Git 仓库未初始化"
    echo "  运行: git init"
fi

echo ""
echo "======================================"
echo "  检查结果汇总"
echo "======================================"
echo -e "${GREEN}通过: $checks_passed${NC}"
echo -e "${RED}失败: $checks_failed${NC}"
echo ""

if [ $checks_failed -eq 0 ]; then
    echo -e "${GREEN}🎉 所有检查通过！可以准备发布了。${NC}"
    echo ""
    echo "下一步:"
    echo "1. 确保 icon.png 已创建"
    echo "2. 创建 GitHub 仓库"
    echo "3. 推送代码到 GitHub"
    echo "4. 创建 Release"
    echo "5. 提交到 Logseq 市场"
    echo ""
    echo "详细步骤请查看: RELEASE_GUIDE.md"
else
    echo -e "${YELLOW}⚠️  还有一些问题需要解决${NC}"
    echo "请查看上面的检查结果并修复问题"
fi

echo ""