Feature: BDD PRD 解析模式

  Scenario: 完整 PRD 解析-登录
    Given PRD 内容包含登录描述（手机号/密码/成功跳转/错误提示）
    When 用户说 "bdd parse PRD.md"
    Then 生成 features/login.feature
    And 包含至少 3 个 Scenario（成功/密码错误/账号不存在）
    And Given 包含具体数据（13800138000/Abc123）

  Scenario: PRD 解析-多功能拆分
    Given PRD 内容包含登录+注册+下单 3 个功能
    When 用户说 "bdd parse PRD.md"
    Then 生成 3 个 feature 文件
    And 每个文件独立命名（features/login.feature 等）

  Scenario: PRD 太模糊时的处理
    Given PRD 内容为 "登录功能要做好"
    When 用户说 "bdd parse PRD.md"
    Then 提示 "PRD 描述过于模糊，请补充具体描述后重试"
    And 不生成文件

  Scenario: PRD 解析-自动补充异常
    Given PRD 只描述成功流程
    When 用户说 "bdd parse PRD.md"
    Then 自动补充异常场景
    And 在注释中说明 "以下异常为自动补充，请确认"

  Scenario: PRD 解析-文件头部注释
    Given PRD 解析完成
    Then 生成的文件包含头部注释
    And 头部注释包含使用说明和生成时间
