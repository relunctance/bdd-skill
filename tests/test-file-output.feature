Feature: BDD 文件输出

  Scenario: 检测项目根目录-有项目
    Given 用户在 /home/gql/project/ 目录
    When 用户完成 BDD 生成
    Then 输出路径为 /home/gql/project/.bdd/{module}/01-{feature}.feature

  Scenario: 检测项目根目录-无项目
    Given 用户在任何非项目目录
    When 用户完成 BDD 生成
    Then 输出路径为 ~/.bdd-skill/{module}/01-{feature}.feature

  Scenario: 文件覆盖-有备份
    Given 目标文件已存在
    When 用户确认覆盖
    Then 原文件备份为 xxx.feature.bak.{timestamp}
    And 写入新内容

  Scenario: 文件覆盖-询问
    Given 目标文件已存在
    When 用户未确认
    Then 询问 "文件已存在，请选择：1. 覆盖 2. 另存 3. 取消"

  Scenario: Scenario Outline 自动合并
    Given 用户描述了多个相似场景，仅数据不同
    When 生成 BDD
    Then 合并为 Scenario Outline
    And 使用 Examples 表

  Scenario: 生成的 feature 包含头部注释
    Given BDD 生成完成
    Then 生成的 .feature 文件包含头部注释
    And 头部注释包含：使用说明、生成时间、相关需求链接（如果有）

  Scenario: 中文文件名
    Given 功能名称为 "登录"
    When 生成 feature
    Then 文件名为 01-登录.feature
    And 内容中文字符正常显示
