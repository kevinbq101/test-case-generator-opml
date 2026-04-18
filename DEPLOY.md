# 📦 test-case-generator 技能包 - 快速部署指南

## 一键部署脚本

```bash
#!/bin/bash
# test-case-generator 技能安装脚本
# 使用方法：./install-test-case-generator.sh

set -e

SKILL_NAME="test-case-generator"
SKILL_DIR="$HOME/.openclaw/skills/$SKILL_NAME"

echo "🚀 开始安装 $SKILL_NAME 技能..."

# 创建目录
mkdir -p "$SKILL_DIR/references"

# 复制主文件
cat > "$SKILL_DIR/SKILL.md" << 'SKILL_EOF'
---
name: test-case-generator
description: 生成详细的 OPML 格式测试用例。当用户要求生成测试用例、创建测试清单、编写测试文档时使用。支持产品需求文档转测试用例、功能测试用例生成、边界条件测试用例生成。输出格式严格遵循参考的 OPML 2.0 标准格式。
---

# 测试用例生成技能

## 核心能力

本技能用于生成详细的 **OPML 格式测试用例**，适用于：
- 产品需求文档转测试用例
- 功能测试用例生成
- 边界条件测试用例生成
- 回归测试用例清单

## OPML 格式规范

### 文件结构

```xml
<?xml version="1.0" encoding="UTF-8"?>
<opml version="2.0">
  <head>
    <title>测试用例清单 - {项目名称}</title>
    <dateCreated>{ISO8601 时间}</dateCreated>
    <ownerName>{创建人}</ownerName>
  </head>
  <body>
    <outline text="{项目名称} - 测试用例">
      <outline text="一、{模块名称}测试用例">
        <outline text="1.1 {子模块名称}">
          <outline text="{用例编号} {用例名称}">
            <outline text="前置条件：{条件描述}">
            </outline>
            <outline text="操作步骤">
              <outline text="步骤 1"/>
              <outline text="步骤 2"/>
            </outline>
            <outline text="预期结果：{结果描述}">
            </outline>
            <outline text="优先级：{P0/P1/P2}">
            </outline>
          </outline>
        </outline>
      </outline>
    </outline>
  </body>
</opml>
```

### 用例编号规则

| 前缀 | 含义 | 示例 |
|------|------|------|
| ST | 状态测试 | ST-001 |
| IV | 校验测试 | IV-001 |
| PE | 弹窗测试 | PE-001 |
| SC | 场景测试 | SC-001 |
| OI | 影响测试 | OI-001 |
| HR | 搁置还原测试 | HR-001 |
| BS | 基础设置测试 | BS-001 |
| WM | 仓库映射测试 | WM-001 |
| SS | 安全库存测试 | SS-001 |
| AR | 高级规则测试 | AR-001 |
| TR | 触发测试 | TR-001 |
| VP | VIP 权限测试 | VP-001 |
| LG | 日志测试 | LG-001 |
| EX | 异常测试 | EX-001 |
| CM | 兼容性测试 | CM-001 |
| PF | 性能测试 | PF-001 |
| UX | UI/UX 测试 | UX-001 |

### 优先级定义

| 优先级 | 占比 | 说明 |
|--------|------|------|
| **P0** | 50-60% | 核心功能，必须测试 |
| **P1** | 30-40% | 重要功能，建议测试 |
| **P2** | 10-20% | 次要功能，可选测试 |

## 使用方式

### 直接生成

用户提供产品需求或功能描述，直接生成完整测试用例。

### 参考文档生成

用户提供参考文档，按相同格式生成新测试用例。

## 输出要求

### 文件格式
- **格式**: OPML 2.0
- **编码**: UTF-8
- **文件扩展名**: `.opml`

### 文件命名
```
test-cases-{项目名称}-{日期}.opml
```

## 质量检查清单

生成测试用例后，检查：
- [ ] OPML 格式正确，XML 语法无误
- [ ] 用例编号连续且唯一
- [ ] 每个用例包含 4 要素
- [ ] 优先级分布合理
- [ ] 覆盖核心功能、边界条件、异常场景
SKILL_EOF

# 复制参考文件
cat > "$SKILL_DIR/references/opml-template.opml" << 'OPML_EOF'
<?xml version="1.0" encoding="UTF-8"?>
<opml version="2.0">
  <head>
    <title>OPML 测试用例模板</title>
    <dateCreated>2026-04-07T18:00:00+08:00</dateCreated>
    <ownerName>test-case-generator</ownerName>
  </head>
  <body>
    <outline text="测试用例模板">
      <outline text="一、状态测试用例">
        <outline text="1.1 正常状态">
          <outline text="ST-001 正常状态 - 可执行操作">
            <outline text="前置条件：系统处于正常状态">
            </outline>
            <outline text="操作步骤">
              <outline text="执行操作"/>
              <outline text="保存"/>
            </outline>
            <outline text="预期结果：操作成功">
            </outline>
            <outline text="优先级：P0">
            </outline>
          </outline>
        </outline>
      </outline>
    </outline>
  </body>
</opml>
OPML_EOF

# 复制规范文件
cat > "$SKILL_DIR/references/test-case-standards.md" << 'STANDARDS_EOF'
# 测试用例编号与优先级规范

## 用例编号规则

### 编号格式
```
{前缀}-{3 位数字}
示例：ST-001, IV-012, PE-023
```

### 前缀定义表

| 前缀 | 英文全称 | 中文含义 |
|------|----------|----------|
| ST | Status Test | 状态测试 |
| IV | Validation Test | 校验测试 |
| PE | Popup Test | 弹窗测试 |
| SC | Scenario Test | 场景测试 |
| OI | Impact Test | 影响测试 |
| HR | Hold/Restore Test | 搁置还原测试 |
| BS | Basic Setting | 基础设置测试 |
| WM | Warehouse Mapping | 仓库映射测试 |
| SS | Safety Stock | 安全库存测试 |
| AR | Advanced Rule | 高级规则测试 |
| TR | Trigger Test | 触发测试 |
| VP | VIP Permission | VIP 权限测试 |
| LG | Log Test | 日志测试 |
| EX | Exception Test | 异常测试 |
| CM | Compatibility | 兼容性测试 |
| PF | Performance | 性能测试 |
| UX | User Experience | UI/UX 测试 |

## 优先级定义

### P0 用例特征
- 核心业务流程
- 主要功能点
- 影响面大的功能
- 阻塞性问题
- 安全性相关

### P1 用例特征
- 重要分支流程
- 边界条件
- 异常处理
- 性能要求

### P2 用例特征
- 用户体验优化
- 界面展示细节
- 提示信息
- 极端边界值

## 测试用例要素

### 前置条件
- 清晰明确
- 可验证
- 包含必要的数据状态

### 操作步骤
- 分步骤描述
- 每个步骤独立 outline
- 步骤清晰可执行

### 预期结果
- 明确具体
- 可验证
- 包含成功和失败两种情况
STANDARDS_EOF

echo "✅ $SKILL_NAME 技能安装完成！"
echo ""
echo "📁 安装位置：$SKILL_DIR"
echo "📄 文件列表:"
ls -la "$SKILL_DIR/"
echo ""
echo "🎯 使用方法："
echo "   在对话中提到'生成测试用例'即可触发此技能"
echo ""
echo "📚 参考文档:"
echo "   - SKILL.md: 技能主文件"
echo "   - references/opml-template.opml: OPML 格式模板"
echo "   - references/test-case-standards.md: 测试用例规范"
```

---

## 使用方法

### 1. 保存安装脚本

将上面的脚本保存为 `install-test-case-generator.sh`

### 2. 执行安装

```bash
chmod +x install-test-case-generator.sh
./install-test-case-generator.sh
```

### 3. 验证安装

```bash
ls -la ~/.openclaw/skills/test-case-generator/
```

### 4. 使用技能

在 OpenClaw 对话中提到：
- "生成测试用例"
- "创建测试清单"
- "编写测试文档"

---

## 手动安装（无脚本）

如果不想使用脚本，可以手动复制文件：

### 1. 创建目录
```bash
mkdir -p ~/.openclaw/skills/test-case-generator/references
```

### 2. 复制文件
将以下文件复制到对应位置：
- `SKILL.md` → `~/.openclaw/skills/test-case-generator/`
- `opml-template.opml` → `~/.openclaw/skills/test-case-generator/references/`
- `test-case-standards.md` → `~/.openclaw/skills/test-case-generator/references/`

### 3. 验证
```bash
ls -la ~/.openclaw/skills/test-case-generator/
```

---

## 技能包内容

| 文件 | 大小 | 说明 |
|------|------|------|
| `SKILL.md` | ~5KB | 技能主文件，包含触发条件和核心能力 |
| `references/opml-template.opml` | ~2KB | OPML 格式模板 |
| `references/test-case-standards.md` | ~5KB | 测试用例规范文档 |

---

## 输出示例

生成的测试用例文件格式：

```
test-cases-order-pairing-2026-04-07.opml
```

包含：
- 6 大测试模块
- 60+ 个测试用例
- P0/P1/P2 优先级分布
- 完整的 4 要素（前置条件、操作步骤、预期结果、优先级）

---

## 注意事项

1. **技能触发**: 确保在对话中提到触发词
2. **文件格式**: 输出为 OPML 2.0 格式，可用 XMind 等工具打开
3. **优先级分布**: 默认 P0 50-60%, P1 30-40%, P2 10-20%
4. **文件命名**: 自动使用 `test-cases-{项目名}-{日期}.opml` 格式

---

**部署完成！** 🎉
