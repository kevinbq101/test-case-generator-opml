# test-case-generator-opml GitHub 发布指南

**版本:** 2.0.0  
**最后更新:** 2026-04-18 15:30

---

## 📦 发布准备

### 已完成的工作

| 项目 | 状态 | 说明 |
|------|------|------|
| README.md | ✅ 已创建 | 完整的 GitHub README |
| LICENSE | ✅ 已创建 | MIT 许可证 |
| .gitignore | ✅ 已创建 | Git 忽略文件配置 |
| package.json | ✅ 已创建 | 包配置信息 |
| 发布脚本 | ✅ 已创建 | scripts/publish-to-github.sh |
| 技能文件 | ✅ 已准备 | 所有技能文件就绪 |

### 文件清单

```
test-case-generator/
├── README.md                 ✅ 已创建
├── LICENSE                   ✅ 已创建
├── .gitignore                ✅ 已创建
├── package.json              ✅ 已创建
├── SKILL.md                  ✅ 已更新
├── ARCHITECTURE.md           ✅ 存在
├── ARCHITECTURE-ULTIMATE.md  ✅ 存在
├── FUNCTION-ARCHITECTURE.md  ✅ 存在
├── INSTALL-GUIDE.md          ✅ 存在
├── RELEASE.md                ✅ 存在
├── PUBLISH-GUIDE.md          ✅ 存在
├── references/               ✅ 存在
│   ├── opml-template.opml
│   └── test-case-standards.md
└── scripts/
    └── publish-to-github.sh  ✅ 已创建
```

---

## 🚀 发布方法

### 方法 1：使用发布脚本（推荐）

```bash
# 1. 赋予执行权限
chmod +x /root/.openclaw/workspace/skills/test-case-generator/scripts/publish-to-github.sh

# 2. 执行发布脚本
cd /root/.openclaw/workspace/skills/test-case-generator
./scripts/publish-to-github.sh
```

**脚本会自动：**
- ✅ 初始化 Git 仓库（如果未初始化）
- ✅ 创建 GitHub 仓库（如果使用 GitHub CLI）
- ✅ 推送代码到 GitHub

---

### 方法 2：手动发布（无需 GitHub CLI）

#### 步骤 1：初始化 Git 仓库

```bash
cd /root/.openclaw/workspace/skills/test-case-generator

# 初始化 Git
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: test-case-generator-opml v2.0.0"
```

#### 步骤 2：在 GitHub 创建仓库

1. 访问 https://github.com/new
2. 填写仓库信息：
   - **Repository name:** `test-case-generator-opml`
   - **Description:** `OPML Test Case Generator for OpenClaw - 生成详细的 OPML 格式测试用例`
   - **Visibility:** ✅ Public（公开）
   - ❌ **不要勾选** "Add a README file"
   - ❌ **不要勾选** "Add .gitignore"
   - ❌ **不要勾选** "Choose a license"
3. 点击 **"Create repository"**

#### 步骤 3：推送代码到 GitHub

```bash
cd /root/.openclaw/workspace/skills/test-case-generator

# 设置远程仓库（替换 YOUR_USERNAME 为你的 GitHub 用户名）
git remote add origin https://github.com/YOUR_USERNAME/test-case-generator-opml.git

# 重命名分支为 main
git branch -M main

# 推送代码
git push -u origin main
```

#### 步骤 4：验证发布

访问你的 GitHub 仓库：
```
https://github.com/YOUR_USERNAME/test-case-generator-opml
```

---

### 方法 3：使用 GitHub CLI（最快）

```bash
# 1. 安装 GitHub CLI（如果未安装）
# Ubuntu/Debian:
sudo apt-get install gh

# macOS:
brew install gh

# 2. 登录 GitHub
gh auth login

# 3. 创建并推送仓库
cd /root/.openclaw/workspace/skills/test-case-generator
gh repo create test-case-generator-opml --public --source=. --push
```

---

## 📥 安装方法（发布后）

### 方法 1：Git 克隆（推荐）

```bash
# 在 OpenClaw 技能目录执行
cd /root/.openclaw/workspace/skills
git clone https://github.com/YOUR_USERNAME/test-case-generator-opml.git

# 重启 OpenClaw Gateway
openclaw gateway restart

# 验证技能已加载
openclaw skills list | grep test-case-generator-opml
```

### 方法 2：下载 ZIP

```bash
# 1. 下载 ZIP 文件
cd /root/.openclaw/workspace/skills
wget https://github.com/YOUR_USERNAME/test-case-generator-opml/archive/refs/heads/main.zip

# 2. 解压
unzip main.zip
mv test-case-generator-opml-main test-case-generator-opml

# 3. 重启 OpenClaw Gateway
openclaw gateway restart
```

---

## 🧪 验证发布

### 1. 检查 GitHub 仓库

访问你的 GitHub 仓库，确认：
- ✅ 所有文件已上传
- ✅ README.md 正确显示
- ✅ LICENSE 文件存在
- ✅ .gitignore 文件存在

### 2. 测试安装

在新的 OpenClaw 环境中测试安装：

```bash
cd /root/.openclaw/workspace/skills
git clone https://github.com/YOUR_USERNAME/test-case-generator-opml.git
openclaw gateway restart
```

### 3. 测试功能

```
生成测试用例
需求：用户登录功能，支持用户名密码登录和手机号验证码登录
```

---

## 📊 GitHub 仓库优化

### 1. 添加仓库主题

在 GitHub 仓库页面，添加主题标签：
- `openclaw`
- `skill`
- `test-case-generator`
- `opml`
- `testing`
- `xmind`
- `quality-assurance`

### 2. 添加 GitHub Actions（可选）

创建 `.github/workflows/ci.yml` 用于自动测试：

```yaml
name: CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v2
    
    - name: Check files
      run: |
        ls -la
        test -f SKILL.md && echo "✅ SKILL.md exists"
        test -f README.md && echo "✅ README.md exists"
        test -f LICENSE && echo "✅ LICENSE exists"
```

### 3. 添加 Release（可选）

```bash
# 创建 Git 标签
git tag -a v2.0.0 -m "Release version 2.0.0"
git push origin v2.0.0

# 或使用 GitHub CLI
gh release create v2.0.0 --title "Version 2.0.0" --notes "Initial release"
```

---

## ⚠️ 常见问题

### Q1: Git 未安装

**症状:**
```
bash: git: command not found
```

**解决方案:**
```bash
# Ubuntu/Debian
sudo apt-get update
sudo apt-get install git

# CentOS/RHEL
sudo yum install git

# macOS
brew install git
```

### Q2: GitHub CLI 未安装

**症状:**
```
bash: gh: command not found
```

**解决方案:**
```bash
# Ubuntu/Debian
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-key C99B11DEB97541F0
sudo apt-add-repository https://cli.github.com/packages
sudo apt update
sudo apt install gh

# macOS
brew install gh
```

### Q3: 认证失败

**症状:**
```
remote: Support for password authentication was removed on August 13, 2021.
```

**解决方案:**
```bash
# 使用 Personal Access Token
git remote set-url origin https://YOUR_TOKEN@github.com/YOUR_USERNAME/test-case-generator-opml.git

# 或使用 SSH
git remote set-url origin git@github.com:YOUR_USERNAME/test-case-generator-opml.git
```

### Q4: 仓库已存在

**症状:**
```
remote: Repository already exists.
```

**解决方案:**
- 使用不同的仓库名称
- 或删除已存在的仓库后重试

---

## 📞 支持

- **GitHub 文档:** https://docs.github.com
- **GitHub CLI 文档:** https://cli.github.com/manual
- **OpenClaw 文档:** https://docs.openclaw.ai

---

## 🎯 发布检查清单

### 发布前
- [ ] README.md 已创建
- [ ] LICENSE 已创建
- [ ] .gitignore 已创建
- [ ] package.json 已创建
- [ ] 所有文件已添加到 Git
- [ ] GitHub 账号已注册

### 发布中
- [ ] Git 仓库已初始化
- [ ] 远程仓库已创建
- [ ] 代码已推送到 GitHub
- [ ] 仓库可见性为 Public

### 发布后
- [ ] 访问 GitHub 仓库验证
- [ ] 测试 Git 克隆安装
- [ ] 验证技能功能正常
- [ ] 添加仓库主题标签
- [ ] 更新文档中的安装说明

---

## 📈 下一步

1. **发布到 GitHub** ✅ 准备就绪
2. **分享仓库链接** - 在 OpenClaw 社区分享
3. **收集反馈** - 通过 GitHub Issues 收集用户反馈
4. **持续改进** - 根据反馈优化技能

---

**准备完成时间:** 2026-04-18 15:30  
**发布状态:** ✅ 准备就绪  
**下一步:** 执行发布脚本或手动发布