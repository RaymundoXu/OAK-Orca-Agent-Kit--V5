# 规则的三个执行层

OAK 的规则按“靠什么来保证”分成三层。新增规则时先问：它属于哪一层？**能放进下层的，就不要只写在上层。**

| 层 | 靠什么保证 | 适合什么规则 | 失效时会怎样 |
| --- | --- | --- | --- |
| **1 判断层** | SOUL、skill、提示词 | 需要判断的事：范围取舍、设计好坏、哪种方案更简单 | 模型可能理解偏差，靠复盘纠正 |
| **2 流程层** | Orca orchestration、GitHub Issue/PR、GitHub Project | 顺序和状态：谁先谁后、等谁决定、结果交给谁 | Orca 或 GitHub 会记录偏差，Chief of Staff 能发现 |
| **3 硬性护栏** | GitHub 分支保护、CI 必过检查、凭据隔离、环境隔离、数据库约束 | 绝对不能违反的事：不能直接改 main、不能泄露机密、不能未经批准上生产、不能重复付款 | 即使某个 Agent 违反了自己的 SOUL，也**没有能力**完成这个操作 |

原则：**第 3 层的规则，不能只靠第 1 层来保证。** 例如 QA Lead 可以读代码，但它的运行环境里根本不应该有生产写入凭据；就算它违反 SOUL，也做不到。

## 关键规则落在哪一层

| 规则 | 主要执行层 | 具体机制 | 剩余风险 |
| --- | --- | --- | --- |
| 不能直接改 main | 3 | 分支保护或 ruleset：必须走 PR，必过检查通过才能合并，禁止强制推送 | 私有仓库在 GitHub 免费套餐下用不了分支保护，见下文“套餐限制” |
| 不能提交凭据和敏感数据 | 3 | CI 里的机密扫描设为必过检查；`.gitignore` 排除本机文件 | 扫描规则漏报；配合第 1 层的规则 |
| 未经批准不能上生产 | 3 | 生产凭据只放在部署环境里（例如 GitHub Environments 设 Owner 为必需审批人），或只在 Owner 本人手上；Agent 的电脑上只有测试和预发布凭据 | 如果生产凭据放在 Agent 能读到的地方，这条就退化为第 1 层 |
| 不能重复付款、账本不重不漏 | 3 | 代码里用幂等键加数据库唯一约束；相关测试是 CI 必过检查 | 约束设计错误；靠高风险档的独立审查发现 |
| 金额精确到分 | 3 | 类型和数据库字段用整数分；CI 里的金额测试 | 同上 |
| 高风险档必须由不同公司的模型独立审查 | 2 + 3 | 流程层：Engineering Lead 必须把集成候选交给 QA Lead；硬性层：main 合并要求 QA Lead 的结论检查通过（见 `templates/ci/oak-guards.yml` 的说明） | 所有 Bot 共用 Owner 的 GitHub 身份，GitHub 分不清是谁批准的，见下文“身份限制” |
| 等 Owner 决定的事不能自己放行 | 2 | Orca gate 卡住任务；B 类按 `oak/OAK.md` 第 5 节的超时规则 | resolve gate 本身是 Agent 的动作；Chief of Staff 每天核对 gate 和 Issue 记录是否一致 |
| 只读 Crew 不改代码 | 1 + 2 | Orca 权限模式；Crew 只在 Engineering Lead 分配的 worktree 里工作 | 权限模式不是硬性保证；任何改动最后仍要经过 PR 和必过检查 |
| QA Lead 不改代码 | 1 + 3 | Ask for approval 权限模式；即使改了，也必须走 PR，不能直接进 main | 同上 |
| 同时最多 3 个未结束的 Crew | 1 + 2 | Engineering Lead 的规则；Chief of Staff 每次检查警戒线时用 `orca orchestration task-list` 数一遍 | Orca 不强制上限；超出时主要多花额度，不会造成数据损害 |
| 不改模型、计费、权限 | 1 | 角色规则 | Agent 能碰到账号设置时无法完全防住；不要在 Agent 能读到的地方放管理员凭据 |

## 套餐限制

GitHub 免费套餐下，分支保护和 ruleset 只对公开仓库可用；私有仓库需要 Pro、Team 或 Enterprise。可选做法：

1. **升级到 GitHub Pro**（个人账户），然后给每个业务仓库的 main 开保护。这是最省事的完整方案。
2. **开源或公开的仓库**（例如 OAK 本身）：直接开保护。
3. **暂时不升级**：CI 照样跑，并把结果写进 PR；Engineering Lead 不得在检查失败时合并。这样只是第 2 层，不是硬性护栏，要在授权表里写明这一点。

## 身份限制

Orca Bot 在 GitHub 上都以 Owner 的身份操作，所以 GitHub 的“必须有人批准 PR”分不清是 Owner 批准的还是 Bot 批准的。需要真正的人工批准门槛时，可以选：

- 给 Bot 单独建一个 GitHub 账号（machine user）或 GitHub App，只给写分支和开 PR 的权限；main 合并要求 Owner 本人批准。
- 或者生产部署只能由 Owner 本人在 GitHub Environments 里批准。

在这之前，“谁批准的”只能靠第 2 层记录，不能当作硬性保证。

## 安装时怎么落地

安装步骤第 7 步会逐个仓库检查这些护栏，列出缺什么。所有修改仓库设置的动作都属于 C 类，必须 Owner 明确批准后才执行。
