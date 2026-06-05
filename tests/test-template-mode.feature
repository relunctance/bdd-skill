Feature: BDD Template 模式

  Scenario: 输出完整模板
    When 用户说 "bdd template"
    Then 输出完整的 feature 模板
    And 包含填写说明
    And 包含至少 6 个场景模板

  Scenario: 模板可复制使用
    Given 用户获取模板
    When 用户复制模板并填写内容
    Then 得到合法的 feature 文件

  Scenario: 模板包含最小异常集
    When 用户说 "bdd template"
    Then 模板包含必填场景：
      - 成功
      - 异常-输入校验
      - 异常-权限校验
      - 异常-业务规则
      - 边界-空值
      - 边界-超长输入
