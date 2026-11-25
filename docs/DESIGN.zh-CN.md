# OAK V5 设计说明

[English](DESIGN.md) | 中文

本文说明 V5 为什么这样设计。规则本身在 `oak/` 和 `leads/`，这里只讲原因。V5 来自一个私有部署：一位 Owner 用 Orca 同时跑多个业务软件项目，先后用过 OAK V2 到 V4，以及一套五个 Director Bot 的“Bot Team”。下面的观察都来自那个部署，已经去掉了项目和公司信息。

## 1. 旧版本的问题

### 1.1 在几个项目里看到的现象

| 项目类型 | 规模 | 现象 |
| --- | --- | --- |
| 财务对账门户 | 约 9 万行代码；文档约 40 万词，其中决策记录 4 万多词 | 状态文件里满是编号和哈希，Owner 读不下去；多次因为电脑锁屏而停工 |
| 钱包迁移与上线 | 主干约 4 千行，候选改动约 4 千行；三个 Issue 的正文合计超过 10 万字符 | 处处写着“未验证”，在等 Finance、银行、归档等角色签字，而这些角色其实都是 Owner 本人；开发切片逐个审查；因为浏览器锁屏而停工 |
| 内部工具原型 | 约 8 千行；一份几百词的 MVP 说明 | 用低代码工具加几行规则，推进得很顺 |

结论：流程的重量和项目风险不匹配；写给 Owner 的内容，Owner 读不了；等 Owner 的事情没有统一入口。

### 1.2 两套制度重复写了同一件事

| 主题 | Bot Team | OAK V4 | 后果 |
| --- | --- | --- | --- |
| 工程负责人 | Engineering Director | OAK Director | 两个 Director，工程路径上多一层交接 |
| 上下文恢复 | 共享协议、各 SOUL | 上下文连续性协议 | 每次开工要重建两遍 |
| 失败与结果不明 | 共享协议、各 SOUL | 总则、Director 规则、回滚规则 | 措辞不同，模型按更严的那套执行 |
| 审批与授权 | Owner 工作流、共享协议 | Human Gates | 门槛叠加，等 Owner 的事更多 |
| 独立审查 | Design、QA 各自独立验收 | 独立验证门 | 同一个版本被审两次 |
| 状态 | GitHub Project 只能由 Delivery 写 | Issue 和 Orca 各管一部分 | 每次更新状态都要转一手 |
| 交接 | 8 项字段 + ACK | Worker 交接合同 | 一次交接写两份回执 |

### 1.3 文字规则重写了 Orca 自带的功能

V4 用文字规定“最多三个未结束的 Worker”“只收已结算的结果”“上下文重建”“Director 拥有的 Gate”。这些 Orca orchestration 本来就提供了：Task 和 Dispatch 的状态、只发一次并带两个编号的 worker_done、`dispatch-show --preamble`、一直重发直到被确认的消息，以及 decision gate。文字规则只能靠模型自觉遵守，而且每次开工都要先读一遍。V5 把这些交给 Orca，文字只保留 Orca 不可能知道的业务底线。

## 2. Orca 能力盘点（查阅于 2026-11-25）

| 能力 | V5 怎么用 | 限制 |
| --- | --- | --- |
| [Orchestration](https://orca.dev/docs/cli/orchestration)：Run、Task、Dispatch、Worker、消息、decision gate | Engineering Lead 担任 Coordinator；一个功能一个 Run；需要 Owner 决定的事建成 gate | 实验功能；文档没写并行上限，只写了嵌套深度默认为 4 |
| [Bots](https://orca.dev/docs/bots)：常驻，有 soul 和 memory，可以接 Slack、GitHub、Linear | 五个 Lead | 只在电脑开机、联网时工作；外部请求最多等一天 |
| [Bot 定时与触发](https://orca.dev/docs/bots) | Chief of Staff 的每日汇总和警戒线检查 | 模板定时默认关闭 |
| [权限模式](https://orca.dev/docs/bots/security)：Ask for approval / Accept edits / Approve for me / Full access | Chief of Staff 和 QA Lead 用 Ask for approval | 默认是 Full access；官方说明这不是硬性保证；Bot 在 GitHub 上都以 Owner 的身份操作 |
| [Automations](https://orca.dev/docs/cli/automations) | 定时任务的另一种做法 | — |
| [Remote Orca Server、SSH、云 VM](https://orca.dev/docs/ways-to-run) | 有常开机器时首选 | 云 VM 是实验功能，费用自付 |
| Keep computer awake | 没有常开机器时用 | 合上 Mac 的盖子仍会睡眠 |
| [手机 App、Design Mode、Computer Use](https://github.com/stablyai/orca) | 在手机上看汇总、批 gate；Design Lead 用 Design Mode；QA Lead 点通真实流程 | 依赖桌面会话 |

## 3. 设计原则

见 `oak/OAK.md` 第 2 节，共六条：一层管一件事；Orca 能保证的不写成文字；强度跟着风险走；Owner 只在三个地方出现；写给 Owner 的和留档的分开；规则要能证明自己有用。

## 4. 旧版本和 V5 的对比

| 方面 | V4 + Bot Team | V5 |
| --- | --- | --- |
| 工程路径上的管理层级 | 3 层 | 1 层（Engineering Lead） |
| 每个功能的交接 | 每次跨部门一次，每次写 8 项字段加 ACK | 固定 3 次 |
| 会主动找 Owner 的 Bot | 5 个 | 1 个（Chief of Staff） |
| Owner 的批准点 | 分散在各个 Issue 里，还要替其实就是自己的角色签字 | 上线包、每日待决清单、上线决定 |
| 审查 | 每个切片分别过 Design 和 QA，OAK 另有一道独立验证门 | 每个集成版本审一次，强度按档位；高风险档换一家模型来审 |
| 工作量什么时候暴露 | 做到一半才发现 | 批准上线包时就能看到；超线会自动提醒 |
| 防过度设计 | 靠同类模型的管理层持续监督 | 开工前换一家模型做简化审查，执行中有警戒线 |
| 规则文件 | 36 个，约 1.1 万词，两套体系重叠 | 每条规则只出现一次 |
| 规则会不会变少 | 只加不减；改制度要先跑试点 | 每月复盘，没起过作用的规则交 Owner 决定是否删除 |

## 5. 代价与应对

| 代价 | 应对 |
| --- | --- |
| 工程路径上少了一层常驻监督 | 高风险档由不同公司的模型独立验证；开工前有简化审查；执行中有警戒线 |
| Chief of Staff 写错，Owner 会被误导 | 每条汇总都附证据链接；每周抽查 |
| 上线包批准后再改范围，要走变更流程 | 这是有意的：改范围时能看到代价 |
| Orchestration 还是实验功能 | 只用官方文档里的命令；Orca 升级后先在测试仓库里试 |
| Bot 没有各自的 GitHub 权限隔离 | 独立性靠不同会话和不同模型保证；硬性规则落在第 3 层（分支保护、CI 必过检查、凭据隔离），见 `oak/ENFORCEMENT.md` |
| 没有常开机器时，合盖就停 | 用 Keep computer awake；需要 Owner 在场的事排在白天；有条件时换成 Remote Orca Server |
