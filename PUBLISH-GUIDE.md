# test-case-generator-opml 发布指南

## 📦 发布信息

- **技能名称:** test-case-generator-opml
- **版本:** 2.0.0
- **技能路径:** `/root/.openclaw/workspace/skills/test-case-generator/`
- **准备状态:** ✅ 已完成

## ✅ 发布准备清单

### 已完成的文件

| 文件 | 状态 | 说明 |
|------|------|------|
| `SKILL.md` | ✅ 已更新 | 技能名称已改为 test-case-generator-opml |
| `package.json` | ✅ 已创建 | 包含完整的包配置信息 |
| `RELEASE.md` | ✅ 已创建 | 发布说明文档 |
| `ARCHITECTURE.md` | ✅ 存在 | 架构文档 |
| `INSTALL-GUIDE.md` | ✅ 存在 | 安装指南 |
| `README-DISTRIBUTION.md` | ✅ 存在 | 分发说明 |
| `references/` | ✅ 存在 | 参考文件目录 |

### 发布前检查

```bash
# 1. 验证技能文件完整性
ls -la /root/.openclaw/workspace/skills/test-case-generator/

# 2. 验证 package.json
cat /root/.openclaw/workspace/skills/test-case-generator/package.json

# 3. 验证 SKILL.md 头部
head -10 /root/.openclaw/workspace/skills/test-case-generator/SKILL.md
```

---

## 🚀 发布到 clawhub

### 步骤 1：登录 clawhub

**方法 A：浏览器登录（推荐）**
```bash
clawhub login
# 会自动打开浏览器，完成登录后返回终端
```

**方法 B：使用 API Token**
```bash
# 1. 访问 https://clawhub.ai/settings/tokens 获取 API Token
# 2. 使用 token 登录
clawhub login --token YOUR_API_TOKEN --label "CLI Publishing"
```

### 步骤 2：验证登录状态
```bash
clawhub whoami
# 应显示当前登录用户信息
```

### 步骤 3：发布技能
```bash
cd /root/.openclaw/workspace/skills/test-case-generator

# 发布到 clawhub
clawhub publish . --slug test-case-generator-opml \
  --name "Test Case Generator OPML" \
  --version 2.0.0 \
  --tags latest \
  --changelog "Initial release: OPML test case generator with 11 testing standards"
```

### 步骤 4：验证发布
```bash
# 搜索已发布的技能
clawhub search test-case-generator-opml

# 查看技能详情
clawhub inspect test-case-generator-opml
```

---

## 📤 发布到 skillhub

**注意:** skillhub CLI 当前不支持 publish 命令，需要通过以下方式发布：

### 方法 1：通过 Web 界面发布

1. 访问 https://skillhub.ai (或实际 skillhub 网站)
2. 登录账号
3. 点击 "Publish Skill" 或 "Create New Skill"
4. 填写技能信息：
   - **Name:** test-case-generator-opml
   - **Version:** 2.0.0
   - **Description:** 生成详细的 OPML 格式测试用例
   - **Tags:** testing, opml, xmind, quality-assurance
5. 上传技能文件（打包为 ZIP）
6. 提交审核

### 方法 2：手动创建 skills.json

如果 skillhub 使用静态索引：

```bash
# 1. 创建技能包 ZIP
cd /root/.openclaw/workspace/skills
tar -czvf test-case-generator-opml-2.0.0.tar.gz test-case-generator/

# 2. 上传到 skillhub 服务器或 CDN
# (需要 skillhub 管理员权限)

# 3. 更新 skills.json 索引文件
{
  "skills": [
    {
      "slug": "test-case-generator-opml",
      "name": "Test Case Generator OPML",
      "version": "2.0.0",
      "description": "生成详细的 OPML 格式测试用例",
      "download_url": "https://.../test-case-generator-opml-2.0.0.tar.gz",
      "author": "EconomistAI",
      "license": "MIT"
    }
  ]
}
```

---

## 📦 创建发布包

### 打包技能
```bash
cd /root/.openclaw/workspace/skills

# 方法 1：tar.gz 格式
tar -czvf test-case-generator-opml-2.0.0.tar.gz test-case-generator/

# 方法 2：zip 格式
zip -r test-case-generator-opml-2.0.0.zip test-case-generator/
```

### 验证包内容
```bash
# 查看 tar.gz 内容
tar -tzvf test-case-generator-opml-2.0.0.tar.gz

# 查看 zip 内容
unzip -l test-case-generator-opml-2.0.0.zip
```

---

## 🧪 发布后验证

### 1. 搜索技能
```bash
# clawhub
clawhub search test-case-generator-opml

# skillhub
skillhub search test-case-generator-opml
```

### 2. 安装技能（测试环境）
```bash
# 在新环境中安装
clawhub install test-case-generator-opml

# 或
skillhub install test-case-generator-opml
```

### 3. 验证功能
```
生成测试用例
需求：用户登录功能
```

---

## ⚠️ 常见问题

### Q1: clawhub login 失败

**症状:**
```
Error: Cannot open browser
```

**解决方案:**
```bash
# 使用 API Token 方式
clawhub login --token YOUR_API_TOKEN
```

### Q2: 技能名称已被占用

**症状:**
```
Error: Skill slug already exists
```

**解决方案:**
- 使用不同的 slug，如 `test-case-generator-opml-pro`
- 或联系现有作者转让

### Q3: 发布后搜索不到

**症状:**
发布后搜索不到技能

**解决方案:**
- 等待索引更新（可能需要几分钟）
- 检查技能是否通过审核
- 验证 tags 是否正确设置

---

## 📊 发布检查清单

### 发布前
- [ ] 验证 SKILL.md 中技能名称正确
- [ ] 验证 package.json 配置完整
- [ ] 创建 RELEASE.md 发布说明
- [ ] 打包技能文件
- [ ] 登录 clawhub/skillhub

### 发布中
- [ ] 执行发布命令
- [ ] 记录发布结果
- [ ] 保存发布 URL

### 发布后
- [ ] 搜索验证技能可见
- [ ] 测试安装流程
- [ ] 验证技能功能正常
- [ ] 更新文档中的安装说明

---

## 📞 支持

- **clawhub 文档:** https://clawhub.ai/docs
- **skillhub 文档:** (待补充)
- **问题反馈:** https://github.com/economist-ai/test-case-generator-opml/issues

---

**准备完成时间:** 2026-04-18 15:25  
**发布状态:** ⏳ 待发布  
**下一步:** 执行 clawhub login 后发布