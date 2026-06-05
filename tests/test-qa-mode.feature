Feature: BDD 问答模式

  Scenario: 完整问答流程-登录功能
    When 用户说 "bdd grill 登录功能"
    Then 出现 Step 0 问题，选项 A/B/C
    When 用户选择 A（核心业务）
    Then 出现 Step 1 问题
    When 用户选择 A（买家/客户）
    Then 出现 Step 2 问题
    When 用户选择 A（创建/新增）
    Then 出现 Step 3 问题
    When 用户选择 B（页面跳转+提示成功）
    Then 出现 Step 4 问题（异常场景）
    When 用户选择 A、B、D（输入不合法/权限不足/业务规则冲突）
    Then 出现 Step 5 问题（数据边界）
    When 用户选择 A（空值/0）
    Then 出现 Step 6，展示完整 feature 预览
    When 用户确认输出
    Then 展示完整文件内容，告知路径，说明场景列表
    And 清理 state.json

  Scenario: 推荐答案包含理由
    When 用户说 "bdd grill 注册功能"
    Then 每个推荐选项后面都有 "——" 连接的说明文字

  Scenario: 异常场景强制覆盖
    When 用户说 "bdd grill 下单功能"
    And 用户在 Step 4 选择 "暂无不考虑"
    Then 系统提示 "异常场景是必填项，请至少选择一项"
    And 不进入下一步

  Scenario: 断点恢复-继续
    Given 用户进行到 Step 3（未完成）
    And state.json 存在
    When 用户说 "bdd grill"
    Then 提示 "检测到未完成会话：登录功能，Step 3"
    And 询问 "从 Step 4 继续？"
    When 用户选择 "继续"
    Then 从 Step 4 继续

  Scenario: 断点恢复-重新开始
    Given 用户进行到 Step 3（未完成）
    And state.json 存在
    When 用户说 "bdd grill"
    Then 提示 "检测到未完成会话"
    When 用户选择 "重新开始"
    Then 清理 state.json
    And 从 Step 0 开始

  Scenario: 回退上一步
    Given 用户在 Step 4
    When 用户说 "上一步" 或 "回退"
    Then 回到 Step 3，重新展示问题
    When 用户重新选择
    Then 答案更新，后续步骤重新生成

  Scenario: 无效输入识别
    Given 用户在推荐选项问题中
    When 用户输入 "F"（不在 A/B/C/D 中）
    Then 提示 "请从推荐选项中选择（A/B/C/D），或输入 [手动输入]"

  Scenario: 用户中断-自动保存
    Given 用户进行到 Step 4
    When 会话中断（超时/关闭）
    Then state.json 已保存 Step 0-3 的答案

  Scenario: 用户取消
    Given 用户进行到 Step 4
    When 用户说 "取消" 或 "算了"
    Then 清理 state.json
    And 结束会话
