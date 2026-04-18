#!/bin/bash
# test-case-generator-opml GitHub 发布脚本

set -e

# 配置
REPO_NAME="test-case-generator-opml"
GITHUB_USER="economist-ai"
SKILL_DIR="/root/.openclaw/workspace/skills/test-case-generator"
VERSION="2.0.0"

echo "🚀 开始发布 $REPO_NAME 到 GitHub..."
echo ""

# 检查 Git 是否安装
if ! command -v git &> /dev/null; then
    echo "❌ Git 未安装，请先安装 Git"
    exit 1
fi

# 检查是否已初始化 Git
if [ ! -d "$SKILL_DIR/.git" ]; then
    echo "📦 初始化 Git 仓库..."
    cd "$SKILL_DIR"
    git init
    git add .
    git commit -m "Initial commit: test-case-generator-opml v$VERSION"
    echo "✅ Git 仓库初始化完成"
    echo ""
fi

# 检查 GitHub CLI 是否安装
if command -v gh &> /dev/null; then
    echo "🔧 使用 GitHub CLI 创建仓库..."
    
    # 检查是否已登录
    if ! gh auth status &> /dev/null; then
        echo "⚠️  未登录 GitHub，请先运行：gh auth login"
        exit 1
    fi
    
    # 创建仓库
    echo "📝 创建 GitHub 仓库：$GITHUB_USER/$REPO_NAME"
    gh repo create "$GITHUB_USER/$REPO_NAME" --public --source="$SKILL_DIR" --push || {
        echo "⚠️  仓库可能已存在，继续推送..."
    }
    
    # 推送代码
    cd "$SKILL_DIR"
    git branch -M main
    git push -u origin main
    
    echo ""
    echo "✅ 发布完成！"
    echo ""
    echo "📦 仓库地址：https://github.com/$GITHUB_USER/$REPO_NAME"
    echo ""
    echo "📥 安装命令："
    echo "cd /root/.openclaw/workspace/skills"
    echo "git clone https://github.com/$GITHUB_USER/$REPO_NAME.git"
    echo ""
else
    echo "⚠️  GitHub CLI 未安装，使用手动方式"
    echo ""
    echo "请按以下步骤操作："
    echo ""
    echo "1️⃣  在 GitHub 上创建新仓库："
    echo "   访问：https://github.com/new"
    echo "   仓库名：$REPO_NAME"
    echo "   描述：OPML Test Case Generator for OpenClaw"
    echo "   可见性：Public"
    echo "   ❌ 不要勾选 'Add a README file'"
    echo "   ❌ 不要勾选 'Add .gitignore'"
    echo "   ❌ 不要勾选 'Choose a license'"
    echo "   点击 'Create repository'"
    echo ""
    echo "2️⃣  推送代码到 GitHub："
    echo "   cd $SKILL_DIR"
    echo "   git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git"
    echo "   git branch -M main"
    echo "   git push -u origin main"
    echo ""
    echo "3️⃣  验证发布："
    echo "   访问：https://github.com/$GITHUB_USER/$REPO_NAME"
    echo ""
fi

echo "🎉 感谢使用 test-case-generator-opml！"
