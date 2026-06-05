# bdd-skill

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![version](https://img.shields.io/badge/version-1.0.0-green.svg)](https://github.com/relunctance/bdd-skill)
[![platforms](https://img.shields.io/badge/platforms-hermes-blue.svg)](https://github.com/relunctance/bdd-skill)
[![category](https://img.shields.io/badge/category-productivity-purple.svg)](https://github.com/relunctance/bdd-skill)

📖 [中文版 README](README_zh.md)

> BDD (Gherkin) Requirements Document Generator — Turn business requirements into human-readable BDD scenarios

**bdd-skill** generates structured BDD (Behavior-Driven Development) documents from business requirements. It helps business stakeholders and developers speak the same language through clear, executable specifications.

---

## 🎯 Pain Points Solved

### Business Side
| Pain Point | Impact |
|------------|--------|
| **Unclear requirements** | Business writes PRD, developers can't understand. Constant back-and-forth kills productivity |
| **Missing edge cases** | "We didn't think of that scenario" — leads to hotfixes and delayed launches |
| **Vague acceptance criteria** | "Make it good enough" — infinite rework, frustrated clients |
| **Terminology ambiguity** | Business says "user", developer interprets differently — costly rewrites |
| **Frequent changes** | Requirements change mid-sprint, previous work wasted |

### Developer Side
| Pain Point | Impact |
|------------|--------|
| **High comprehension cost** | 10-page PRD, can't extract 5 key scenarios — direction errors |
| **Missing boundary conditions** | Passes unit tests, fails QA — forced hotfixes |
| **Test case design difficulty** | Don't know what to test — anxiety and inconsistent quality |
| **TDD initiation barrier** | Want to use TDD but don't know where to start — stuck |
| **Outdated documentation** | Docs say one thing, code does another — integration rework |

### QA/Testing Side
| Pain Point | Impact |
|------------|--------|
| **Unclear test coverage** | Don't know which scenarios to test — tested yet still broken |
| **Experience-dependent quality** | Senior testers rely on intuition, juniors are lost — inconsistent |
| **Uncertain regression scope** | Changed one small feature, unsure what breaks — afraid to ship |
| **Scenario description mismatch** | Dev tests differ from product specs — wasted effort |
| **Complex data preparation** | Need dozens of test data entries, don't know how to organize — one day setup, one hour testing |

### Team/Management Side
| Pain Point | Impact |
|------------|--------|
| **Sprint planning difficulty** | Don't know how many tasks a requirement needs — inaccurate estimates |
| **Unaligned acceptance** | Product says done, dev says not yet — conflict and tension |
| **Slow onboarding** | New hire asks "what does this feature do?", no one has time to explain |
| **Fragmented documentation** | Requirements scattered across PRD, meeting notes, email, IM — can't find anything |
| **Knowledge loss risk** | Core person leaves, no one understands the feature — maintenance nightmare |

---

## 🚀 Quick Start

```bash
# Mode 1: Q&A Mode (Recommended)
bdd grill           # or: bdd问我

# Mode 2: PRD Parse Mode
bdd parse PRD.md    # or: prd转bdd

# Mode 3: Template Mode
bdd template        # or: bdd模板
```

> **中文用户**: [中文版 README](./README_zh.md)

---

## 📖 Trigger Words

| Mode | Chinese Triggers | English Triggers |
|------|-----------------|------------------|
| Q&A Mode | `bdd问我` / `bdd问答` / `帮我写bdd` | `bdd grill` / `bdd ask` |
| PRD Parse | `bdd解析` / `bdd转换` / `prd转bdd` | `bdd parse` / `bdd convert` |
| Template | `bdd模板` / `bdd样例` | `bdd template` / `bdd sample` |
| General | `bdd帮助` | `bdd help` |

---

## 🎯 Core Features

| Feature | Description |
|---------|-------------|
| **Q&A Mode** | 7-step guided conversation, one question at a time with recommended answers |
| **PRD Parse** | Batch convert PRD documents to BDD scenarios |
| **Template Mode** | Output ready-to-use BDD template |
| **Quality Scoring** | AI self-review with 5-dimension scoring (completeness/specificity/verifiability/syntax/maintainability) |
| **Breakpoint Recovery** | Auto-save progress, resume from where you left off |
| **Rollback** | Step back to previous question and re-answer |
| **Invalid Input Detection** | Recognize and reject invalid answers |
| **Scenario Outline** | Auto-merge similar scenarios with Examples table |
| **Output Path** | Auto-detect project root, use `{project}/.bdd/` or `~/.bdd-skill/` |
| **File Safety** | Default backup before overwrite (`xxx.feature.bak.{timestamp}`) |
| **Bilingual** | Chinese + English trigger words and documentation |

---

## 📁 Output Structure

```
{project}/.bdd/{module}/01-{feature}.feature
# or
~/.bdd-skill/{module}/01-{feature}.feature
```

Generated files include:
- Header comment with usage instructions
- Generation timestamp
- Scenario Outline for similar test data

---

## 🎨 Quality Scoring System

| Dimension | Weight | Check | Penalty |
|-----------|--------|-------|---------|
| **Completeness** | 30% | Main flow + Exception + Boundary | -10 per missing |
| **Specificity** | 25% | Given has concrete data (phone/amount/ID) | -5 per item |
| **Verifiability** | 20% | Then has clear assertions | -5 per vague |
| **Syntax** | 15% | Gherkin syntax correct | -5 per error |
| **Maintainability** | 10% | Scenario <20 lines, Feature <10 scenarios | -2 per violation |

**Score Levels**:
- 🟢 **Excellent**: 80-100 — Ready for development
- 🟡 **Good**: 60-79 — Minor fixes needed
- 🔴 **Needs Refactor**: <60 — Significant issues

---

## 📋 Usage Example

### Q&A Mode Flow

```
You: bdd grill 登录功能

Bot: Step 0: 这个功能属于哪种类型？
  A. 核心业务（下单/支付/登录）—— 高可靠性优先，异常场景必须全覆盖
  B. 辅助功能（搜索/筛选/导出）—— 快速交付，边界情况可简化
  C. 管理后台（配置/报表/权限）—— 数据准确性优先，权限控制要严格

You: A

Bot: Step 1: 谁会使用这个功能？
  A. 买家/客户 —— 关注操作便捷、错误提示友好
  B. 卖家/商家 —— 关注效率批量操作、数据统计
  ...

[continues until all steps complete]

Bot: ✅ 已生成 6 个 Scenario：
  - 主流程：登录成功，跳转主页
  - 异常场景：密码错误、账号不存在、输入为空
  - 边界场景：超长密码、特殊字符

📁 输出路径：~/.bdd-skill/auth/01-登录.feature
```

---

## About

**bdd-skill** is a Hermes-native skill that helps teams write BDD (Behavior-Driven Development) scenarios using Gherkin syntax. It transforms vague requirements into structured, human-readable scenarios through three modes:

- **Q&A Mode** — Guided 7-step conversation with recommended answers
- **PRD Parse Mode** — Batch convert existing PRD documents
- **Template Mode** — Output ready-to-use BDD templates

**Key differentiators:**
- Built-in quality scoring (5-dimension self-review)
- Breakpoint recovery (resume from where you left off)
- Bilingual triggers (Chinese + English)
- Scenario Outline auto-merging for similar test data
- File safety (auto-backup before overwrite)

---

## 🔧 Installation

```bash
# For Hermes
hermes skills install https://github.com/relunctance/bdd-skill

# Or manually clone
git clone https://github.com/relunctance/bdd-skill.git ~/.hermes/skills/bdd-skill
```

---

## 📚 Documentation

- [SKILL.md](./SKILL.md) — Full skill documentation
- [references/gherkin-syntax.md](./references/gherkin-syntax.md) — Gherkin syntax quick reference
- [references/bdd-examples.md](./references/bdd-examples.md) — Domain examples (e-commerce/payment/social/CRM)
- [references/anti-patterns.md](./references/anti-patterns.md) — Common BDD anti-patterns

---

## 🧪 Testing

```bash
# Test scenarios are in tests/ directory
# Each .feature file covers different aspects of the skill
```

---

## 🤝 Contributing

Contributions welcome! Please read the [SKILL.md](./SKILL.md) for design principles and the 6 test suites for expected behavior.

---

## 📄 License

MIT — [relunctance](https://github.com/relunctance)
