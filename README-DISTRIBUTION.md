# 📦 测试用例生成技能 - 分发包

**版本:** 1.1.0  
**发布日期:** 2026-04-07  
**技能大小:** 62 KB (完整包)

---

## 🎯 技能信息

### 核心能力
- ✅ 生成 OPML 2.0 格式测试用例
- ✅ 动态生成用例编号前缀（根据业务模块）
- ✅ 11 项测试规范全覆盖
- ✅ 5 类测试数据分类
- ✅ 4 级优先级定义（P0/P1/P2/P3）
- ✅ 预期结果规范化（禁止模糊词）
- ✅ 一用例一验证点原则
- ✅ 飞书云空间自动上传

### 11 项测试规范
1. 一用例一验证点原则
2. 预期结果规范（可验证、可观测、可复现）
3. 字段边界值用例规范
4. 第三方依赖异常测试规范
5. 逆向/非预期操作测试规范
6. 历史数据兼容验证规范
7. 优先级定义规范（P0/P1/P2/P3）
8. 字段级规则覆盖规范
9. 异常与容错验证规范
10. 禁止行为清单
11. 测试数据分类规范（合法/边界/非法/极端/历史异常）

---

## 📥 安装方法

### 方法 1：使用 .skill 文件安装（推荐）

```bash
# 在目标 OpenClaw 环境中执行
openclaw skills install test-case-generator.skill
```

### 方法 2：从压缩包安装

```bash
# 解压压缩包
tar -xzvf test-case-generator-v1.1-2026-04-07.tar.gz

# 安装技能
openclaw skills install test-case-generator/
```

### 方法 3：手动安装

```bash
# 1. 复制技能到 OpenClaw 技能目录
cp -r test-case-generator/ /path/to/openclaw/workspace/skills/

# 2. 重启 OpenClaw Gateway
openclaw gateway restart

# 3. 验证技能已加载
openclaw skills list | grep test-case-generator
```

---

## ✅ 验证安装

### 1. 检查技能文件

```bash
ls -la test-case-generator/
```

**应包含以下文件：**
- `SKILL.md` - 技能主文件（必需）
- `references/` - 参考文件目录
  - `opml-template.opml` - OPML 格式模板
  - `test-case-standards.md` - 测试用例规范
- `ARCHITECTURE.md` - 架构文档
- `DEPLOY.md` - 部署文档
- `INSTALL-GUIDE.md` - 安装指南
- `README-DISTRIBUTION.md` - 本文件

### 2. 测试技能触发

在 OpenClaw 中输入以下任一触发词：
- "生成测试用例"
- "创建测试清单"
- "编写测试文档"
- "产品需求转测试用例"
- "功能测试"

**示例：**
```
用户：生成测试用例
需求：用户登录功能，支持用户名密码登录和手机号验证码登录
```

---

## 📚 使用示例

### 示例 1：登录功能

**输入：**
```
生成测试用例
需求：用户登录功能
- 支持用户名密码登录
- 支持手机号验证码登录
- 支持双因素认证
- 密码错误 5 次锁定账户
```

**输出（部分）：**
```
LOG-001 用户名密码登录 - 成功 [P0]
LOG-002 用户名密码登录 - 密码错误 [P0]
LOG-003 手机号验证码登录 - 成功 [P0]
VER-001 验证码校验 - 错误处理 [P1]
SEC-001 密码错误锁定 - 5 次失败 [P0]
...
```

### 示例 2：订单支付功能

**输入：**
```
产品需求转测试用例
需求：订单支付功能
- 支持微信支付、支付宝
- 支付成功后更新订单状态
- 支持退款流程
- 支付超时 30 分钟自动取消
```

**输出（部分）：**
```
PAY-001 微信支付 - 成功流程 [P0]
PAY-002 支付宝支付 - 成功流程 [P0]
ORD-001 支付成功 - 订单状态更新 [P0]
REF-001 退款申请 - 成功流程 [P0]
TMR-001 支付超时 - 自动取消 [P1]
...
```

---

## 🎯 用例编号规则

### 动态生成原则

技能会根据需求内容**智能生成前缀**，不局限于固定列表。

### 常用前缀（24+ 种）

| 前缀 | 含义 | 适用场景 |
|------|------|----------|
| ST | 状态测试 | 状态变更、状态流转 |
| IV | 校验测试 | 表单校验、数据校验 |
| PE | 弹窗测试 | 对话框、提示框、弹窗 |
| SC | 场景测试 | 业务场景、使用场景 |
| LOG | 登录测试 | 登录流程、登出 |
| VER | 验证测试 | 验证码、身份验证 |
| SEC | 安全测试 | 权限、锁定、加密 |
| PAY | 支付测试 | 支付流程、支付渠道 |
| ORD | 订单测试 | 订单流程、订单状态 |
| REF | 退款测试 | 退款流程、退款审核 |
| FT | 功能测试 | 通用功能测试 |
| DT | 数据测试 | 数据处理、数据同步 |
| IT | 接口测试 | API、接口集成 |
| ... | ... | ... |

---

## 📊 输出格式

### 默认格式：OPML 2.0

```xml
<?xml version="1.0" encoding="UTF-8"?>
<opml version="2.0">
  <head>
    <title>测试用例清单 - 用户登录功能</title>
    <dateCreated>2026-04-07T22:00:00+08:00</dateCreated>
  </head>
  <body>
    <outline text="用户登录功能 - 测试用例">
      <outline text="一、登录流程测试用例">
        <outline text="LOG-001 用户名密码登录 - 成功">
          <outline text="前置条件：已注册用户"/>
          <outline text="操作步骤">
            <outline text="1. 打开登录页"/>
            <outline text="2. 输入正确用户名和密码"/>
            <outline text="3. 点击登录按钮"/>
          </outline>
          <outline text="预期结果：页面跳转到首页，显示用户昵称"/>
          <outline text="优先级：P0"/>
        </outline>
      </outline>
    </outline>
  </body>
</opml>
```

### 可选格式
- **Markdown** - 用于文档查看
- **JSON** - 用于程序处理

---

## ⚠️ 常见问题

### Q1: 技能安装后无法触发？

**解决方案：**
1. 检查技能文件是否在正确目录
2. 重启 OpenClaw Gateway: `openclaw gateway restart`
3. 检查技能列表：`openclaw skills list`

### Q2: 生成的用例格式不符合预期？

**解决方案：**
1. 检查 `references/opml-template.opml` 模板文件
2. 确认需求描述清晰明确
3. 可要求技能输出其他格式（Markdown/JSON）

### Q3: 如何自定义用例编号前缀？

**解决方案：**
修改 `SKILL.md` 中的"用例编号规则"章节，添加自定义前缀。

---

## 📞 技术支持

**技能位置:** `/path/to/openclaw/workspace/skills/test-case-generator/`

**核心文件:**
- `SKILL.md` - 技能主文件
- `references/test-case-standards.md` - 规范文档
- `ARCHITECTURE.md` - 架构文档

**版本信息:**
- 当前版本：1.1.0
- 发布日期：2026-04-07
- 更新内容：动态编号系统、11 项测试规范

---

## 📝 更新日志

### v1.1.0 (2026-04-07)
- ✅ 新增：动态用例编号生成（根据业务模块）
- ✅ 新增：11 项测试规范全覆盖
- ✅ 新增：5 类测试数据分类
- ✅ 新增：4 级优先级定义（P0/P1/P2/P3）
- ✅ 优化：预期结果规范化（禁止模糊词）
- ✅ 优化：一用例一验证点原则
- ✅ 优化：飞书云空间自动上传

### v1.0.0 (2026-04-07)
- ✅ 初始版本发布
- ✅ OPML 2.0 格式支持
- ✅ 17 种固定用例编号前缀

---

## 📦 分发包内容

```
test-case-generator-v1.1-2026-04-07.tar.gz (62 KB)
├── test-case-generator.skill (36 KB) - OpenClaw 技能包
├── INSTALL-GUIDE.md - 安装指南
├── README-DISTRIBUTION.md - 本文件
└── test-case-generator/
    ├── SKILL.md
    ├── ARCHITECTURE.md
    ├── DEPLOY.md
    ├── references/
    │   ├── opml-template.opml
    │   └── test-case-standards.md
    └── ...
```

---

**安装完成后，即可开始使用技能生成高质量测试用例！** 🎉
