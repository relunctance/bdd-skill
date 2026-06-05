Feature: BDD 断点恢复机制

  Scenario: 中断后自动恢复提示
    Given 用户进行到 Step 3
    And 会话中断
    When 用户重新启动 BDD
    Then 提示 "检测到未完成的会话：{功能名}，Step {N}"
    And 询问 "继续还是重新开始？"

  Scenario: 继续后状态完整
    Given state.json 包含 Step 0-4 的答案
    When 用户选择继续
    Then 从 Step 5 继续
    And 之前答案保留

  Scenario: 重新开始清理状态
    Given state.json 存在
    When 用户选择重新开始
    Then state.json 被清理
    And 从 Step 0 开始

  Scenario: 回退后重新选择
    Given 用户在 Step 5
    When 用户说 "回退到 Step 3"
    Then 回到 Step 3
    And Step 4-5 的答案被清除
    And 等待用户重新选择 Step 3

  Scenario: 完成输出后清理
    Given 用户完成 Step 6 并确认输出
    Then state.json 被清理
    And 会话正常结束
