Feature: BDD 质量评分系统

  Scenario: 优秀评分-完整场景
    Given 生成的 feature 包含完整场景（主流程+异常+边界）
    And Given 包含具体数据
    And Then 包含可验证断言
    When 质量评分执行
    Then 评分 ≥ 80
    And 等级为 🟢 优秀

  Scenario: 良好评分-缺少边界
    Given 生成的 feature 包含主流程+异常
    But 缺少边界场景
    When 质量评分执行
    Then 评分 60-79
    And 等级为 🟡 良好
    And 提示 "缺少边界场景，建议补充"

  Scenario: 需重构评分-缺少异常
    Given 生成的 feature 只有主流程
    When 质量评分执行
    Then 评分 < 60
    And 等级为 🔴 需重构
    And 列出 "缺少异常场景" 为必须修复项

  Scenario: 评分维度-具体性
    Given Given 步骤没有具体数据
    When 质量评分执行
    Then 具体性维度扣分
    And 提示 "Given 缺少具体测试数据"

  Scenario: 评分维度-可验证性
    Given Then 步骤为 "登录成功"（模糊断言）
    When 质量评分执行
    Then 可验证性维度扣分
    And 提示 "Then 应包含具体断言，如显示'欢迎回来'"
