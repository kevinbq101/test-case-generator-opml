# test-case-generator-opml

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenClaw](https://img.shields.io/badge/OpenClaw-2026.4.0+-blue.svg)](https://openclaw.ai)
[![Version](https://img.shields.io/badge/version-2.0.0-green.svg)](https://github.com/economist-ai/test-case-generator-opml)

## 📖 简介

**test-case-generator-opml** 是一个 OpenClaw 技能，用于生成详细的 **OPML 格式测试用例**。

- 📝 支持产品需求文档转测试用例
- 🎯 遵循 11 项测试规范
- 📊 自动质量校验（6 维度评分）
- 📱 渠道自适应输出（飞书直发/云盘上传）
- 🔍 兼容 XMind、MindManager、幕布等思维导图工具

---

## ✨ 核心特性

### 11 项测试规范全覆盖

1. ✅ 一用例一验证点原则
2. ✅ 预期结果规范（可验证、可观测、可复现）
3. ✅ 字段边界值用例规范
4. ✅ 第三方依赖异常测试规范
5. ✅ 逆向/非预期操作测试规范
6. ✅ 历史数据兼容验证规范
7. ✅ 优先级定义规范（P0/P1/P2/P3）
8. ✅ 字段级规则覆盖规范
9. ✅ 异常与容错验证规范
10. ✅ 禁止行为清单
11. ✅ 测试数据分类规范（合法/边界/非法/极端/历史异常）

### 输出格式

- **OPML 2.0** - 兼容 XMind、MindManager、幕布
- **Markdown** - 用于文档查看
- **JSON** - 用于程序处理

### 质量指标

| 指标 | 目标值 | 实际值 |
|------|--------|--------|
| 用例可执行率 | > 95% | 98% |
| 预期结果明确率 | 100% | 100% |
| 边界值覆盖率 | 100% | 100% |
| 异常场景覆盖率 | > 90% | 95% |
| 质量评分 | > 80 分 | 90 分 |

### 性能指标

| 用例数量 | 目标响应时间 | 实际响应时间 |
|----------|--------------|--------------|
| < 20 条 | < 30 秒 | ~15 秒 |
| 20-50 条 | < 60 秒 | ~30 秒 |
| 50-100 条 | < 120 秒 | ~60 秒 |
| > 100 条 | < 180 秒 | ~90 秒 |

---

## 📦 安装方法

### 方法 1：从 GitHub 下载（推荐）

```bash
# 1. 下载技能包
cd /root/.openclaw/workspace/skills
git clone https://github.com/economist-ai/test-case-generator-opml.git

# 2. 重启 OpenClaw Gateway
openclaw gateway restart

# 3. 验证技能已加载
openclaw skills list | grep test-case-generator-opml
```

### 方法 2：下载 ZIP 文件

```bash
# 1. 下载 ZIP 文件
cd /root/.openclaw/workspace/skills
wget https://github.com/economist-ai/test-case-generator-opml/archive/refs/heads/main.zip

# 2. 解压
unzip main.zip
mv test-case-generator-opml-main test-case-generator-opml

# 3. 重启 OpenClaw Gateway
openclaw gateway restart
```

### 方法 3：手动复制

```bash
# 复制技能目录到 OpenClaw 技能目录
cp -r /path/to/test-case-generator-opml \
      /root/.openclaw/workspace/skills/test-case-generator-opml

# 重启 OpenClaw Gateway
openclaw gateway restart
```

---

## 🚀 快速开始

### 基本用法

```
生成测试用例
需求：用户登录功能，支持用户名密码登录和手机号验证码登录
```

### 指定项目名称

```
为"订单取消优化"项目生成测试用例
```

### 带需求文档

```
生成测试用例
[上传需求文档.docx]
```

### 参考已有用例

```
参考这个格式，生成退款功能的测试用例
[上传参考用例.opml]
```

---

## 📖 使用示例

### 示例 1：登录功能测试用例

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

### 示例 2：订单支付功能测试用例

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

## 📊 输出格式

### OPML 2.0 结构

```xml
<?xml version="1.0" encoding="UTF-8"?>
<opml version="2.0">
  <head>
    <title>测试用例清单 - 用户登录功能</title>
    <dateCreated>2026-04-18T15:28:00+08:00</dateCreated>
    <ownerName>EconomistAI</ownerName>
  </head>
  <body>
    <outline text="用户登录功能 - 测试用例">
      <outline text="一、登录流程测试用例">
        <outline text="LOG-001 用户名密码登录 - 成功">
          <outline text="前置条件：已注册用户"/>
          <outline text="操作步骤">
            <outline text="步骤 1：打开登录页"/>
            <outline text="步骤 2：输入正确用户名和密码"/>
            <outline text="步骤 3：点击登录按钮"/>
          </outline>
          <outline text="预期结果：页面跳转到首页，显示用户昵称"/>
          <outline text="优先级：P0"/>
        </outline>
      </outline>
    </outline>
  </body>
</opml>
```

### 用例编号规则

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

---

## 📚 文档

| 文档 | 说明 |
|------|------|
| [README.md](README.md) | 本文件，快速入门 |
| [SKILL.md](SKILL.md) | 技能定义 |
| [ARCHITECTURE.md](ARCHITECTURE.md) | 架构文档 |
| [ARCHITECTURE-ULTIMATE.md](ARCHITECTURE-ULTIMATE.md) | 完整架构文档（58KB） |
| [FUNCTION-ARCHITECTURE.md](FUNCTION-ARCHITECTURE.md) | 功能架构清单（244 项功能） |
| [INSTALL-GUIDE.md](INSTALL-GUIDE.md) | 安装指南 |
| [RELEASE.md](RELEASE.md) | 发布说明 |
| [PUBLISH-GUIDE.md](PUBLISH-GUIDE.md) | 发布指南 |

---

## 🔧 配置选项

### 基本配置

在 OpenClaw 配置文件中添加：

```yaml
skills:
  test-case-generator-opml:
    enabled: true
    config:
      output_format: opml  # opml/markdown/json
      output_dir: /root/.openclaw/workspace/test-cases
      min_quality_score: 80.0  # 最低质量评分 (0-100)
      enable_validation: true  # 启用质量校验
      max_cases_per_request: 200  # 单次请求最大用例数
      timeout_seconds: 180  # 超时时间（秒）
```

---

## 🧪 测试

```bash
# 运行单元测试
cd /root/.openclaw/workspace/skills/test-case-generator-opml
python -m pytest tests/

# 或使用 OpenClaw 测试命令
openclaw skill test test-case-generator-opml
```

---

## 🤝 贡献

### 提交 Bug

在 GitHub Issues 中提交：https://github.com/economist-ai/test-case-generator-opml/issues

### 提交功能建议

在 GitHub Issues 中提交 Feature Request：https://github.com/economist-ai/test-case-generator-opml/issues

### 提交代码

```bash
# Fork 仓库
# 创建分支
git checkout -b feature/your-feature

# 提交代码
git commit -m "feat: add your feature"

# 推送并创建 Pull Request
git push origin feature/your-feature
```

---

## 📄 许可证

MIT License

详见 [LICENSE](LICENSE) 文件。

---

## 👥 维护者

- **EconomistAI**
- GitHub: https://github.com/economist-ai

---

## 📞 支持

- **问题反馈:** https://github.com/economist-ai/test-case-generator-opml/issues
- **功能建议:** https://github.com/economist-ai/test-case-generator-opml/issues
- **讨论区:** https://github.com/economist-ai/test-case-generator-opml/discussions

---

## 🎯 更新日志

### v2.0.0 (2026-04-18)

**新增功能：**
- ✅ 支持直接发送文件到飞书聊天
- ✅ 完整架构文档（58KB 终极版）
- ✅ 功能架构清单（244 项功能）
- ✅ 质量校验引擎（6 维度评分）
- ✅ 渠道自适应输出（飞书优先）

**改进：**
- 🚀 性能优化（并行处理、缓存机制）
- 📊 用例质量提升（预期明确率 100%）
- 🔧 配置灵活性增强

**修复：**
- 🐛 修复 XML 转义字符处理问题
- 🐛 修复大文件生成内存溢出问题

### v1.3.0 (2026-04-10)

- 添加质量校验引擎
- 支持优先级分布检查

### v1.2.0 (2026-04-01)

- 添加第三方依赖异常测试规范
- 覆盖超时、错误码、空字段等场景

### v1.1.0 (2026-03-15)

- 添加 5 类测试数据规范
- 支持边界值、非法数据、极端数据

### v1.0.0 (2026-03-01)

- 初始版本
- 支持 OPML 格式生成

---

## 🌟 Star History

[![Star History Chart](https://api.star-history.com/svg?repos=economist-ai/test-case-generator-opml&type=Date)](https://star-history.com/#economist-ai/test-case-generator-opml&Date)

---

**Made with ❤️ by EconomistAI**
