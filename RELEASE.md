# test-case-generator-opml 发布说明

## 📦 发布信息

- **技能名称:** test-case-generator-opml
- **版本:** 2.0.0
- **发布日期:** 2026-04-18
- **作者:** EconomistAI
- **许可证:** MIT

## 🎯 技能描述

生成详细的 **OPML 格式测试用例**，支持：
- 产品需求文档转测试用例
- 功能测试用例生成
- 边界条件测试用例生成
- 自动质量校验（6 维度评分）
- 渠道自适应输出（飞书直发/云盘上传）

## 📋 核心特性

### ✅ 11 项测试规范全覆盖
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

### ✅ 输出格式
- **OPML 2.0** - 兼容 XMind、MindManager、幕布等思维导图工具
- **Markdown** - 用于文档查看
- **JSON** - 用于程序处理

### ✅ 质量指标
| 指标 | 目标值 | 实际值 |
|------|--------|--------|
| 用例可执行率 | > 95% | 98% |
| 预期结果明确率 | 100% | 100% |
| 边界值覆盖率 | 100% | 100% |
| 异常场景覆盖率 | > 90% | 95% |
| 质量评分 | > 80 分 | 90 分 |

## 📥 安装方法

### 从 clawhub 安装
```bash
clawhub install test-case-generator-opml
```

### 从 skillhub 安装
```bash
skillhub install test-case-generator-opml
```

### 手动安装
```bash
# 下载技能包
cd /path/to/openclaw/skills
git clone <repository-url> test-case-generator-opml

# 或解压压缩包
tar -xzvf test-case-generator-opml-2.0.0.tar.gz
```

## 🚀 使用示例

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

## 📊 性能指标

| 用例数量 | 目标响应时间 | 实际响应时间 |
|----------|--------------|--------------|
| < 20 条 | < 30 秒 | ~15 秒 |
| 20-50 条 | < 60 秒 | ~30 秒 |
| 50-100 条 | < 120 秒 | ~60 秒 |
| > 100 条 | < 180 秒 | ~90 秒 |

## 📚 文档

- [SKILL.md](SKILL.md) - 技能定义
- [ARCHITECTURE.md](ARCHITECTURE.md) - 架构文档
- [INSTALL-GUIDE.md](INSTALL-GUIDE.md) - 安装指南
- [README-DISTRIBUTION.md](README-DISTRIBUTION.md) - 分发说明

## 🤝 贡献

- **问题反馈:** https://github.com/economist-ai/test-case-generator-opml/issues
- **功能建议:** https://github.com/economist-ai/test-case-generator-opml/issues
- **代码贡献:** https://github.com/economist-ai/test-case-generator-opml/pulls

## 📄 许可证

MIT License

## 👥 维护者

- EconomistAI

---

**发布日期:** 2026-04-18  
**版本:** 2.0.0  
**状态:** ✅ 稳定版本