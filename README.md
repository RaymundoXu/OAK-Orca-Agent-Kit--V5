# OAK V5 — Orca Agent Kit

OAK 是 Raymond 在 [Orca](https://github.com/stablyai/orca) 上运行的 AI 开发团队制度。V5 把原来的 OAK V4 和 Bot Team 1.0 合并成一套，分为两层：

- **Leads（管理层）**：Chief of Staff、Product Lead、Design Lead、Engineering Lead、QA Lead。它们是常驻的 Orca Bot，负责做什么、做得对不对、怎么向 Raymond 汇报。
- **Crew（执行层）**：Pi Crew、OpenCode2 Crew、Codex Crew、Claude Crew、Grok Crew。它们由 Engineering Lead 临时派出，负责怎么做，做完即释放。

```mermaid
flowchart TB
    R["Raymond（Owner）"] <-->|"每日汇总 · 待决清单 · 你的决定"| CoS["Chief of Staff"]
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

## 从哪里开始

| 你是 | 读什么 |
| --- | --- |
| Raymond | [用户手册](docs/USER_MANUAL.md) |
| Codex（安装或维护） | [AGENTS.md](AGENTS.md) → [安装步骤](install/INSTALL.md) |
| 任何 Lead 或 Crew | [OAK 总则](oak/OAK.md)，再读自己的角色文件 |
| 想了解为什么这样设计 | [设计说明](docs/DESIGN.md) |

## 文件地图

每条规则只在一个地方出现：

| 文件 | 管什么 |
| --- | --- |
| `oak/OAK.md` | 总则：两层结构、设计原则、生命周期、档位、警戒线、授权、记录、汇报、失败处理、运行环境、度量 |
| `oak/MONEY_SAFETY.md` | 资金、权限、生产迁移、儿童与患者资料的底线 |
| `leads/<角色>/SOUL.md` | 五个 Lead 各自的职责和边界 |
| `leads/design-lead/skills/raymond-design-workflow/SKILL.md` | Raymond 的设计流程原文 |
| `crew/ROUTING.md` | 派哪个 Crew，以及 Orca orchestration 的用法（给 Engineering Lead） |
| `crew/CREW_BRIEF.md` | Crew 的简报格式、交回格式和工作约定 |
| `templates/` | 上线包、授权表、技术方案、简化审查、每日汇总、Issue 状态、复盘、项目切换段落 |
| `install/` | Codex 用的安装步骤和脚本 |
| `docs/USER_MANUAL.md` | 给 Raymond 的使用手册 |
| `docs/DESIGN.md` | 设计说明：V4 的问题、Orca 能力盘点、新旧对比 |

## 安装位置

规则文件安装到 `~/.config/oak-v5/`，和 V4 的 `~/.config/orca-oak/` 并行，互不影响。Beam Wallet 上线前继续使用 V4。

## 版本

当前版本见 [VERSION](VERSION)，变更记录见 [CHANGELOG](CHANGELOG.md)。本仓库：[RaymundoXu/OAK-Orca-Agent-Kit--V5](https://github.com/RaymundoXu/OAK-Orca-Agent-Kit--V5)。V4 及更早版本的原文在 [RaymundoXu/orca-oak](https://github.com/RaymundoXu/orca-oak)。
