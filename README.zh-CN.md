# OAK V5 — Orca Agent Kit

[English](README.md) | 中文

OAK 是一套在 [Orca](https://github.com/stablyai/orca) 上运行 AI 开发团队的制度，适合一个人（Owner）同时用多个 AI agent 推进好几个软件项目。V5 分为两层：

- **Leads（管理层）**：Chief of Staff、Product Lead、Design Lead、Engineering Lead、QA Lead。它们是常驻的 Orca Bot，负责做什么、做得对不对、怎么向 Owner 汇报。
- **Crew（执行层）**：Pi Crew、OpenCode2 Crew、Codex Crew、Claude Crew、Grok Crew。它们由 Engineering Lead 临时派出，负责怎么做，做完即释放。

```mermaid
flowchart TB
    R["Owner"] <-->|"每日汇总 · 待决清单 · 你的决定"| CoS["Chief of Staff"]
    R -.->|"定义阶段直接讨论"| PL["Product Lead"]
    R -.-> DL["Design Lead"]
    subgraph Leads["OAK Leads · 常驻 Orca Bot"]
        CoS
        PL
        DL
        EL["Engineering Lead"]
        QA["QA Lead"]
    end
    EL -->|"派工 · 收结果"| Crew
    subgraph Crew["OAK Crew · 临时 Worker"]
        PI["Pi Crew"]
        OC["OpenCode2 Crew"]
        CX["Codex Crew"]
        CL["Claude Crew（只读）"]
        GK["Grok Crew（只读）"]
    end
    Crew --> REC["GitHub Issue/PR · Orca Run · 项目文档"]
```

## 它解决什么问题

- **流程太重。** 流程强度按项目和单次改动的风险分成三档，资金、权限、迁移类代码才走全套。
- **等 Owner 的事太多、太散。** Owner 只在三个地方出现：批准上线包、回复每日待决清单、做上线决定。
- **汇报看不懂。** 给 Owner 的汇报每天一页，用大白话；证据另外存放。
- **过度设计。** 开工前由另一家公司的模型做简化审查；执行中有五项警戒线。
- **规则只增不减。** 每月复盘，没起过作用的规则拿出来讨论要不要删。
- **规则只靠模型自觉。** 每条规则都放进对应的执行层；绝对不能发生的事由分支保护、CI 必过检查和凭据隔离来保证，不只写在提示词里。
- **问题发现得太晚。** 铺开开发前，先用一条端到端的薄切片验证高风险假设；正式验收仍然放在最后。

## 从哪里开始

| 你是 | 读什么 |
| --- | --- |
| Owner | [用户手册](docs/USER_MANUAL.zh-CN.md) |
| Codex（安装或维护） | [AGENTS.md](AGENTS.md) → [安装步骤](install/INSTALL.zh-CN.md) |
| 任何 Lead 或 Crew | [OAK 总则](oak/OAK.zh-CN.md)，再读自己的角色文件 |
| 想了解为什么这样设计 | [设计说明](docs/DESIGN.zh-CN.md) |

## 快速安装

需要：Orca（打开 Bots 和实验功能 Orchestration）、Codex、Claude Code，以及 GitHub。Pi、OpenCode2、Grok 是可选的。

在 Orca 里打开本仓库（或你的 fork），对 Codex 说：

```
先读 AGENTS.md，再按 install/INSTALL.zh-CN.md 从第 0 步开始安装 OAK V5，用中文版（zh-CN）。
需要我在界面上操作的，列成清单给我；任何一步失败两次就停下来告诉我。
```

规则文件会装到 `~/.config/oak-v5/`，和已有的部署并行，不会改动它们。

## 文件地图

每个文件都有英文版（`X.md`）和中文版（`X.zh-CN.md`）。安装时选一种语言，所选版本会以标准文件名部署。

| 文件 | 管什么 |
| --- | --- |
| `oak/OAK` | 总则：两层结构、设计原则、生命周期、档位、警戒线、授权、记录、汇报、失败处理、运行环境、度量 |
| `oak/MONEY_SAFETY` | 资金、权限、生产迁移、儿童与患者资料的底线 |
| `oak/ENFORCEMENT` | 三个执行层，以及每条关键规则由哪一层保证 |
| `leads/<角色>/SOUL` | 五个 Lead 各自的职责和边界 |
| `leads/design-lead/skills/owner-design-workflow/SKILL` | 设计流程 skill（可以填写 Owner 的偏好） |
| `crew/ROUTING` | 派哪个 Crew，以及 Orca orchestration 的用法（给 Engineering Lead） |
| `crew/CREW_BRIEF` | Crew 的简报格式、交回格式和工作约定 |
| `templates/` | 上线包、授权表、技术方案、简化审查、每日汇总、Issue 状态、GitHub Project 视图、复盘、项目切换段落；`templates/ci/oak-guards.yml` 是 CI 护栏模板 |
| `install/` | 安装步骤，以及 `install.sh`、`verify.sh` 两个脚本 |
| `docs/` | 用户手册、设计说明 |

## 版本与许可

当前版本见 [VERSION](VERSION)，变更记录见 [CHANGELOG](CHANGELOG.md)。许可：[MIT](LICENSE)。
