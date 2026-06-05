# BDD Examples by Domain

> 各领域 BDD 场景示例 — 电商、支付、社交、CRM

---

## 电商 E-commerce

### Feature: 商品搜索

```gherkin
Feature: 商品搜索

  Scenario: 搜索商品-关键词匹配
    Given 用户在搜索页
    When 用户输入关键词 "iPhone 15"
    Then 显示搜索结果列表
    And 结果包含 "iPhone 15" 相关商品
    And 按相关性排序

  Scenario: 搜索商品-价格区间筛选
    Given 搜索结果页面显示 100 个商品
    When 用户选择价格区间 "1000-3000"
    Then 只显示价格在 1000-3000 元之间的商品
    And 商品数量减少到 30 个

  Scenario: 搜索商品-无结果
    Given 用户输入不存在的关键词
    When 点击搜索
    Then 显示 "未找到相关商品"
    And 显示推荐商品列表

  Scenario: 搜索商品-空输入
    Given 用户未输入任何关键词
    When 点击搜索按钮
    Then 提示 "请输入搜索关键词"

  Scenario Outline: 不同排序方式
    Given 搜索 "手机" 显示 50 个结果
    When 用户选择排序方式 "<sort_type>"
    Then 商品按 "<sort_type>" 排序

    Examples:
      | sort_type |
      | 价格从低到高 |
      | 价格从高到低 |
      | 销量优先 |
      | 新品优先 |
```

### Feature: 下单流程

```gherkin
Feature: 下单流程

  Scenario: 正常下单
    Given 用户已选择商品 "iPhone 15" 数量 1 件
    And 商品单价 "5999" 元
    And 购物车中商品总价 "5999" 元
    When 用户点击 "提交订单"
    Then 创建订单，订单号 "ORD20260605001"
    And 跳转到支付页面
    And 订单状态为 "待支付"

  Scenario: 库存不足
    Given 商品 "iPhone 15" 库存为 0
    When 用户点击 "提交订单"
    Then 提示 "库存不足，无法下单"
    And 订单未创建

  Scenario: 购物车为空
    Given 用户购物车为空
    When 用户点击 "提交订单"
    Then 提示 "购物车为空，请先添加商品"

  Scenario: 收货地址未填写
    Given 用户未填写收货地址
    When 用户点击 "提交订单"
    Then 提示 "请先填写收货地址"
    And 跳转到地址填写页面
```

---

## 支付 Payment

### Feature: 订单支付

```gherkin
Feature: 订单支付

  Scenario: 支付宝支付成功
    Given 用户有订单 "ORD20260605001"，金额 "5999" 元，待支付
    And 用户选择支付宝支付
    When 用户完成支付宝扫码支付
    Then 订单状态更新为 "已支付"
    And 发送支付成功通知
    And 跳转到支付成功页面

  Scenario: 微信支付超时
    Given 用户选择微信支付
    When 用户在 30 分钟内未完成支付
    Then 订单自动取消
    And 提示 "订单已超时取消"
    And 库存释放

  Scenario: 支付密码错误
    Given 用户输入支付密码
    When 密码连续错误 3 次
    Then 账户锁定 24 小时
    And 提示 "支付密码错误次数过多，账户已锁定"

  Scenario: 余额不足
    Given 用户账户余额 "100" 元
    And 订单金额 "5999" 元
    When 用户选择余额支付
    Then 提示 "余额不足，请选择其他支付方式"

  Scenario Outline: 不同支付方式
    Given 用户有订单待支付，金额 "<amount>" 元
    When 用户选择支付方式 "<payment_method>"
    Then 跳转到对应支付页面

    Examples:
      | amount   | payment_method |
      | 5999     | 支付宝         |
      | 5999     | 微信支付       |
      | 5999     | 银行卡         |
      | 100      | 账户余额       |
```

---

## 社交 Social

### Feature: 用户注册

```gherkin
Feature: 用户注册

  Scenario: 手机号注册成功
    Given 用户输入手机号 "13800138000"
    And 输入验证码 "123456"
    And 设置密码 "Abc123456"
    When 点击 "注册"
    Then 创建用户账户
    And 自动登录
    And 跳转到首页

  Scenario: 手机号已注册
    Given 手机号 "13800138000" 已被其他账户绑定
    When 用户输入该手机号注册
    Then 提示 "该手机号已注册，请直接登录"

  Scenario: 验证码错误
    Given 用户输入手机号 "13800138000"
    And 输入错误验证码 "000000"
    When 点击 "注册"
    Then 提示 "验证码错误"
    And 不创建账户

  Scenario: 密码强度不足
    Given 用户输入密码 "123"
    When 点击 "注册"
    Then 提示 "密码长度不能少于 8 位"

  Scenario: 用户名包含敏感词
    Given 用户输入用户名 "管理员"
    When 点击 "注册"
    Then 提示 "用户名包含敏感词，请重新输入"
```

### Feature: 好友关系

```gherkin
Feature: 好友关系

  Scenario: 发送好友申请
    Given 用户 A 登录
    And 用户 B 的个人主页
    When 用户 A 点击 "添加好友"
    Then 系统发送好友申请给用户 B
    And 用户 B 收到通知

  Scenario: 同意好友申请
    Given 用户 B 收到用户 A 的好友申请
    When 用户 B 点击 "同意"
    Then 用户 A 和用户 B 成为好友
    And 双方收到 "已成为好友" 通知

  Scenario: 拒绝好友申请
    Given 用户 B 收到用户 A 的好友申请
    When 用户 B 点击 "拒绝"
    Then 好友申请被移除
    And 用户 A 收到 "申请已被拒绝" 通知

  Scenario: 好友数量上限
    Given 用户的好友数量已达到上限 5000 人
    When 用户尝试添加新好友
    Then 提示 "好友数量已达上限（5000人）"
```

---

## CRM 客户管理

### Feature: 客户分配

```gherkin
Feature: 客户分配

  Scenario: 自动分配新客户
    Given 销售总监登录系统
    And 有 10 个新客户待分配
    And 销售员 A、B、C 在线
    When 系统执行自动分配
    Then 每个销售员分配 3-4 个客户
    And 记录分配日志

  Scenario: 手动转移客户
    Given 销售员 A 负责客户 "张三"（ID: CUST001）
    When 销售员 A 将客户转移给销售员 B
    Then 客户 "张三" 的负责人变更为销售员 B
    And 转移记录写入日志

  Scenario: 客户归属冲突
    Given 客户 "张三" 已分配给销售员 A
    When 销售总监尝试将同一客户分配给销售员 B
    Then 系统提示 "该客户已分配给销售员 A"
    And 拒绝重复分配

  Scenario Outline: 不同分配规则
    Given 销售团队有 <team_size> 名销售员
    And 有 <customer_count> 个新客户
    When 执行分配策略 "<strategy>"
    Then 分配结果符合 "<strategy>" 规则

    Examples:
      | team_size | customer_count | strategy |
      | 3         | 10            | 平均分配 |
      | 3         | 10            | 按能力分配 |
      | 3         | 10            | 轮询分配 |
```

### Feature: 跟进记录

```gherkin
Feature: 跟进记录

  Scenario: 添加跟进记录
    Given 销售员查看客户 "张三" 的详情页
    When 输入跟进内容 "客户有意向，预算 10 万"
    And 选择跟进类型 "意向沟通"
    And 点击 "保存"
    Then 跟进记录创建成功
    And 显示在客户详情页

  Scenario: 跟进记录类型筛选
    Given 客户 "张三" 有 20 条跟进记录
    And 其中包含 5 条 "电话沟通"、10 条 "上门拜访"、5 条 "邮件"
    When 筛选跟进类型 "电话沟通"
    Then 只显示 5 条 "电话沟通" 记录

  Scenario: 跟进超时提醒
    Given 客户 "张三" 最后跟进时间为 "2026-06-01"
    And 系统配置跟进间隔 "7 天"
    When 当前日期为 "2026-06-09"
    Then 生成超时提醒
    And 提醒销售员及时跟进
```

---

## 通用：用户认证

### Feature: 登录登出

```gherkin
Feature: 登录登出

  Scenario: 正常登录
    Given 用户已注册，手机号 "13800138000"，密码 "Abc123"
    When 用户输入正确手机号和密码登录
    Then 跳转主页，显示"欢迎回来"

  Scenario: 密码错误
    Given 用户已注册，手机号 "13800138000"，密码 "Abc123"
    When 用户输入正确手机号和错误密码登录
    Then 停留登录页，显示"手机号或密码错误"
    And 错误次数 +1

  Scenario: 账号不存在
    Given 用户未注册，手机号 "13900000000"
    When 用户输入该手机号和任意密码登录
    Then 停留登录页，显示"该手机号未注册"

  Scenario: 密码连续错误 3 次
    Given 用户密码连续错误 2 次
    When 第 3 次输入错误密码
    Then 显示验证码要求
    And 锁定 30 分钟

  Scenario: 登录成功-不同账号格式
    Given 用户已注册账号 "<account>"
    When 用户输入该账号和正确密码登录
    Then 登录成功

    Examples:
      | account        |
      | 13800138000    |
      | user@example.com |
      | 13800138001    |

  Scenario: 登出
    Given 用户已登录
    When 点击 "退出登录"
    Then 清除登录状态
    And 跳转到登录页
    And 显示 "已退出登录"
```

---

## 通用：数据校验

### Feature: 表单数据校验

```gherkin
Feature: 表单数据校验

  Scenario: 必填项为空
    Given 用户填写表单
    When 必填项 "手机号" 为空
    And 点击 "提交"
    Then 提示 "手机号为必填项"
    And 不提交表单

  Scenario: 格式校验-手机号
    Given 用户输入手机号 "12345"
    When 离开输入框
    Then 提示 "手机号格式不正确"

  Scenario: 格式校验-邮箱
    Given 用户输入邮箱 "test@"
    When 离开输入框
    Then 提示 "邮箱格式不正确"

  Scenario: 长度校验-超长
    Given 用户输入文本超过 100 字符
    When 离开输入框
    Then 提示 "输入内容不能超过 100 字符"

  Scenario: 特殊字符校验
    Given 用户输入特殊字符 "<script>alert(1)</script>"
    When 点击 "提交"
    Then 特殊字符被转义或提示 "输入包含非法字符"

    Examples:
      | input |
      | <script> |
      | ' OR 1=1 -- |
      | {{7*7}} |
```
