# OAK V5 设计说明

本文记录 V5 为什么这样设计，依据是 2026-11-25 对 Beam Wallet、Recon Portal、Siskin Workdock 三个项目和 OAK V4、Bot Team 1.0 仓库的检查。规则本身在 `oak/` 和 `leads/`，这里只讲原因。

## 1. V4 的问题

### 1.1 三个项目里看到的现象

| 项目 | 代码量 | 文档量 | 现象 |
| --- | --- | --- | --- |
| Recon Portal | 约 9.4 万行 | 678 个文档文件，约 41 万词，其中决策记录 4 万多词 | CURRENT_STATE 里满是编号和哈希；多次因 macOS 锁屏停工 |
| Beam Wallet | 主干约 4,300 行，候选改动约 3,900 行 | 三个 Issue 正文合计超过 10 万字符 | 处处“NOT VERIFIED”，在等 Finance、银行、归档等角色签字，而这些角色其实都是 Raymond；切片逐个审查；因 Chrome 锁屏停工 |
| Siskin Workdock | 约 8,500 行 | 一份 370 词的 MVP 说明 | 用 Lovable 和几行规则就推进得很顺 |

### 1.2 OAK 和 Bot Team 重复写了同一件事

| 主题 | Bot Team 1.0 | OAK V4 | 后果 |
| --- | --- | --- | --- |
| 工程负责人 | Engineering Director | OAK Director | 两个 Director，工程路径多一层交接 |
| 上下文恢复 | HARNESS 第 3 节、各 SOUL | 13_CONTEXT_CONTINUITY | 每次开工重建两遍 |
| 失败与未知结果 | HARNESS 第 8 节、各 SOUL | 00、01、08 | 措辞不同，模型按更严的执行 |
| 审批与授权 | OWNER_WORKFLOW、HARNESS 第 7 节 | 06_HUMAN_GATES | 门槛叠加，等 Raymond 的事更多 |
| 独立审查 | Design、QA 独立验收 | 04、05 的 I 门 | 同一版本被审两次 |
| 状态 | GitHub Project 只能由 Delivery 写 | Issue 和 Orca 各管一部分 | 每次更新状态都要转一手 |
| 交接 | 8 项字段 + ACK | 09_WORKER_HANDOFF | 一次交接写两份回执 |

### 1.3 文字规则重写了 Orca 自带的功能

V4 用文字约束“最多三个未结束的 Worker”“只收已结算的结果”“上下文重建”“Director 拥有的 Gate”。这些 Orca orchestration 本来就提供了：Task 和 Dispatch 的状态、worker_done 只发一次并带两个编号、`dispatch-show --preamble`、未确认的消息会重发、decision gate。文字规则只能靠模型自觉遵守，而且每次开工都要先读一遍。V5 把这些交给 Orca，文字只保留 Orca 不可能知道的业务底线。

## 2. Orca 能力盘点（查阅于 2026-11-25）

| 能力 | V5 怎么用 | 限制 |
| --- | --- | --- |
| [Orchestration](https://orca.dev/docs/cli/orchestration)：Run、Task、Dispatch、Worker、消息、decision gate | Engineering Lead 作为 Coordinator；一个功能一个 Run；需要 Raymond 决定的事建成 gate | 实验功能；文档没写并行上限，只写了嵌套深度默认 4 |
| [Bots](https://orca.dev/docs/bots)：常驻、有 soul 和 memory，可接 Slack、GitHub、Linear | 五个 Lead | 只在电脑开机联网时工作；外部请求最多等一天 |
| [Bot 定时与触发](https://orca.dev/docs/bots) | Chief of Staff 的每日汇总、警戒线检查 | 模板定时默认关闭 |
| [权限模式](https://orca.dev/docs/bots/security)：Ask for approval / Accept edits / Approve for me / Full access | Chief of Staff、QA Lead 用 Ask for approval | 默认是 Full access；官方说明不是硬性保证；Bot 在 GitHub 上都以 Raymond 的身份操作 |
| [Automations](https://orca.dev/docs/cli/automations) | 定时任务的备选方式 | — |
| [Remote Orca Server、SSH、云 VM](https://orca.dev/docs/ways-to-run) | 暂不使用（没有常开机器） | 以后有预算可上，规则不用改 |
| Keep computer awake | 现在的运行方式 | 合上 Mac 的盖子仍会睡眠 |
| [手机 App、Design Mode、Computer Use](https://github.com/stablyai/orca) | 手机上看汇总、批 gate；Design Lead 用 Design Mode；QA Lead 点通真实流程 | 依赖桌面会话 |

## 3. 设计原则

见 `oak/OAK.md` 第 2 节，共六条：一层管一件事；Orca 能保证的不写成文字；强度跟着风险走；Raymond 只在三个地方出现；写给 Raymond 的和留档的分开；规则要能证明自己有用。

## 4. V4 与 V5 对比

| 方面 | V4 + Bot Team 1.0 | V5 |
| --- | --- | --- |
| 工程路径上的管理层级 | 3 层 | 1 层（Engineering Lead） |
| 每个功能的交接 | 每次跨部门一次，每次写 8 项 + ACK | 固定 3 次 |
| 会主动找 Raymond 的 Bot | 5 个 | 1 个（Chief of Staff） |
| Raymond 的批准点 | 分散在各个 Issue，还要替不存在的角色签字 | 上线包、每日待决清单、上线决定 |
| 审查 | 每个切片分别过 Design 和 QA，另有 OAK 的 I 门 | 每个集成版本审一次，强度按档位；高风险档换一家模型审 |
| 工作量什么时候暴露 | 做到一半才发现 | 批准上线包时就看到；超线自动提醒 |
| 防过度设计 | 同类模型的管理层持续监督 | 开工前换一家模型做简化审查，加上警戒线 |
| 规则文件 | 36 个，约 1.1 万词，两套体系重叠 | 每条规则只出现一次 |
| 规则会不会减少 | 只加不减；改制度要先跑试点 | 每月复盘，没起作用的交 Raymond 决定是否删除 |

## 5. 代价与应对

| 代价 | 应对 |
| --- | --- |
| 工程路径上少了一层常驻监督 | 高风险档由不同公司的模型独立验证；开工前有简化审查；执行中有警戒线 |
| Chief of Staff 写错，Raymond 会被误导 | 每条汇总附证据链接；每周抽查 |
| 上线包批准后改范围要走变更流程 | 这是有意的：改范围时能看到代价 |
| Orchestration 是实验功能 | 只用官方文档里的命令；Orca 升级后先在 sandbox 里试 |
| Bot 没有各自的 GitHub 权限隔离 | 独立性靠不同会话和不同模型保证；main 分支设保护，合并需要审查通过 |
| 没有常开机器，合盖就停 | Keep computer awake；需要 Raymond 在场的事排在白天；以后可换 Remote Orca Server |
