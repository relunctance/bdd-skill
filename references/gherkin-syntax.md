# Gherkin 语法速查

> Cucumber/Gherkin 语法快速参考手册

---

## 基础关键词

| 关键词 | 中文 | 说明 |
|--------|------|------|
| `Feature` | 功能 | 描述一个功能模块 |
| `Scenario` | 场景 | 描述一个具体场景 |
| `Given` | 前提 | 描述初始状态 |
| `When` | 当 | 描述触发动作 |
| `Then` | 那么 | 描述预期结果 |
| `And` | 而且 | 连接多个同类型步骤 |
| `But` | 但是 | 描述相反情况 |

---

## Feature 文件结构

```gherkin
# 头部注释（可选）
# 本文件由 bdd-skill 生成
# 生成时间: 2026-06-05

Feature: 功能名称

  Scenario: 场景描述
    Given 前提条件
    When 触发动作
    Then 预期结果
```

---

## 关键词详解

### Feature

```gherkin
Feature: 用户登录

  # Feature 描述可以跨多行
  # 支持使用多行字符串
  # 适合写详细的功能说明
```

**规则**：
- 每个 `.feature` 文件必须以 `Feature` 开始
- 一个文件通常包含多个 `Scenario`
- Feature 名称用中文，便于业务理解

### Scenario

```gherkin
Scenario: 登录成功
  # 简洁的场景描述
  # 一个场景测试一个具体路径
```

### Given / When / Then

```gherkin
Scenario: 登录成功
  # Given: 初始状态，前提条件
  Given 用户已注册，手机号"13800138000"，密码"Abc123"

  # When: 触发动作，用户操作
  When 用户输入正确手机号和密码登录

  # Then: 预期结果，断言
  Then 跳转主页，显示"欢迎回来"
```

**规则**：
- `Given` → `When` → `Then` 顺序不能乱
- `Given` 可以有多个，但要在 `When` 之前
- `Then` 可以有多个，描述不同结果

### And / But

```gherkin
Scenario: 登录成功
  Given 用户已注册
  And 已填写用户名
  When 用户点击登录
  Then 显示欢迎消息
  And 跳转主页
  But 不显示错误提示
```

---

## 高级语法

### Scenario Outline（场景大纲）

当多个场景仅测试数据不同时，使用 `Scenario Outline` 避免重复：

```gherkin
Scenario Outline: 登录-不同账号格式
  Given 用户已注册，账号"<account>"，密码"Abc123"
  When 用户输入该账号和正确密码登录
  Then 登录成功

  Examples:
    | account        |
    | 13800138000    |
    | user@example.com |
    | 13800138001    |
```

**规则**：
- 使用 `<variable>` 占位符
- `Examples` 表定义所有变量值
- 每个 Examples 行生成一个完整 Scenario

### Background（公共背景）

多个 Scenario 共享相同的 `Given` 时：

```gherkin
Feature: 用户管理

  Background:
    Given 管理员已登录系统
    And 进入用户管理页面

  Scenario: 添加用户
    When 点击"添加用户"
    Then 显示添加表单

  Scenario: 删除用户
    When 选中用户
    And 点击"删除"
    Then 用户被删除
```

### Rule（业务规则）

```gherkin
Feature: 订单支付

  Rule: 订单必须在 30 分钟内完成支付
    Example: 超时取消
      Given 用户创建订单
      When 30 分钟后未支付
      Then 订单自动取消
      And 库存释放
```

---

## 数据表

### Scenario 内数据表

```gherkin
Scenario: 批量添加商品到购物车
  Given 用户在商品列表页
  When 添加以下商品到购物车:
    | 商品名称 | 数量 | 单价 |
    | iPhone 15 | 1 | 5999 |
    | AirPods | 2 | 999 |
    | Watch | 1 | 2999 |
  Then 购物车总价 "12996" 元
```

### Examples 数据表

```gherkin
Scenario Outline: 折扣计算
  Given 商品原价 "<original_price>" 元
  And 折扣率 "<discount_rate>"%
  When 计算最终价格
  Then 结果为 "<final_price>" 元

  Examples:
    | original_price | discount_rate | final_price |
    | 100            | 10            | 90          |
    | 100            | 20            | 80          |
    | 100            | 50            | 50          |
```

---

## 注释

```gherkin
# 这是单行注释

Feature: 用户登录
  # 这是功能说明的注释
  # 可以多行

  Scenario: 正常登录
    # 步骤注释
    Given 用户已注册
    When 用户登录 # 行尾注释
    Then 登录成功
```

---

## 常见错误

### ❌ 错误 1：Given/When/Then 顺序错误

```gherkin
# 错误
Scenario: 顺序错误
  Then 预期结果       # ❌ Then 在前
  When 触发动作       # ❌ When 在中间
  Given 前提条件      # ❌ Given 在后

# 正确
Scenario: 顺序正确
  Given 前提条件     # ✅ 先 Given
  When 触发动作      # ✅ 再 When
  Then 预期结果      # ✅ 最后 Then
```

### ❌ 错误 2：一个 Scenario 太长

```gherkin
# 错误 - 超过 20 行
Scenario: 复杂下单流程
  Given ...
  When ...
  # ... 50 行 ...

# 正确 - 拆分为多个 Scenario
Scenario: 下单-创建订单
  Given ...
  When 创建订单
  Then 订单创建成功

Scenario: 下单-选择支付方式
  Given 订单已创建
  When 选择支付方式
  Then 跳转到支付页
```

### ❌ 错误 3：模糊断言

```gherkin
# 错误 - "成功" 不知道验证什么
Then 登录成功

# 正确 - 具体可验证
Then 跳转主页，显示"欢迎回来"
Then 返回状态码 200
Then 数据库中用户状态为 "logged_in"
```

### ❌ 错误 4：缺少具体数据

```gherkin
# 错误 - 泛泛而谈
Given 用户已注册
When 输入用户名和密码
Then 登录成功

# 正确 - 具体数据
Given 用户已注册，手机号"13800138000"，密码"Abc123"
When 输入手机号"13800138000"和密码"Abc123"
Then 跳转主页，显示"欢迎回来"
```

---

## 最佳实践

| 规则 | 说明 |
|------|------|
| **Given 简短** | 只写测试必须的前提条件 |
| **When 具体** | 描述用户的真实操作 |
| **Then 可验证** | 每个 Then 都是可检查的断言 |
| **Scenario 独立** | 场景之间不要有依赖 |
| **避免 UI 细节** | Given/When 避免写 CSS 选择器 |
| **使用业务语言** | 用业务术语，不用技术术语 |

---

## 速查表

```
Feature: {功能名称}
  # 场景数建议 ≤ 10

  Scenario: {成功场景}
    Given {具体前提}
    When {具体操作}
    Then {可验证结果}

  Scenario: {异常-XXX}
    Given {异常前提}
    When {异常操作}
    Then {错误处理}

  Scenario Outline: {参数化场景}
    Given 账号"<account>"
    When 登录
    Then 结果"<result>"

    Examples:
      | account | result |
      | 138xxx | 成功 |
      | 错误格式 | 格式错误 |
```

---

## 参考链接

- [Cucumber Gherkin Reference](https://cucumber.io/docs/gherkin/)
- [Cucumber Best Practices](https://cucumber.io/docs/bdd/best-practices/)
