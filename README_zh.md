> **English version**: [README.md](./README.md)

# bdd-skill

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![version](https://img.shields.io/badge/version-1.0.0-green.svg)](https://github.com/relunctance/bdd-skill)
[![platforms](https://img.shields.io/badge/platforms-hermes-blue.svg)](https://github.com/relunctance/bdd-skill)
[![category](https://img.shields.io/badge/category-productivity-purple.svg)](https://github.com/relunctance/bdd-skill)

> BDD（Gherkin）需求文档生成工具 — 将业务需求转换为「说人话」的可执行规格说明

**bdd-skill** 从业务需求生成结构化的 BDD（行为驱动开发）文档，帮助业务方和开发方使用同一种语言沟通。

---

## 🎯 解决的痛点

### 业务方痛点

| 痛点 | 现状 |
|------|------|
| **需求说不清** | 业务方写的 PRD 开发看不懂，反复沟通效率低 |
| **遗漏异常场景** | 上线后才发现"这个情况没考虑"，临时打补丁 |
| **验收标准模糊** | "做到我满意为止"，不知道什么是完成 |
| **业务术语歧义** | 业务说"用户"开发理解成另一类人，返工重做 |
| **需求变更频繁** | 做到一半需求改了，之前写的全废 |

### 开发方痛点

| 痛点 | 现状 |
|------|------|
| **需求理解成本高** | 看 PRD 像读天书，10 页文档提炼不出 5 个关键场景 |
| **边界条件遗漏** | 自测没问题，测试一跑就崩，被迫 hotfix |
| **测试用例设计难** | 不知道该测什么，焦虑纠结质量不稳 |
| **TDD 不知道测什么** | 想用 TDD 但不知道从哪个场景开始 |
| **接口文档不更新** | 文档写一套代码写一套，联调返工 |

### QA/测试痛点

| 痛点 | 现状 |
|------|------|
| **测试覆盖不清晰** | 不知道哪些场景要测，测了漏漏了测 |
| **用例设计凭经验** | 老测试凭感觉，新测试完全蒙 |
| **回归范围不确定** | 改了一个小功能，不知道会影响哪些 |
| **场景描述不一致** | 开发写的测试和产品说的不是一回事 |
| **数据准备复杂** | 测试需要准备几十条数据，准备一天测一小时 |

### 团队/管理痛点

| 痛点 | 现状 |
|------|------|
| **Sprint 规划难** | 不知道一个需求要拆多少任务，工期估不准 |
| **验收标准不统一** | 产品说可以了，开发说还没做完，矛盾扯皮 |
| **新人上手慢** | 新人问"这个功能是干嘛的"，没人有时间讲 |
| **文档碎片化** | 需求在 PRD、会议纪要、邮件、IM 里散着 |
| **知识流失风险** | 核心人员走了，功能没人能说清楚 |

---

## 关于

**bdd-skill** 是 Hermes 原生 skill，帮助团队使用 Gherkin 语法编写 BDD（行为驱动开发）场景。通过三种模式将模糊需求转化为结构化的「说人话」场景：

- **问答模式** — 7 步引导对话，推荐答案减少决策成本
- **PRD 解析模式** — 批量将 PRD 文档转换为 BDD 场景
- **模板模式** — 输出可直接使用的 BDD 模板

**核心特性：**
- 内置质量评分（5 维度 AI 自审）
- 断点恢复（中断后可继续）
- 中英双语触发词
- Scenario Outline 自动合并相似数据
- 文件安全（覆盖前自动备份）

---

## 🚀 快速开始

```bash
# 模式一：问答模式（推荐）
bdd grill           # 或：bdd问我

# 模式二：PRD 解析模式
bdd parse PRD.md    # 或：prd转bdd

# 模式三：Template 模式
bdd template        # 或：bdd模板
```

---

## 📖 触发词

| 模式 | 中文触发词 | 英文触发词 |
|------|-----------|-----------|
| 问答模式 | `bdd问我` / `bdd问答` / `帮我写bdd` | `bdd grill` / `bdd ask` |
| PRD 解析 | `bdd解析` / `bdd转换` / `prd转bdd` | `bdd parse` / `bdd convert` |
| Template | `bdd模板` / `bdd样例` | `bdd template` / `bdd sample` |
| 通用 | `bdd帮助` | `bdd help` |

---

## 🎯 核心功能

| 功能 | 说明 |
|------|------|
| **问答模式** | 7 步引导对话，每次一个问题，提供推荐答案 |
| **PRD 解析** | 批量将 PRD 文档转换为 BDD 场景 |
| **Template 模式** | 输出可直接使用的 BDD 模板 |
| **质量评分** | AI 自审，5 维度打分（完整性/具体性/可验证性/语法/可维护性） |
| **断点恢复** | 自动保存进度，重新启动可继续 |
| **回退机制** | 支持上一步重新选择 |
| **无效输入识别** | 识别并拒绝无效回答 |
| **Scenario Outline** | 自动合并相似场景（使用 Examples 表） |
| **输出路径** | 自动检测项目根目录，使用 `{project}/.bdd/` 或 `~/.bdd-skill/` |
| **文件安全** | 默认备份覆盖（`xxx.feature.bak.{timestamp}`） |
| **中英双语** | 中文 + 英文触发词和文档 |

---

## 📁 输出结构

```
{project}/.bdd/{module}/01-{feature}.feature
# 或
~/.bdd-skill/{module}/01-{feature}.feature
```

生成的文件包含：
- 头部注释（使用说明）
- 生成时间戳
- Scenario Outline 合并相似测试数据

---

## 🎨 质量评分系统

| 维度 | 权重 | 检查项 | 扣分规则 |
|------|------|--------|---------|
| **完整性** | 30% | 主流程 + 异常 + 边界都有 | 每缺一项 -10 |
| **具体性** | 25% | Given 有具体数据（手机号/金额/ID） | 无具体数据 -5/项 |
| **可验证性** | 20% | Then 有明确断言 | 模糊断言 -5/项 |
| **语法正确性** | 15% | Gherkin 语法正确 | 语法错误 -5/处 |
| **可维护性** | 10% | Scenario <20 行，Feature <10 个 Scenario | 超标 -2/项 |

**评分等级**：
- 🟢 **优秀**：80-100 — 可直接用于开发
- 🟡 **良好**：60-79 — 小修后可用
- 🔴 **需重构**：<60 — 质量问题严重

---

## 📋 使用示例

### 问答模式流程

```
你: bdd grill 登录功能

Bot: Step 0: 这个功能属于哪种类型？
  A. 核心业务（下单/支付/登录）—— 高可靠性优先，异常场景必须全覆盖
  B. 辅助功能（搜索/筛选/导出）—— 快速交付，边界情况可简化
  C. 管理后台（配置/报表/权限）—— 数据准确性优先，权限控制要严格

你: A

Bot: Step 1: 谁会使用这个功能？
  A. 买家/客户 —— 关注操作便捷、错误提示友好
  B. 卖家/商家 —— 关注效率批量操作、数据统计
  ...

[继续直到所有步骤完成]

Bot: ✅ 已生成 6 个 Scenario：
  - 主流程：登录成功，跳转主页
  - 异常场景：密码错误、账号不存在、输入为空
  - 边界场景：超长密码、特殊字符

📁 输出路径：~/.bdd-skill/auth/01-登录.feature
```

---

## 🔧 安装

```bash
# Hermes 安装
hermes skills install https://github.com/relunctance/bdd-skill

# 或手动克隆
git clone https://github.com/relunctance/bdd-skill.git ~/.hermes/skills/bdd-skill
```

---

## 📚 文档

- [SKILL.md](./SKILL.md) — 完整技能文档
- [references/gherkin-syntax.md](./references/gherkin-syntax.md) — Gherkin 语法速查
- [references/bdd-examples.md](./references/bdd-examples.md) — 各领域示例（电商/支付/社交/CRM）
- [references/anti-patterns.md](./references/anti-patterns.md) — 常见 BDD 反模式

---

## 🧪 测试

```bash
# 测试场景在 tests/ 目录下
# 每个 .feature 文件覆盖技能的不同方面
```

---

## 🤝 贡献

欢迎贡献！请阅读 [SKILL.md](./SKILL.md) 了解设计原则，以及 6 个测试套件了解预期行为。

---

## 📄 许可证

MIT — [relunctance](https://github.com/relunctance)
