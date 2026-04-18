# 测试用例生成技能 - 完整架构文档（终极版）

> **文档级别：** 核心架构文档  
> **适用对象：** 技能开发者、架构师、测试工程师  
> **版本：** v2.0 Ultimate  
> **最后更新：** 2026-04-15 13:20

---

## 📚 目录

1. [概述](#1-概述)
2. [系统架构](#2-系统架构)
3. [核心引擎详解](#3-核心引擎详解)
4. [数据模型](#4-数据模型)
5. [测试用例设计规范](#5-测试用例设计规范)
6. [工具链集成](#6-工具链集成)
7. [文件输出机制](#7-文件输出机制)
8. [质量保障体系](#8-质量保障体系)
9. [性能优化策略](#9-性能优化策略)
10. [安全与合规](#10-安全与合规)
11. [扩展性设计](#11-扩展性设计)
12. [运维与监控](#12-运维与监控)
13. [最佳实践](#13-最佳实践)
14. [故障排查](#14-故障排查)
15. [版本演进](#15-版本演进)
16. [附录](#16-附录)

---

## 1. 概述

### 1.1 技能定位

**技能名称：** test-case-generator（测试用例生成器）

**核心价值：**
- 🎯 **自动化** - 将人工编写测试用例的时间从小时级降低到分钟级
- 📊 **标准化** - 确保测试用例符合行业标准和最佳实践
- 🔍 **全面性** - 自动覆盖边界值、异常场景、历史数据兼容等易遗漏场景
- 📦 **可移植** - 生成 OPML 格式，支持 XMind、MindManager 等主流工具

**目标用户画像：**

| 用户类型 | 使用频率 | 核心需求 | 典型场景 |
|----------|----------|----------|----------|
| 测试工程师 | 高（每周 3-5 次） | 快速生成高质量用例 | 新功能测试、回归测试 |
| 产品经理 | 中（每周 1-2 次） | 验证需求完整性 | 需求评审、验收标准制定 |
| 研发团队 | 中（每周 1-2 次） | 自测用例参考 | 单元测试、集成测试 |
| 项目经理 | 低（每月 2-3 次） | 测试进度评估 | 测试计划评审、风险评估 |

### 1.2 设计原则

#### 1.2.1 核心原则

**原则 1：一用例一验证点（Single Responsibility）**
- 每条测试用例仅验证一个核心逻辑点
- 失败时必须能精确定位问题根因
- 禁止多个逻辑混合验证

**理论依据：** 单一职责原则（SRP）在测试用例设计中的应用

**违反后果：**
```
❌ 错误示例：一个用例测 5 个逻辑
TC-001 测试登录功能
  1. 输入用户名
  2. 输入密码
  3. 点击登录
  4. 验证跳转
  5. 验证数据显示

问题：失败时无法定位是哪个步骤失败
```

```
✅ 正确示例：每个用例一个验证点
TC-001 用户名格式校验 → 预期：提示用户名格式错误
TC-002 密码长度校验 → 预期：提示密码长度不足
TC-003 登录成功跳转 → 预期：跳转到首页
TC-004 首页数据加载 → 预期：显示用户数据
```

**原则 2：预期结果必须可验证（Verifiable Expectation）**
- ✅ 可验证 - 能明确判断 Pass/Fail
- ✅ 可观测 - 能直接看到或测量到
- ✅ 可复现 - 每次执行结果一致

**禁止使用的模糊词：**
```
❌ "系统处理正常"
❌ "显示正确"
❌ "数据合理"
❌ "无异常"
❌ "符合预期"
```

**必须写明具体内容：**
```
✅ 页面提示："页面提示'库存不足'"
✅ 状态变化："订单状态从'待支付'变为'已取消'"
✅ 数据库存储："数据库 orders 表 status 字段=5"
✅ 接口返回码："接口返回 code=4001, message='库存不足'"
✅ 具体数值："同步库存=150"
✅ 具体文案："弹窗标题显示'确认删除'"
```

**原则 3：测试数据 5 类覆盖（Comprehensive Data Coverage）**
- 合法数据（30-40%）- 确保主流程稳定
- 边界数据（30-40%）- 覆盖 90% 字段型 bug
- 非法数据（15-20%）- 防止脏数据入库
- 极端数据（5-10%）- 防止系统容量型缺陷
- 历史异常数据（5-10%）- 防止版本升级后历史数据炸裂

**原则 4：第三方依赖零信任（Zero Trust for Third-party）**
- 禁止默认"第三方稳定"
- 必须验证超时、错误码、空字段、弱网、重试、幂等
- 所有外部依赖都视为"不可靠"

**原则 5：逆向操作全覆盖（Reverse Operation Coverage）**
- 用户不会按套路出牌
- 必须覆盖重复点击、操作顺序反转、快速连续操作、删除后再操作
- 模拟真实用户的"非理性"行为

#### 1.2.2 技术原则

**原则 6：渠道自适应（Channel Adaptive）**
- 飞书渠道：优先直接发送文件（用户体验最优）
- 其他渠道：自动降级为云盘上传 + 文档链接
- 对用户透明，无需手动选择

**原则 7：格式标准化（Format Standardization）**
- OPML 2.0 - 行业标准思维导图交换格式
- XML 严格校验 - 确保语法正确
- 转义字符自动处理 - 避免 XML 解析错误

**原则 8：性能可预期（Predictable Performance）**
- 响应时间与用例数量线性相关
- 设置明确的目标响应时间
- 超时自动降级（简化用例生成）

---

## 2. 系统架构

### 2.1 整体架构图

```
┌─────────────────────────────────────────────────────────────────────────┐
│                            用户交互层                                    │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐   │
│  │  飞书聊天   │  │  其他渠道   │  │  API 调用    │  │  CLI 工具    │   │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘   │
└─────────┼─────────────────┼─────────────────┼─────────────────┼─────────┘
          │                 │                 │                 │
          └─────────────────┴────────┬────────┴─────────────────┘
                                     │
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                           请求解析层                                     │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │                    Request Parser                                │   │
│  │  - 需求文本提取  - 附件解析  - 上下文理解  - 意图识别           │   │
│  └─────────────────────────────────────────────────────────────────┘   │
└────────────────────────────────┬────────────────────────────────────────┘
                                 │
                                 ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                          核心处理层                                      │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  ┌────────────┐ │
│  │  需求分析    │  │  用例设计    │  │  OPML 生成   │  │  质量校验  │ │
│  │  Engine      │  │  Engine      │  │  Engine      │  │  Engine    │ │
│  │              │  │              │  │              │  │            │ │
│  │ - 功能点提取 │  │ - 模块划分   │  │ - XML 构建   │  │ - 规则校验 │ │
│  │ - 规则识别   │  │ - 编号生成   │  │ - 转义处理   │  │ - 覆盖度   │ │
│  │ - 边界识别   │  │ - 用例编写   │  │ - 格式验证   │  │ - 完整性   │ │
│  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘  └─────┬──────┘ │
└─────────┼─────────────────┼─────────────────┼─────────────────┼────────┘
          │                 │                 │                 │
          └─────────────────┴────────┬────────┴─────────────────┘
                                     │
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                           输出层                                        │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │                    Output Dispatcher                             │   │
│  │                                                                  │   │
│  │  ┌─────────────────┐              ┌─────────────────┐           │   │
│  │  │  飞书渠道       │              │  其他渠道       │           │   │
│  │  │  (优先)         │              │  (备选)         │           │   │
│  │  │                 │              │                 │           │   │
│  │  │  message.send   │              │  feishu_doc     │           │   │
│  │  │  + filePath     │              │  + upload_file  │           │   │
│  │  └─────────────────┘              └─────────────────┘           │   │
│  └─────────────────────────────────────────────────────────────────┘   │
└────────────────────────────────┬────────────────────────────────────────┘
                                 │
                                 ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                           存储层                                        │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐   │
│  │  本地文件   │  │  飞书云盘   │  │  会话历史   │  │  技能配置   │   │
│  │  /workspace │  │  Drive      │  │  Session    │  │  Config     │   │
│  └─────────────┘  └─────────────┘  └─────────────┘  └─────────────┘   │
└─────────────────────────────────────────────────────────────────────────┘
```

### 2.2 模块依赖关系

```
test-case-generator (根模块)
│
├── SKILL.md (技能定义)
│   └── 定义技能名称、描述、核心能力、使用规范
│
├── ARCHITECTURE.md (架构文档)
│   └── 本文档，描述系统架构、设计决策、实现细节
│
├── references/ (参考模板)
│   └── opml-template.opml (OPML 格式模板)
│       └── 提供标准 OPML 结构示例
│
├── engines/ (核心引擎 - 逻辑概念)
│   ├── RequestParser (请求解析引擎)
│   ├── RequirementAnalyzer (需求分析引擎)
│   ├── TestCaseDesigner (用例设计引擎)
│   ├── OPMLGenerator (OPML 生成引擎)
│   └── QualityChecker (质量校验引擎)
│
├── output/ (输出目录)
│   └── test-cases-{项目}-{日期}.opml (生成的用例文件)
│
└── tools/ (工具集成 - 逻辑概念)
    ├── FileSystem (文件系统)
    ├── MessageTool (消息工具)
    └── FeishuDoc (飞书文档工具)
```

### 2.3 数据流图

```
用户请求
    │
    ▼
┌─────────────────┐
│  1. 请求接收    │
│  - 解析文本     │
│  - 提取附件     │
│  - 识别意图     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  2. 需求分析    │
│  - 功能点提取   │
│  - 业务规则识别 │
│  - 边界条件识别 │
│  - 依赖分析     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  3. 用例设计    │
│  - 模块划分     │
│  - 编号生成     │
│  - 用例编写     │
│  - 优先级分配   │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  4. OPML 生成   │
│  - XML 构建     │
│  - 转义处理     │
│  - 格式验证     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  5. 质量校验    │
│  - 规则检查     │
│  - 覆盖度验证   │
│  - 完整性确认   │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  6. 文件输出    │
│  - 本地保存     │
│  - 渠道判断     │
│  - 文件发送     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  7. 用户通知    │
│  - 发送说明     │
│  - 使用指导     │
│  - 下载指引     │
└─────────────────┘
```

### 2.4 执行时序图

```
用户        请求解析层      核心处理层        输出层         存储层
 │              │               │              │              │
 │──请求───────>│               │              │              │
 │              │──分析────────>│              │              │
 │              │               │──设计────────>│              │
 │              │               │              │──生成────────>│
 │              │               │              │<──保存────────│
 │              │               │<──校验────────│              │
 │              │<──完成────────│              │              │
 │              │               │              │──发送────────>│
 │<─通知────────│               │              │              │
 │              │               │              │              │
```

---

## 3. 核心引擎详解

### 3.1 请求解析引擎（Request Parser）

#### 3.1.1 职责

- 接收用户请求（文本、附件、上下文）
- 提取需求内容
- 识别用户意图
- 标准化输入格式

#### 3.1.2 输入格式

```json
{
  "request_id": "req_20260415_132000_001",
  "timestamp": "2026-04-15T13:20:00+08:00",
  "channel": "feishu",
  "user_id": "ou_d0c0eec8d26df817f5c7c7d5fd0bd545",
  "content": {
    "text": "生成测试用例",
    "attachments": [
      {
        "type": "docx",
        "path": "/root/.openclaw/media/inbound/xxx.docx",
        "name": "需求文档.docx"
      }
    ],
    "context": {
      "project_name": "取消订单超卖优化",
      "version": "1.0"
    }
  }
}
```

#### 3.1.3 处理流程

```python
def parse_request(raw_request):
    """
    请求解析主流程
    """
    # 1. 提取文本内容
    text_content = extract_text(raw_request.content.text)
    
    # 2. 解析附件（如有）
    attachments = []
    if raw_request.content.attachments:
        for att in raw_request.content.attachments:
            if att.type == 'docx':
                content = parse_docx(att.path)
                attachments.append({
                    'type': 'requirement_doc',
                    'content': content
                })
    
    # 3. 识别意图
    intent = recognize_intent(text_content)
    # 可能值：generate_test_cases, update_test_cases, review_test_cases
    
    # 4. 提取上下文
    context = extract_context(raw_request.content.context)
    
    # 5. 标准化输出
    return {
        'request_id': raw_request.request_id,
        'intent': intent,
        'text': text_content,
        'attachments': attachments,
        'context': context,
        'metadata': {
            'channel': raw_request.channel,
            'user_id': raw_request.user_id,
            'timestamp': raw_request.timestamp
        }
    }
```

#### 3.1.4 意图识别规则

| 关键词 | 意图 | 处理逻辑 |
|--------|------|----------|
| "生成测试用例" | generate_test_cases | 完整用例生成流程 |
| "创建测试用例" | generate_test_cases | 完整用例生成流程 |
| "更新测试用例" | update_test_cases | 增量更新现有用例 |
| "补充测试用例" | update_test_cases | 增量更新现有用例 |
| "评审测试用例" | review_test_cases | 质量检查与优化建议 |

### 3.2 需求分析引擎（Requirement Analyzer）

#### 3.2.1 职责

- 提取功能点
- 识别业务规则
- 确定边界条件
- 分析第三方依赖
- 识别历史数据兼容需求

#### 3.2.2 功能点提取算法

```python
def extract_function_points(requirement_text):
    """
    功能点提取算法
    """
    function_points = []
    
    # 1. 识别功能动词
    action_verbs = ['创建', '更新', '删除', '查询', '同步', '推送', '触发', '取消', '释放']
    
    # 2. 识别业务实体
    entities = ['订单', '库存', '商品', '店铺', 'SKU', '用户', '账户']
    
    # 3. 提取功能点（动词 + 实体）
    for verb in action_verbs:
        for entity in entities:
            pattern = f"{verb}.*{entity}|{entity}.*{verb}"
            matches = re.findall(pattern, requirement_text)
            for match in matches:
                function_points.append({
                    'action': verb,
                    'entity': entity,
                    'description': match
                })
    
    # 4. 去重
    function_points = deduplicate(function_points)
    
    return function_points
```

#### 3.2.3 业务规则识别

**规则类型：**

| 类型 | 示例 | 提取模式 |
|------|------|----------|
| 条件规则 | "当库存=0 时，触发下架" | 当...时，... |
| 约束规则 | "订单状态必须为待揽收" | 必须、仅允许 |
| 计算规则 | "库存 = 初始库存 - 已占用" | =、计算、合计 |
| 状态规则 | "订单状态从 A 变为 B" | 从...变为... |
| 时序规则 | "取消订单后，5 分钟内同步" | 后、之前、同时 |

#### 3.2.4 边界条件识别

**边界类型：**

| 类型 | 识别关键词 | 示例 |
|------|------------|------|
| 数值边界 | "最大"、"最小"、"不超过" | "最大 1000 个" |
| 状态边界 | "临界"、"阈值"、"超过" | "超过阈值触发" |
| 时间边界 | "超时"、"延迟"、"立即" | "30 秒超时" |
| 容量边界 | "并发"、"批量"、"单次" | "单次最多 100 个" |

#### 3.2.5 第三方依赖分析

**分析维度：**

```python
third_party_analysis = {
    'dependencies': [
        {
            'name': '平台订单 API',
            'type': 'http_api',
            'reliability': 'medium',  # high/medium/low
            'timeout': '30s',
            'error_codes': ['400', '401', '403', '404', '500'],
            'retry_policy': {
                'max_retries': 3,
                'backoff': 'exponential'
            }
        }
    ],
    'test_scenarios': [
        '超时场景（响应>30 秒）',
        '错误码场景（500 错误）',
        '空字段场景（缺少必填字段）',
        '弱网场景（延迟>500ms）',
        '重试场景（首次失败，重试成功）',
        '幂等场景（重复提交 3 次）'
    ]
}
```

### 3.3 用例设计引擎（TestCase Designer）

#### 3.3.1 职责

- 划分测试模块
- 生成用例编号
- 编写用例 4 要素
- 分配优先级
- 覆盖 5 类测试数据

#### 3.3.2 模块划分策略

**策略 1：按功能流程划分（推荐）**

```
订单管理
├── 创建订单
├── 更新订单
├── 取消订单
└── 查询订单
```

**策略 2：按业务实体划分**

```
订单模块
商品模块
库存模块
用户模块
```

**策略 3：按测试类型划分**

```
功能测试
性能测试
安全测试
兼容性测试
```

#### 3.3.3 用例编号生成算法

```python
def generate_case_id(module_prefix, sequence_num):
    """
    用例编号生成
    
    Args:
        module_prefix: 模块前缀（如 COS, BC, EX）
        sequence_num: 序号（从 001 开始）
    
    Returns:
        str: 用例编号（如 COS-001）
    """
    return f"{module_prefix}-{sequence_num:03d}"


def select_prefix(function_point):
    """
    根据功能点选择前缀
    
    动态生成原则：根据需求内容智能匹配
    """
    prefix_mapping = {
        '取消订单': 'COS',  # Cancel Order Sync
        '边界': 'BC',       # Boundary Condition
        '异常': 'EX',       # Exception
        '场景': 'SC',       # Scenario
        '历史数据': 'HD',   # Historical Data
        '性能': 'NF',       # Non-Functional
        '同步': 'DT',       # Data Test
        '接口': 'IT',       # Interface Test
    }
    
    for keyword, prefix in prefix_mapping.items():
        if keyword in function_point:
            return prefix
    
    return 'FT'  # 默认：Function Test
```

#### 3.3.4 用例 4 要素生成

**前置条件生成：**

```python
def generate_precondition(test_case):
    """
    生成前置条件
    
    规则：
    1. 明确系统状态
    2. 明确数据状态
    3. 使用具体数值
    """
    # 示例
    return "商品库存=0，订单状态=待揽收，安全库存=0"
```

**操作步骤生成：**

```python
def generate_steps(test_case):
    """
    生成操作步骤
    
    规则：
    1. 每步一个动作
    2. 步骤有序号
    3. 步骤可独立执行
    """
    # 示例
    return [
        "步骤 1：在平台取消订单",
        "步骤 2：UpSeller 接收取消订单同步",
        "步骤 3：查看库存同步记录"
    ]
```

**预期结果生成：**

```python
def generate_expected_result(test_case):
    """
    生成预期结果
    
    规则：
    1. 必须明确具体
    2. 必须可验证
    3. 必须可观测
    4. 必须可复现
    
    禁止：
    - "系统处理正常"
    - "显示正确"
    - "数据合理"
    """
    # 示例
    return "创建库存推送任务，同步原因显示'取消订单：（待揽收）'，库存同步次数 +1"
```

**优先级分配算法：**

```python
def assign_priority(test_case):
    """
    优先级分配
    
    规则：
    P0: 核心交易/资金/订单/库存（40%）
    P1: 关键业务流（50%）
    P2: 展示类/体验优化（10%）
    """
    p0_keywords = ['支付', '订单', '库存', '金额', '扣减', '同步']
    p1_keywords = ['创建', '更新', '删除', '查询', '同步']
    
    if any(kw in test_case for kw in p0_keywords):
        return 'P0'
    elif any(kw in test_case for kw in p1_keywords):
        return 'P1'
    else:
        return 'P2'
```

### 3.4 OPML 生成引擎（OPML Generator）

#### 3.4.1 职责

- 构建 OPML XML 结构
- 处理 XML 转义字符
- 验证 XML 语法
- 优化文件大小

#### 3.4.2 XML 构建流程

```python
def build_opml(test_cases):
    """
    构建 OPML 文档
    """
    opml = ET.Element('opml', version='2.0')
    
    # 1. 创建 head
    head = ET.SubElement(opml, 'head')
    ET.SubElement(head, 'title').text = f"测试用例清单 - {project_name}"
    ET.SubElement(head, 'dateCreated').text = datetime.now().isoformat()
    ET.SubElement(head, 'ownerName').text = 'EconomistAI'
    
    # 2. 创建 body
    body = ET.SubElement(opml, 'body')
    root_outline = ET.SubElement(body, 'outline', text=f"{project_name} - 测试用例")
    
    # 3. 添加测试用例
    for module in test_cases.modules:
        module_outline = ET.SubElement(root_outline, 'outline', text=module.name)
        for case in module.cases:
            case_outline = ET.SubElement(module_outline, 'outline', text=f"{case.id} {case.name}")
            ET.SubElement(case_outline, 'outline', text=f"前置条件：{case.precondition}")
            
            steps_outline = ET.SubElement(case_outline, 'outline', text="操作步骤")
            for step in case.steps:
                ET.SubElement(steps_outline, 'outline', text=step)
            
            ET.SubElement(case_outline, 'outline', text=f"预期结果：{case.expected_result}")
            ET.SubElement(case_outline, 'outline', text=f"优先级：{case.priority}")
    
    # 4. 格式化输出
    xml_str = ET.tostring(opml, encoding='unicode')
    xml_str = minidom.parseString(xml_str).toprettyxml(indent="  ")
    
    return xml_str
```

#### 3.4.3 XML 转义规则

| 字符 | 转义后 | Python 处理 |
|------|--------|-------------|
| `<` | `&lt;` | `xml.sax.saxutils.escape()` |
| `>` | `&gt;` | `xml.sax.saxutils.escape()` |
| `'` | `&#39;` | `xml.sax.saxutils.escape(quote=True)` |
| `"` | `&quot;` | `xml.sax.saxutils.escape(quote=True)` |
| `&` | `&amp;` | 自动处理 |

```python
def escape_xml(text):
    """
    XML 转义处理
    """
    from xml.sax.saxutils import escape
    return escape(text, entities={"'": "&#39;", '"': "&quot;"})
```

### 3.5 质量校验引擎（Quality Checker）

#### 3.5.1 职责

- 规则检查
- 覆盖度验证
- 完整性确认
- 质量评分

#### 3.5.2 校验规则

**规则 1：用例结构完整性**

```python
def check_case_structure(case):
    """
    检查用例结构完整性
    """
    required_fields = ['id', 'name', 'precondition', 'steps', 'expected_result', 'priority']
    missing_fields = []
    
    for field in required_fields:
        if not hasattr(case, field) or not getattr(case, field):
            missing_fields.append(field)
    
    if missing_fields:
        return False, f"缺少字段：{missing_fields}"
    
    return True, "通过"
```

**规则 2：预期结果明确性**

```python
def check_expected_result_clarity(expected_result):
    """
    检查预期结果明确性
    """
    forbidden_words = ['正常', '正确', '合理', '无异常', '符合预期']
    
    for word in forbidden_words:
        if word in expected_result:
            return False, f"包含模糊词：{word}"
    
    # 检查是否包含具体数值或状态
    has_specific = any([
        '=' in expected_result,
        '提示' in expected_result,
        '返回' in expected_result,
        '显示' in expected_result,
    ])
    
    if not has_specific:
        return False, "预期结果不够具体"
    
    return True, "通过"
```

**规则 3：优先级分布合理性**

```python
def check_priority_distribution(test_cases):
    """
    检查优先级分布
    
    目标：
    P0: 40% (±10%)
    P1: 50% (±10%)
    P2: 10% (±5%)
    """
    total = len(test_cases)
    p0_count = sum(1 for case in test_cases if case.priority == 'P0')
    p1_count = sum(1 for case in test_cases if case.priority == 'P1')
    p2_count = sum(1 for case in test_cases if case.priority == 'P2')
    
    p0_ratio = p0_count / total
    p1_ratio = p1_count / total
    p2_ratio = p2_count / total
    
    issues = []
    
    if not (0.30 <= p0_ratio <= 0.50):
        issues.append(f"P0 占比{p0_ratio:.1%}，目标 30-50%")
    
    if not (0.40 <= p1_ratio <= 0.60):
        issues.append(f"P1 占比{p1_ratio:.1%}，目标 40-60%")
    
    if not (0.05 <= p2_ratio <= 0.15):
        issues.append(f"P2 占比{p2_ratio:.1%}，目标 5-15%")
    
    if issues:
        return False, issues
    
    return True, "通过"
```

**规则 4：边界值覆盖度**

```python
def check_boundary_coverage(test_cases):
    """
    检查边界值覆盖度
    
    必须覆盖：
    - 最小值
    - 最大值
    - 超界值（-1, +1）
    - 空值
    - 非法值
    """
    boundary_types = ['最小值', '最大值', '超界值', '空值', '非法值']
    covered = set()
    
    for case in test_cases:
        if '最小值' in case.precondition or 'min' in case.precondition.lower():
            covered.add('最小值')
        if '最大值' in case.precondition or 'max' in case.precondition.lower():
            covered.add('最大值')
        if '超界' in case.precondition or '超出' in case.precondition:
            covered.add('超界值')
        if '空值' in case.precondition or '不填' in case.precondition:
            covered.add('空值')
        if '非法' in case.precondition or '错误' in case.precondition:
            covered.add('非法值')
    
    missing = set(boundary_types) - covered
    
    if missing:
        return False, f"缺少边界覆盖：{missing}"
    
    return True, "通过"
```

#### 3.5.3 质量评分模型

```python
def calculate_quality_score(test_cases, check_results):
    """
    计算质量评分（0-100 分）
    
    维度：
    - 结构完整性（30 分）
    - 预期明确性（30 分）
    - 优先级分布（15 分）
    - 边界覆盖度（15 分）
    - 异常场景覆盖（10 分）
    """
    score = 0
    
    # 结构完整性
    structure_pass = sum(1 for r in check_results if r['type'] == 'structure' and r['pass'])
    score += (structure_pass / len([r for r in check_results if r['type'] == 'structure'])) * 30
    
    # 预期明确性
    clarity_pass = sum(1 for r in check_results if r['type'] == 'clarity' and r['pass'])
    score += (clarity_pass / len([r for check_results if r['type'] == 'clarity'])) * 30
    
    # 优先级分布
    if any(r['type'] == 'priority' and r['pass'] for r in check_results):
        score += 15
    
    # 边界覆盖度
    if any(r['type'] == 'boundary' and r['pass'] for r in check_results):
        score += 15
    
    # 异常场景覆盖
    if any(r['type'] == 'exception' and r['pass'] for r in check_results):
        score += 10
    
    return round(score, 2)
```

---

## 4. 数据模型

### 4.1 核心数据模型

#### 4.1.1 TestCase（测试用例）

```python
@dataclass
class TestCase:
    """测试用例数据模型"""
    
    id: str                          # 用例编号（如 COS-001）
    name: str                        # 用例名称
    module: str                      # 所属模块
    precondition: str                # 前置条件
    steps: List[str]                 # 操作步骤列表
    expected_result: str             # 预期结果
    priority: str                    # 优先级（P0/P1/P2）
    data_type: str = '合法数据'      # 数据类型（合法/边界/非法/极端/历史）
    tags: List[str] = field(default_factory=list)  # 标签
    created_at: datetime = field(default_factory=datetime.now)
    updated_at: datetime = field(default_factory=datetime.now)
    
    def validate(self) -> Tuple[bool, List[str]]:
        """验证用例有效性"""
        issues = []
        
        if not self.id:
            issues.append("缺少用例编号")
        
        if not self.name:
            issues.append("缺少用例名称")
        
        if not self.precondition:
            issues.append("缺少前置条件")
        
        if not self.steps or len(self.steps) == 0:
            issues.append("缺少操作步骤")
        
        if not self.expected_result:
            issues.append("缺少预期结果")
        
        if self.priority not in ['P0', 'P1', 'P2']:
            issues.append(f"无效的优先级：{self.priority}")
        
        return (len(issues) == 0, issues)
```

#### 4.1.2 TestModule（测试模块）

```python
@dataclass
class TestModule:
    """测试模块数据模型"""
    
    name: str                        # 模块名称
    description: str                 # 模块描述
    cases: List[TestCase]            # 用例列表
    parent: Optional[str] = None     # 父模块名称
    order: int = 0                   # 显示顺序
    
    def add_case(self, case: TestCase):
        """添加用例"""
        self.cases.append(case)
    
    def get_case_count(self) -> int:
        """获取用例数量"""
        return len(self.cases)
    
    def get_priority_distribution(self) -> Dict[str, int]:
        """获取优先级分布"""
        dist = {'P0': 0, 'P1': 0, 'P2': 0}
        for case in self.cases:
            dist[case.priority] += 1
        return dist
```

#### 4.1.3 TestProject（测试项目）

```python
@dataclass
class TestProject:
    """测试项目数据模型"""
    
    name: str                        # 项目名称
    version: str                     # 版本
    modules: List[TestModule]        # 模块列表
    created_at: datetime = field(default_factory=datetime.now)
    created_by: str = 'EconomistAI'
    
    def get_total_cases(self) -> int:
        """获取总用例数"""
        return sum(m.get_case_count() for m in self.modules)
    
    def get_all_cases(self) -> List[TestCase]:
        """获取所有用例"""
        cases = []
        for module in self.modules:
            cases.extend(module.cases)
        return cases
```

### 4.2 配置数据模型

#### 4.2.1 SkillConfig（技能配置）

```python
@dataclass
class SkillConfig:
    """技能配置数据模型"""
    
    # 输出配置
    output_format: str = 'opml'     # 输出格式（opml/markdown/json）
    output_dir: str = '/root/.openclaw/workspace/test-cases'
    
    # 渠道配置
    channel_priority: List[str] = field(default_factory=lambda: ['feishu', 'other'])
    
    # 质量配置
    min_quality_score: float = 80.0  # 最低质量评分
    enable_validation: bool = True   # 启用质量校验
    
    # 性能配置
    max_cases_per_request: int = 200  # 单次请求最大用例数
    timeout_seconds: int = 180        # 超时时间（秒）
    
    # 日志配置
    log_level: str = 'INFO'
    log_file: str = '/root/.openclaw/logs/test-case-generator.log'
```

---

## 5. 测试用例设计规范

### 5.1 用例设计原则

#### 5.1.1 一用例一验证点

**定义：** 每条测试用例仅验证一个核心逻辑点

**理论依据：** 单一职责原则（Single Responsibility Principle）

**实现方式：**
```python
# 错误示例
def test_login():
    """一个用例测多个逻辑"""
    input_username("test")
    input_password("123456")
    click_login()
    assert page.url == "/home"  # 验证点 1：跳转
    assert page.has_text("Welcome")  # 验证点 2：显示欢迎
    assert user.is_logged_in()  # 验证点 3：登录状态

# 正确示例
def test_login_redirect():
    """仅验证跳转"""
    input_username("test")
    input_password("123456")
    click_login()
    assert page.url == "/home"

def test_login_welcome_message():
    """仅验证欢迎消息"""
    login("test", "123456")
    assert page.has_text("Welcome")

def test_login_status():
    """仅验证登录状态"""
    login("test", "123456")
    assert user.is_logged_in()
```

#### 5.1.2 预期结果 SMART 原则

**S - Specific（具体的）**
```
❌ 错误：系统处理正常
✅ 正确：页面提示"库存不足"，接口返回 code=4001
```

**M - Measurable（可测量的）**
```
❌ 错误：响应时间合理
✅ 正确：接口响应时间 < 200ms
```

**A - Achievable（可实现的）**
```
❌ 错误：系统永不崩溃
✅ 正确：系统在 1000 并发下稳定运行
```

**R - Relevant（相关的）**
```
❌ 错误：验证数据库连接（与业务无关）
✅ 正确：验证订单创建成功（与业务相关）
```

**T - Traceable（可追溯的）**
```
❌ 错误：数据正确
✅ 正确：数据库 orders 表新增一条记录，id=12345
```

### 5.2 测试数据分类

#### 5.2.1 合法数据（Valid Data）

**定义：** 符合业务规则、可正常流转的数据

**设计要点：**
- 类型正确（数字、字符串、日期等）
- 范围合理（最小值~最大值）
- 长度合规（字符数限制内）
- 格式正确（手机号、邮箱等）

**示例：**
```python
valid_data = {
    'amount': 100.00,          # 金额：数字，2 位小数
    'quantity': 50,            # 数量：整数
    'phone': '13800138000',    # 手机号：11 位数字
    'email': 'test@example.com',  # 邮箱：标准格式
    'date': '2026-04-15',      # 日期：YYYY-MM-DD
}
```

#### 5.2.2 边界数据（Boundary Data）

**定义：** 刚好达到上下限的数据

**覆盖策略：**
```python
boundary_values = {
    'min': 1,                  # 最小值
    'max': 1000,               # 最大值
    'min-1': 0,                # 最小值 -1（超界）
    'max+1': 1001,             # 最大值 +1（超界）
    'empty': '',               # 空值
    'null': None,              # 空值
}
```

**示例用例：**
```
BC-001 数量=0（最小值 -1）
BC-002 数量=1（最小值）
BC-003 数量=999（最大值 -1）
BC-004 数量=1000（最大值）
BC-005 数量=1001（最大值 +1）
```

#### 5.2.3 非法数据（Invalid Data）

**定义：** 不符合规则但可能被输入的数据

**覆盖类型：**
```python
invalid_data = {
    'type_mismatch': 'abc',    # 类型错误（数字字段输入文字）
    'special_chars': '@#$%',   # 特殊字符
    'sql_injection': "DROP TABLE users",  # SQL 注入
    'xss': '<script>alert(1)</script>',  # XSS 攻击
    'negative': -100,          # 负数（不允许负数的字段）
    'decimal': 100.999,        # 小数（不允许小数的字段）
}
```

#### 5.2.4 极端数据（Extreme Data）

**定义：** 真实场景极少出现但系统必须能承受的数据

**示例：**
```python
extreme_data = {
    'single_sku_1000_variants': '单商品 1000 个 SKU',
    'import_100k_records': '单次导入 10 万条记录',
    'url_2000_chars': '图片 URL 超长（>2000 字符）',
    'api_response_10mb': '第三方接口返回>10MB',
    'concurrent_10k_requests': '并发 1 万请求/秒',
}
```

#### 5.2.5 历史异常数据（Historical Anomaly Data）

**定义：** 历史版本遗留的数据异常

**示例：**
```python
historical_anomaly_data = {
    'old_format': '旧版本未限制长度（字段值超长）',
    'missing_default': '旧数据无默认值（新代码要求必填）',
    'null_field': '旧数据字段为 null（新代码不允许 null）',
    'enum_changed': '状态枚举变更后未迁移（旧状态值不存在）',
    'format_mismatch': '旧数据格式不匹配（日期格式变更）',
}
```

### 5.3 优先级分配规则

#### 5.3.1 P0 优先级（核心交易/资金/订单/库存）

**特征：**
- 涉及金钱交易
- 涉及订单创建/支付/退款
- 涉及库存扣减/同步
- 涉及金额计算
- 直接影响收入、资金安全

**示例场景：**
```
- 支付失败
- 订单无法创建
- 库存扣减错误
- 金额计算错误
- 财务对账失败
```

**占比目标：** 40% (±10%)

#### 5.3.2 P1 优先级（关键业务流）

**特征：**
- 数据同步功能
- 核心创建功能
- 导致系统无法使用的问题
- 主要功能流程中断

**示例场景：**
```
- 数据同步失败
- 用户无法登录
- 核心功能不可用
- 订单状态流转错误
```

**占比目标：** 50% (±10%)

#### 5.3.3 P2 优先级（展示类/体验优化）

**特征：**
- 页面文案错误
- 样式、布局问题
- 非核心页面显示
- 按钮位置不美观

**示例场景：**
```
- 文案错误
- 样式错乱
- 图标颜色不对
- 提示语不友好
```

**占比目标：** 10% (±5%)

---

## 6. 工具链集成

### 6.1 文件系统工具

#### 6.1.1 本地文件操作

```python
class FileSystem:
    """文件系统工具"""
    
    def __init__(self, base_dir: str):
        self.base_dir = base_dir
    
    def save_file(self, filename: str, content: str) -> str:
        """
        保存文件
        
        Args:
            filename: 文件名
            content: 文件内容
        
        Returns:
            文件完整路径
        """
        # 确保目录存在
        os.makedirs(self.base_dir, exist_ok=True)
        
        # 生成完整路径
        file_path = os.path.join(self.base_dir, filename)
        
        # 写入文件
        with open(file_path, 'w', encoding='utf-8') as f:
            f.write(content)
        
        return file_path
    
    def read_file(self, filename: str) -> str:
        """读取文件"""
        file_path = os.path.join(self.base_dir, filename)
        with open(file_path, 'r', encoding='utf-8') as f:
            return f.read()
    
    def file_exists(self, filename: str) -> bool:
        """检查文件是否存在"""
        file_path = os.path.join(self.base_dir, filename)
        return os.path.exists(file_path)
```

### 6.2 消息工具

#### 6.2.1 飞书消息发送

```python
class MessageTool:
    """消息工具"""
    
    def send_file(self, target: str, file_path: str, message: str) -> dict:
        """
        发送文件到飞书聊天
        
        Args:
            target: 目标用户/频道
            file_path: 文件路径
            message: 附加消息
        
        Returns:
            发送结果
        """
        return {
            'action': 'send',
            'target': target,
            'filePath': file_path,
            'message': message
        }
    
    def send_text(self, target: str, message: str) -> dict:
        """发送文本消息"""
        return {
            'action': 'send',
            'target': target,
            'message': message
        }
```

### 6.3 飞书文档工具

#### 6.3.1 云盘文件上传

```python
class FeishuDoc:
    """飞书文档工具"""
    
    def upload_file(self, file_path: str, filename: str) -> dict:
        """
        上传文件到飞书云盘
        
        Args:
            file_path: 本地文件路径
            filename: 云盘文件名
        
        Returns:
            上传结果（包含 file_token）
        """
        # 实际调用 feishu_doc action=upload_file
        return {
            'action': 'upload_file',
            'file_path': file_path,
            'filename': filename
        }
    
    def create_doc(self, title: str) -> dict:
        """创建文档"""
        return {
            'action': 'create',
            'title': title
        }
    
    def write_doc(self, doc_token: str, content: str) -> dict:
        """写入文档内容"""
        return {
            'action': 'write',
            'doc_token': doc_token,
            'content': content
        }
```

### 6.4 工具调用时序

```
用户        技能         FileSystem      MessageTool      FeishuDoc
 │           │              │                │                │
 │──请求────>│              │                │                │
 │           │──保存文件───>│                │                │
 │           │<──路径───────│                │                │
 │           │              │                │                │
 │           │──渠道判断───>│                │                │
 │           │              │                │                │
 │           │──飞书渠道？──┼───────────────>│                │
 │           │              │                │                │
 │           │是            │                │                │
 │           │──发送文件───────────────────>│                │
 │           │<──成功───────────────────────│                │
 │           │              │                │                │
 │           │否            │                │                │
 │           │──上传云盘───────────────────────────────────>│
 │           │<──file_token─────────────────────────────────│
 │           │──创建文档───────────────────────────────────>│
 │           │<──doc_token──────────────────────────────────│
 │           │──发送链接──────────────────>│                │
 │           │<──成功──────────────────────│                │
 │           │              │                │                │
 │<─通知─────│              │                │                │
```

---

## 7. 文件输出机制

### 7.1 输出策略

#### 7.1.1 渠道自适应

```python
class OutputDispatcher:
    """输出调度器"""
    
    def __init__(self, channel: str):
        self.channel = channel
    
    def dispatch(self, file_path: str, message: str):
        """
        调度文件输出
        
        Args:
            file_path: 文件路径
            message: 附加消息
        """
        if self.channel == 'feishu':
            # 飞书渠道：直接发送文件
            return self._send_via_message(file_path, message)
        else:
            # 其他渠道：上传云盘 + 创建文档
            return self._upload_and_create_doc(file_path, message)
    
    def _send_via_message(self, file_path: str, message: str):
        """通过消息工具直接发送文件"""
        return MessageTool().send_file(
            target='current_chat',
            file_path=file_path,
            message=message
        )
    
    def _upload_and_create_doc(self, file_path: str, message: str):
        """上传云盘并创建文档"""
        # 1. 上传文件
        upload_result = FeishuDoc().upload_file(
            file_path=file_path,
            filename=os.path.basename(file_path)
        )
        file_token = upload_result['file_token']
        
        # 2. 创建文档
        create_result = FeishuDoc().create_doc(
            title=f"测试用例清单 - {os.path.basename(file_path)}"
        )
        doc_token = create_result['doc_token']
        
        # 3. 写入文档内容
        FeishuDoc().write_doc(
            doc_token=doc_token,
            content=f"# 测试用例清单\n\n## 📎 文件下载\n\n[点击此处下载]({file_token})"
        )
        
        # 4. 发送文档链接
        return MessageTool().send_text(
            target='current_chat',
            message=f"✅ 测试用例已生成！\n\n📄 文档链接：https://feishu.cn/docx/{doc_token}"
        )
```

### 7.2 文件命名规范

```python
def generate_filename(project_name: str, date: datetime, format: str = 'opml') -> str:
    """
    生成文件名
    
    格式：test-cases-{项目名}-{日期}.{格式}
    
    示例：
    - test-cases-order-cancel-2026-04-15.opml
    - test-cases-payment-2026-04-15.md
    """
    # 清理项目名（移除特殊字符）
    safe_name = re.sub(r'[^\w\-]', '-', project_name)
    
    # 生成文件名
    date_str = date.strftime('%Y-%m-%d')
    filename = f"test-cases-{safe_name}-{date_str}.{format}"
    
    return filename
```

### 7.3 文件大小优化

```python
def optimize_opml_size(opml_content: str) -> str:
    """
    优化 OPML 文件大小
    
    策略：
    1. 移除多余空白
    2. 压缩 XML 格式
    3. 移除注释
    """
    # 1. 移除 XML 声明前的空白
    opml_content = opml_content.strip()
    
    # 2. 移除多余空行
    opml_content = re.sub(r'\n\s*\n', '\n', opml_content)
    
    # 3. 移除注释
    opml_content = re.sub(r'<!--.*?-->', '', opml_content, flags=re.DOTALL)
    
    return opml_content
```

---

## 8. 质量保障体系

### 8.1 质量检查清单

#### 8.1.1 生成前检查

```python
def pre_generation_check(requirement: dict) -> Tuple[bool, List[str]]:
    """
    生成前检查
    
    检查项：
    - 需求理解准确
    - 功能点提取完整
    - 业务规则识别正确
    - 边界条件明确
    """
    issues = []
    
    # 1. 检查需求内容
    if not requirement.get('text') and not requirement.get('attachments'):
        issues.append("缺少需求内容（文本或附件）")
    
    # 2. 检查功能点
    if len(requirement.get('function_points', [])) == 0:
        issues.append("未提取到功能点")
    
    # 3. 检查业务规则
    if len(requirement.get('business_rules', [])) == 0:
        issues.append("未识别到业务规则")
    
    return (len(issues) == 0, issues)
```

#### 8.1.2 生成中检查

```python
def during_generation_check(test_cases: List[TestCase]) -> Tuple[bool, List[str]]:
    """
    生成中检查
    
    检查项：
    - 一用例一验证点
    - 预期结果明确
    - 边界值覆盖
    - 异常场景覆盖
    """
    issues = []
    
    for case in test_cases:
        # 1. 检查一用例一验证点
        if len(case.expected_result.split('，')) > 2:
            issues.append(f"{case.id}: 预期结果包含多个验证点")
        
        # 2. 检查预期结果明确性
        forbidden_words = ['正常', '正确', '合理', '无异常']
        for word in forbidden_words:
            if word in case.expected_result:
                issues.append(f"{case.id}: 预期结果包含模糊词'{word}'")
    
    # 3. 检查边界值覆盖
    boundary_types = ['最小值', '最大值', '超界值', '空值', '非法值']
    covered = set()
    for case in test_cases:
        for bt in boundary_types:
            if bt in case.precondition:
                covered.add(bt)
    
    missing = set(boundary_types) - covered
    if missing:
        issues.append(f"缺少边界覆盖：{missing}")
    
    return (len(issues) == 0, issues)
```

#### 8.1.3 生成后检查

```python
def post_generation_check(opml_content: str, test_cases: List[TestCase]) -> Tuple[bool, List[str]]:
    """
    生成后检查
    
    检查项：
    - OPML 格式正确
    - XML 语法无误
    - 用例编号唯一
    - 优先级分布合理
    """
    issues = []
    
    # 1. 检查 OPML 格式
    try:
        minidom.parseString(opml_content)
    except Exception as e:
        issues.append(f"OPML 格式错误：{str(e)}")
    
    # 2. 检查用例编号唯一性
    case_ids = [case.id for case in test_cases]
    duplicates = [id for id in case_ids if case_ids.count(id) > 1]
    if duplicates:
        issues.append(f"用例编号重复：{set(duplicates)}")
    
    # 3. 检查优先级分布
    p0_count = sum(1 for case in test_cases if case.priority == 'P0')
    p1_count = sum(1 for case in test_cases if case.priority == 'P1')
    p2_count = sum(1 for case in test_cases if case.priority == 'P2')
    total = len(test_cases)
    
    if not (0.30 <= p0_count/total <= 0.50):
        issues.append(f"P0 占比{p0_count/total:.1%}，目标 30-50%")
    
    if not (0.40 <= p1_count/total <= 0.60):
        issues.append(f"P1 占比{p1_count/total:.1%}，目标 40-60%")
    
    return (len(issues) == 0, issues)
```

### 8.2 质量评分模型

```python
class QualityScorer:
    """质量评分器"""
    
    def __init__(self):
        self.weights = {
            'structure': 0.30,      # 结构完整性 30%
            'clarity': 0.30,        # 预期明确性 30%
            'priority': 0.15,       # 优先级分布 15%
            'boundary': 0.15,       # 边界覆盖度 15%
            'exception': 0.10,      # 异常场景覆盖 10%
        }
    
    def score(self, test_cases: List[TestCase], check_results: List[dict]) -> float:
        """
        计算质量评分（0-100 分）
        """
        total_score = 0.0
        
        # 1. 结构完整性
        structure_score = self._calculate_structure_score(test_cases)
        total_score += structure_score * self.weights['structure']
        
        # 2. 预期明确性
        clarity_score = self._calculate_clarity_score(test_cases)
        total_score += clarity_score * self.weights['clarity']
        
        # 3. 优先级分布
        priority_score = self._calculate_priority_score(test_cases)
        total_score += priority_score * self.weights['priority']
        
        # 4. 边界覆盖度
        boundary_score = self._calculate_boundary_score(test_cases)
        total_score += boundary_score * self.weights['boundary']
        
        # 5. 异常场景覆盖
        exception_score = self._calculate_exception_score(test_cases)
        total_score += exception_score * self.weights['exception']
        
        return round(total_score, 2)
    
    def _calculate_structure_score(self, test_cases: List[TestCase]) -> float:
        """计算结构完整性得分"""
        valid_count = sum(1 for case in test_cases if case.validate()[0])
        return valid_count / len(test_cases) if test_cases else 0.0
    
    def _calculate_clarity_score(self, test_cases: List[TestCase]) -> float:
        """计算预期明确性得分"""
        clear_count = 0
        forbidden_words = ['正常', '正确', '合理', '无异常']
        
        for case in test_cases:
            is_clear = True
            for word in forbidden_words:
                if word in case.expected_result:
                    is_clear = False
                    break
            
            if is_clear:
                clear_count += 1
        
        return clear_count / len(test_cases) if test_cases else 0.0
    
    def _calculate_priority_score(self, test_cases: List[TestCase]) -> float:
        """计算优先级分布得分"""
        if not test_cases:
            return 0.0
        
        p0_ratio = sum(1 for case in test_cases if case.priority == 'P0') / len(test_cases)
        p1_ratio = sum(1 for case in test_cases if case.priority == 'P1') / len(test_cases)
        
        # 理想范围：P0 30-50%, P1 40-60%
        p0_score = 1.0 if 0.30 <= p0_ratio <= 0.50 else max(0, 1.0 - abs(p0_ratio - 0.40) * 5)
        p1_score = 1.0 if 0.40 <= p1_ratio <= 0.60 else max(0, 1.0 - abs(p1_ratio - 0.50) * 5)
        
        return (p0_score + p1_score) / 2
    
    def _calculate_boundary_score(self, test_cases: List[TestCase]) -> float:
        """计算边界覆盖度得分"""
        boundary_types = ['最小值', '最大值', '超界值', '空值', '非法值']
        covered = set()
        
        for case in test_cases:
            for bt in boundary_types:
                if bt in case.precondition:
                    covered.add(bt)
        
        return len(covered) / len(boundary_types)
    
    def _calculate_exception_score(self, test_cases: List[TestCase]) -> float:
        """计算异常场景覆盖得分"""
        exception_keywords = ['超时', '错误码', '空字段', '弱网', '重试', '幂等']
        covered = set()
        
        for case in test_cases:
            for kw in exception_keywords:
                if kw in case.name or kw in case.precondition:
                    covered.add(kw)
        
        return len(covered) / len(exception_keywords)
```

---

## 9. 性能优化策略

### 9.1 响应时间优化

#### 9.1.1 性能目标

| 用例数量 | 目标响应时间 | 实际响应时间 | 优化策略 |
|----------|--------------|--------------|----------|
| < 20 条 | < 30 秒 | ~15 秒 | 基础生成 |
| 20-50 条 | < 60 秒 | ~30 秒 | 并行处理 |
| 50-100 条 | < 120 秒 | ~60 秒 | 增量生成 |
| > 100 条 | < 180 秒 | ~90 秒 | 分批处理 |

#### 9.1.2 优化技术

**技术 1：并行处理**

```python
def generate_cases_parallel(function_points: List[dict]) -> List[TestCase]:
    """
    并行生成用例
    
    使用 ThreadPoolExecutor 并行处理多个功能点
    """
    from concurrent.futures import ThreadPoolExecutor
    
    test_cases = []
    
    with ThreadPoolExecutor(max_workers=5) as executor:
        futures = [executor.submit(generate_cases_for_point, fp) for fp in function_points]
        
        for future in futures:
            test_cases.extend(future.result())
    
    return test_cases
```

**技术 2：增量生成**

```python
def generate_cases_incremental(existing_cases: List[TestCase], new_requirements: dict) -> List[TestCase]:
    """
    增量生成用例
    
    仅生成新增功能点的用例，复用已有用例
    """
    # 1. 识别新增功能点
    new_function_points = identify_new_points(existing_cases, new_requirements)
    
    # 2. 仅生成新增用例
    new_cases = generate_cases_for_points(new_function_points)
    
    # 3. 合并
    return existing_cases + new_cases
```

**技术 3：缓存机制**

```python
from functools import lru_cache

@lru_cache(maxsize=100)
def get_case_template(case_type: str) -> dict:
    """
    缓存用例模板
    
    避免重复生成相同类型的用例模板
    """
    templates = {
        'boundary': {
            'precondition': '输入{field}={value}',
            'steps': ['步骤 1：输入数据', '步骤 2：提交', '步骤 3：验证结果'],
            'expected_result': '提示"{message}"'
        },
        # ... 其他模板
    }
    return templates.get(case_type, {})
```

### 9.2 内存优化

#### 9.2.1 流式生成

```python
def generate_opml_streaming(test_cases: Iterator[TestCase], output_file: str):
    """
    流式生成 OPML
    
    避免一次性加载所有用例到内存
    """
    with open(output_file, 'w', encoding='utf-8') as f:
        # 1. 写入头部
        f.write('<?xml version="1.0" encoding="UTF-8"?>\n')
        f.write('<opml version="2.0">\n')
        f.write('  <head>\n')
        f.write('    <title>测试用例清单</title>\n')
        f.write('  </head>\n')
        f.write('  <body>\n')
        
        # 2. 流式写入用例
        for case in test_cases:
            f.write(f'    <outline text="{case.id} {case.name}">\n')
            f.write(f'      <outline text="前置条件：{case.precondition}"/>\n')
            # ... 其他字段
            f.write('    </outline>\n')
        
        # 3. 写入尾部
        f.write('  </body>\n')
        f.write('</opml>\n')
```

#### 9.2.2 垃圾回收

```python
import gc

def generate_large_test_suite(requirements: dict):
    """
    生成大型测试套件
    
    定期触发垃圾回收，避免内存泄漏
    """
    test_cases = []
    
    for i, requirement in enumerate(requirements):
        cases = generate_cases_for_requirement(requirement)
        test_cases.extend(cases)
        
        # 每处理 100 个用例，触发垃圾回收
        if i % 100 == 0:
            gc.collect()
    
    return test_cases
```

### 9.3 网络优化

#### 9.3.1 批量上传

```python
def upload_files_batch(file_paths: List[str], batch_size: int = 5):
    """
    批量上传文件
    
    减少网络请求次数
    """
    results = []
    
    for i in range(0, len(file_paths), batch_size):
        batch = file_paths[i:i+batch_size]
        batch_results = upload_batch(batch)
        results.extend(batch_results)
    
    return results
```

---

## 10. 安全与合规

### 10.1 数据安全

#### 10.1.1 敏感数据脱敏

```python
def mask_sensitive_data(data: dict) -> dict:
    """
    敏感数据脱敏
    
    脱敏规则：
    - 手机号：138****8000
    - 身份证：110101********1234
    - 邮箱：t**t@example.com
    - 银行卡：6222 **** **** 1234
    """
    masked = {}
    
    for key, value in data.items():
        if 'phone' in key.lower():
            masked[key] = re.sub(r'(\d{3})\d{4}(\d{4})', r'\1****\2', value)
        elif 'id_card' in key.lower() or 'identity' in key.lower():
            masked[key] = re.sub(r'(\d{6})\d{8}(\d{4})', r'\1********\2', value)
        elif 'email' in key.lower():
            masked[key] = re.sub(r'(\w)[\w.]*(@[\w.]+)', r'\1***\2', value)
        elif 'bank_card' in key.lower() or 'card' in key.lower():
            masked[key] = re.sub(r'(\d{4})\d{4}(\d{4})(\d{4})', r'\1 **** \2 \3', value)
        else:
            masked[key] = value
    
    return masked
```

#### 10.1.2 测试数据生成

```python
def generate_test_data(field_type: str) -> str:
    """
    生成测试数据（不使用真实数据）
    
    规则：
    - 使用 faker 库生成假数据
    - 不使用真实用户信息
    - 不暴露系统内部结构
    """
    from faker import Faker
    fake = Faker('zh_CN')
    
    if field_type == 'phone':
        return fake.phone_number()
    elif field_type == 'email':
        return fake.email()
    elif field_type == 'name':
        return fake.name()
    elif field_type == 'address':
        return fake.address()
    elif field_type == 'id_card':
        return fake.ssn()
    else:
        return fake.word()
```

### 10.2 访问控制

#### 10.2.1 权限验证

```python
def verify_permission(user_id: str, action: str) -> bool:
    """
    验证用户权限
    
    权限级别：
    - read: 读取测试用例
    - write: 生成测试用例
    - delete: 删除测试用例
    - admin: 管理配置
    """
    # 从配置中读取用户权限
    user_permissions = get_user_permissions(user_id)
    
    return action in user_permissions
```

### 10.3 审计日志

#### 10.3.1 操作日志

```python
def log_operation(user_id: str, action: str, details: dict):
    """
    记录操作日志
    
    日志内容：
    - 操作用户
    - 操作类型
    - 操作时间
    - 操作详情
    - 操作结果
    """
    log_entry = {
        'timestamp': datetime.now().isoformat(),
        'user_id': user_id,
        'action': action,
        'details': details,
        'result': 'success'  # or 'failure'
    }
    
    # 写入日志文件
    with open('/root/.openclaw/logs/test-case-generator.log', 'a', encoding='utf-8') as f:
        f.write(json.dumps(log_entry, ensure_ascii=False) + '\n')
```

---

## 11. 扩展性设计

### 11.1 插件机制

#### 11.1.1 插件接口

```python
class TestCaseGeneratorPlugin:
    """测试用例生成插件接口"""
    
    def get_name(self) -> str:
        """获取插件名称"""
        raise NotImplementedError
    
    def get_version(self) -> str:
        """获取插件版本"""
        raise NotImplementedError
    
    def generate_cases(self, requirement: dict) -> List[TestCase]:
        """生成测试用例"""
        raise NotImplementedError
    
    def validate_cases(self, test_cases: List[TestCase]) -> List[str]:
        """验证测试用例"""
        raise NotImplementedError
```

#### 11.1.2 插件注册

```python
class PluginRegistry:
    """插件注册表"""
    
    def __init__(self):
        self.plugins = {}
    
    def register(self, plugin: TestCaseGeneratorPlugin):
        """注册插件"""
        self.plugins[plugin.get_name()] = plugin
    
    def get_plugin(self, name: str) -> Optional[TestCaseGeneratorPlugin]:
        """获取插件"""
        return self.plugins.get(name)
    
    def list_plugins(self) -> List[str]:
        """列出所有插件"""
        return list(self.plugins.keys())
```

### 11.2 模板机制

#### 11.2.1 用例模板

```python
class TestCaseTemplate:
    """测试用例模板"""
    
    def __init__(self, template_id: str, template: dict):
        self.template_id = template_id
        self.template = template
    
    def render(self, context: dict) -> TestCase:
        """
        渲染模板
        
        Args:
            context: 上下文数据
        
        Returns:
            测试用例
        """
        return TestCase(
            id=context.get('case_id'),
            name=self.template['name'].format(**context),
            precondition=self.template['precondition'].format(**context),
            steps=[step.format(**context) for step in self.template['steps']],
            expected_result=self.template['expected_result'].format(**context),
            priority=context.get('priority', 'P1')
        )
```

### 11.3 规则引擎

#### 11.3.1 规则定义

```python
@dataclass
class TestCaseRule:
    """测试用例规则"""
    
    rule_id: str
    name: str
    description: str
    condition: Callable[[TestCase], bool]
    action: Callable[[TestCase], TestCase]
    priority: int = 0
```

#### 11.3.2 规则执行

```python
class RuleEngine:
    """规则引擎"""
    
    def __init__(self):
        self.rules = []
    
    def add_rule(self, rule: TestCaseRule):
        """添加规则"""
        self.rules.append(rule)
        # 按优先级排序
        self.rules.sort(key=lambda r: r.priority, reverse=True)
    
    def apply_rules(self, test_case: TestCase) -> TestCase:
        """应用规则"""
        for rule in self.rules:
            if rule.condition(test_case):
                test_case = rule.action(test_case)
        return test_case
```

---

## 12. 运维与监控

### 12.1 监控指标

#### 12.1.1 性能指标

| 指标 | 说明 | 告警阈值 |
|------|------|----------|
| 响应时间 | 单次请求平均响应时间 | > 180 秒 |
| 用例生成速率 | 每秒生成用例数 | < 1 条/秒 |
| 文件保存成功率 | 文件保存成功比例 | < 95% |
| 渠道发送成功率 | 消息/文件发送成功比例 | < 95% |

#### 12.1.2 质量指标

| 指标 | 说明 | 告警阈值 |
|------|------|----------|
| 用例通过率 | 质量检查通过率 | < 80% |
| 预期明确率 | 预期结果明确比例 | < 95% |
| 边界覆盖率 | 边界值覆盖比例 | < 90% |
| 异常场景覆盖率 | 异常场景覆盖比例 | < 85% |

### 12.2 日志系统

#### 12.2.1 日志级别

```python
import logging

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    handlers=[
        logging.FileHandler('/root/.openclaw/logs/test-case-generator.log'),
        logging.StreamHandler()
    ]
)

logger = logging.getLogger('test-case-generator')
```

#### 12.2.2 日志内容

```python
def log_request(request_id: str, request: dict):
    """记录请求日志"""
    logger.info(f"[{request_id}] 收到请求：channel={request.get('channel')}, user={request.get('user_id')}")

def log_generation_start(request_id: str, function_points_count: int):
    """记录生成开始日志"""
    logger.info(f"[{request_id}] 开始生成用例：功能点数量={function_points_count}")

def log_generation_complete(request_id: str, cases_count: int, duration: float):
    """记录生成完成日志"""
    logger.info(f"[{request_id}] 生成完成：用例数量={cases_count}, 耗时={duration:.2f}秒")

def log_quality_check(request_id: str, score: float, issues: List[str]):
    """记录质量检查日志"""
    logger.info(f"[{request_id}] 质量检查：评分={score}, 问题数量={len(issues)}")
    if issues:
        for issue in issues:
            logger.warning(f"[{request_id}] 质量问题：{issue}")

def log_output(request_id: str, channel: str, file_path: str):
    """记录输出日志"""
    logger.info(f"[{request_id}] 文件输出：渠道={channel}, 路径={file_path}")
```

### 12.3 告警机制

#### 12.3.1 告警规则

```python
class AlertRule:
    """告警规则"""
    
    def __init__(self, name: str, condition: Callable[[dict], bool], action: Callable[[dict], None]):
        self.name = name
        self.condition = condition
        self.action = action
    
    def check(self, metrics: dict) -> bool:
        """检查是否触发告警"""
        if self.condition(metrics):
            self.action(metrics)
            return True
        return False
```

#### 12.3.2 告警动作

```python
def send_alert_email(subject: str, message: str):
    """发送邮件告警"""
    # 实现邮件发送逻辑
    pass

def send_alert_message(message: str):
    """发送消息告警"""
    # 实现消息发送逻辑
    pass

def log_alert(alert_type: str, details: dict):
    """记录告警日志"""
    logger.error(f"[ALERT] {alert_type}: {json.dumps(details, ensure_ascii=False)}")
```

---

## 13. 最佳实践

### 13.1 用例设计最佳实践

#### 13.1.1 前置条件编写

**好的前置条件：**
```
✅ 商品库存=0，订单状态=待揽收，安全库存=0
✅ 用户已登录，账户余额=1000 元
✅ 订单创建时间=2026-04-15 10:00:00
```

**差的前置条件：**
```
❌ 正常状态
❌ 有库存
❌ 用户已登录
```

#### 13.1.2 操作步骤编写

**好的操作步骤：**
```
✅ 步骤 1：在平台取消订单
✅ 步骤 2：UpSeller 接收取消订单同步
✅ 步骤 3：查看库存同步记录
```

**差的操作步骤：**
```
❌ 步骤 1：取消订单并查看结果
❌ 步骤 2：验证系统正常
```

#### 13.1.3 预期结果编写

**好的预期结果：**
```
✅ 创建库存推送任务，同步原因显示"取消订单：（待揽收）"，库存同步次数 +1
✅ 页面提示"库存不足"，接口返回 code=4001
✅ 订单状态从"待支付"变为"已取消"
```

**差的预期结果：**
```
❌ 系统处理正常
❌ 显示正确
❌ 数据合理
```

### 13.2 需求分析最佳实践

#### 13.2.1 功能点提取

**技巧：**
1. 识别动词（创建、更新、删除、查询）
2. 识别名词（订单、库存、商品、用户）
3. 组合动词 + 名词 = 功能点

**示例：**
```
需求：用户取消订单后，系统自动恢复库存

功能点：
- 取消订单
- 恢复库存
- 同步库存到店铺
```

#### 13.2.2 业务规则识别

**技巧：**
1. 找关键词（必须、仅允许、当...时）
2. 提取条件（如果、当、在...情况下）
3. 识别约束（不超过、至少、最多）

**示例：**
```
需求：当库存=0 时，必须自动下架商品

业务规则：
- 条件规则：当库存=0 时
- 动作规则：自动下架商品
- 约束规则：必须（强制）
```

### 13.3 性能优化最佳实践

#### 13.3.1 批量处理

```python
# 好的做法：批量处理
def generate_cases_batch(function_points: List[dict]) -> List[TestCase]:
    all_cases = []
    batch_size = 50
    
    for i in range(0, len(function_points), batch_size):
        batch = function_points[i:i+batch_size]
        cases = generate_for_batch(batch)
        all_cases.extend(cases)
    
    return all_cases

# 差的做法：逐个处理
def generate_cases_one_by_one(function_points: List[dict]) -> List[TestCase]:
    all_cases = []
    for fp in function_points:
        case = generate_for_point(fp)  # 每次都调用 API
        all_cases.append(case)
    return all_cases
```

#### 13.3.2 缓存使用

```python
# 好的做法：使用缓存
@lru_cache(maxsize=100)
def get_template(template_id: str) -> dict:
    return load_template_from_db(template_id)

# 差的做法：每次都查询
def get_template(template_id: str) -> dict:
    return load_template_from_db(template_id)  # 每次都查询数据库
```

---

## 14. 故障排查

### 14.1 常见问题

#### 14.1.1 文件发送失败

**问题：** 文件无法发送到飞书聊天

**排查步骤：**
1. 检查渠道类型（飞书/其他）
2. 检查文件路径是否正确
3. 检查文件大小是否超限（飞书限制 20MB）
4. 检查文件权限（是否可读）

**解决方案：**
```python
# 1. 检查文件是否存在
if not os.path.exists(file_path):
    logger.error(f"文件不存在：{file_path}")
    return False

# 2. 检查文件大小
file_size = os.path.getsize(file_path)
if file_size > 20 * 1024 * 1024:  # 20MB
    logger.error(f"文件过大：{file_size}字节")
    return False

# 3. 检查文件权限
if not os.access(file_path, os.R_OK):
    logger.error(f"文件不可读：{file_path}")
    return False

# 4. 尝试发送
try:
    result = MessageTool().send_file(target='current_chat', file_path=file_path, message='...')
    return True
except Exception as e:
    logger.error(f"发送失败：{str(e)}")
    return False
```

#### 14.1.2 OPML 导入失败

**问题：** 生成的 OPML 文件无法导入 XMind

**排查步骤：**
1. 检查 XML 语法是否正确
2. 检查 XML 转义字符是否处理
3. 检查 OPML 版本是否为 2.0
4. 检查文件编码是否为 UTF-8

**解决方案：**
```python
# 1. 验证 XML 语法
try:
    minidom.parseString(opml_content)
except Exception as e:
    logger.error(f"XML 语法错误：{str(e)}")
    return False

# 2. 检查转义字符
if '&' in opml_content and '&amp;' not in opml_content:
    logger.error("转义字符未处理")
    opml_content = escape_xml(opml_content)

# 3. 检查 OPML 版本
if 'version="2.0"' not in opml_content:
    logger.warning("OPML 版本不是 2.0")

# 4. 检查文件编码
with open(file_path, 'rb') as f:
    content = f.read()
    try:
        content.decode('utf-8')
    except UnicodeDecodeError:
        logger.error("文件编码不是 UTF-8")
        return False
```

#### 14.1.3 用例质量不佳

**问题：** 生成的用例质量评分低

**排查步骤：**
1. 检查是否遵守"一用例一验证点"原则
2. 检查预期结果是否明确具体
3. 检查边界值覆盖是否完整
4. 检查异常场景覆盖是否完整

**解决方案：**
```python
# 1. 检查一用例一验证点
for case in test_cases:
    if len(case.expected_result.split(',')) > 2:
        logger.warning(f"{case.id}: 预期结果包含多个验证点")
        # 拆分为多个用例

# 2. 检查预期结果明确性
forbidden_words = ['正常', '正确', '合理', '无异常']
for case in test_cases:
    for word in forbidden_words:
        if word in case.expected_result:
            logger.warning(f"{case.id}: 预期结果包含模糊词'{word}'")
            # 重写预期结果

# 3. 检查边界值覆盖
boundary_types = ['最小值', '最大值', '超界值', '空值', '非法值']
covered = set()
for case in test_cases:
    for bt in boundary_types:
        if bt in case.precondition:
            covered.add(bt)

missing = set(boundary_types) - covered
if missing:
    logger.warning(f"缺少边界覆盖：{missing}")
    # 补充边界用例
```

### 14.2 性能问题

#### 14.2.1 响应时间过长

**问题：** 生成用例响应时间超过目标值

**排查步骤：**
1. 检查用例数量是否过多
2. 检查是否有慢查询
3. 检查是否有网络延迟
4. 检查是否有内存泄漏

**解决方案：**
```python
# 1. 限制用例数量
if len(function_points) > 200:
    logger.warning(f"功能点过多：{len(function_points)}，截断到 200")
    function_points = function_points[:200]

# 2. 使用并行处理
with ThreadPoolExecutor(max_workers=5) as executor:
    futures = [executor.submit(generate_cases_for_point, fp) for fp in function_points]
    test_cases = []
    for future in futures:
        test_cases.extend(future.result())

# 3. 使用缓存
@lru_cache(maxsize=100)
def get_template(template_id: str):
    return load_template(template_id)

# 4. 定期垃圾回收
import gc
gc.collect()
```

---

## 15. 版本演进

### 15.1 版本历史

| 版本 | 日期 | 变更内容 | 影响范围 |
|------|------|----------|----------|
| v1.0 | 2026-03-01 | 初始版本，支持 OPML 生成 | 核心功能 |
| v1.1 | 2026-03-15 | 添加 5 类测试数据规范 | 用例设计 |
| v1.2 | 2026-04-01 | 添加第三方依赖异常测试规范 | 用例设计 |
| v1.3 | 2026-04-10 | 添加质量校验引擎 | 质量保障 |
| v2.0 | 2026-04-15 | **支持直接发送文件到飞书聊天** | 文件输出 |
| v2.1 | 2026-04-15 | **添加完整架构文档** | 文档 |

### 15.2 未来规划

#### 15.2.1 短期规划（1-3 个月）

- [ ] 支持 Markdown 格式输出
- [ ] 支持 JSON 格式输出
- [ ] 添加用例模板库
- [ ] 支持用例评审功能

#### 15.2.2 中期规划（3-6 个月）

- [ ] 支持多语言（英文、日文）
- [ ] 添加 AI 优化建议
- [ ] 集成测试执行引擎
- [ ] 支持用例版本管理

#### 15.2.3 长期规划（6-12 个月）

- [ ] 支持自然语言生成用例
- [ ] 添加用例相似度分析
- [ ] 集成 CI/CD 流水线
- [ ] 支持分布式生成

---

## 16. 附录

### 16.1 术语表

| 术语 | 英文 | 说明 |
|------|------|------|
| OPML | Outline Processor Markup Language | 大纲处理器标记语言，用于思维导图交换 |
| XMind | - | 主流思维导图工具 |
| P0/P1/P2 | Priority 0/1/2 | 优先级分级 |
| 边界值 | Boundary Value | 输入域的边界上的值 |
| 等价类 | Equivalence Class | 输入域的等价划分 |

### 16.2 参考文档

- [OPML 2.0 规范](http://dev.opml.org/spec2.html)
- [XMind 文件格式](https://www.xmind.net/)
- [测试用例设计最佳实践](https://www.softwaretestinghelp.com/test-case-design-techniques/)
- [边界值分析法](https://www.guru99.com/equivalence-partitioning-boundary-value-analysis.html)

### 16.3 联系方式

- **技能维护者：** EconomistAI
- **反馈邮箱：** economist-ai@example.com
- **文档地址：** `/root/.openclaw/workspace/skills/test-case-generator/ARCHITECTURE.md`

---

**文档版本：** v2.0 Ultimate  
**最后更新：** 2026-04-15 13:20  
**文档状态：** ✅ 已完成  
**维护者：** EconomistAI
