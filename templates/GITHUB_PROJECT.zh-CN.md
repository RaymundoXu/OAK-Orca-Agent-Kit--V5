# GitHub Project 管理视图

GitHub Project 不是第二个事实源，而是 Owner 监督整个团队的**可靠管理视图**。事实写在 Issue 和 PR 里；Project 的字段由 Chief of Staff 按 Issue 同步，保证 Board 和实际状态一致。

## 谁写什么

| 角色 | 写什么 |
| --- | --- |
| 各 Lead | 只写自己负责的 Issue 正文（`templates/ISSUE_STATUS.md`）和评论，不改 Project 字段 |
| Chief of Staff | **Project 字段唯一的写入者**。每次检查警戒线时（工作日每 2 小时）和出每日汇总前，按 Issue 同步一遍 |
| Owner | 可以直接改 Priority 和 Due；Chief of Staff 下次同步时以 Owner 的改动为准，并写回 Issue |

只有一个写入者，就不会出现几个 Bot 互相覆盖字段的情况。

## 字段

| 字段 | 取值 | 从哪里来 |
| --- | --- | --- |
| Status | Backlog / Ready / In progress / In review / Blocked / Done | 见下方“状态对照” |
| Stage | Define / Early validation / Deliver / Verify / Release / Done | Issue 正文的“阶段” |
| Lead | Product / Design / Engineering / QA / Chief of Staff | Issue 正文里“下一步”的负责人 |
| Tier | Light / Standard / High-risk | 上线包 |
| Priority | P0 / P1 / P2 / P3 | Owner 或 Product Lead |
| Due | 日期 | Issue 正文的“预计完成” |
| Needs Owner | None / B / C | Issue 里未处理的“待 Owner 决定”评论 |
| Risk | Low / Medium / High | Issue 正文；超警戒线时至少为 Medium |
| Deliverable | 链接 | 集成候选 PR 或原型链接 |
| Acceptance | 链接 | 上线包第 4 节“验收清单” |
| Evidence | 链接 | QA Lead 的结论评论，或 `evidence/` 下的记录 |

## 状态对照

| Issue 的情况 | Status |
| --- | --- |
| 已登记，还没批准上线包 | Backlog |
| 上线包已批准，还没开工 | Ready |
| 定义、早期验证、交付中 | In progress |
| 集成候选已交给 QA Lead | In review |
| Issue 正文写明阻塞，或有 C 类待决卡住主线 | Blocked |
| QA Lead 结论为通过，并且 Issue 里有 Owner 的上线决定和上线记录 | Done |

PR 合并、Crew 完成、Issue 关闭，**都不能单独**把 Status 改成 Done。

## 视图

| 视图 | 内容 |
| --- | --- |
| Portfolio | 按项目分组，看每个功能的 Status 和 Due |
| Needs Owner | Needs Owner 不是 None 的条目，Owner 每天看这一个就够 |
| Pipeline | 按 Stage 分列 |
| Lead workload | 按 Lead 分组 |
| Overdue | Due 早于今天且未 Done |

## 同步规则

- 同步时发现 Project 和 Issue 不一致：按 Issue 改 Project，并在每日汇总的“数据缺口”一栏记一笔。
- Issue 正文缺字段（例如没写阶段）：不猜，在汇总里提醒负责的 Lead 补上。
- GitHub 自带的 Project 工作流只开“自动加入条目”；不要开“关闭即 Done”，那会违反上面的 Done 规则。
- 常用命令：`gh project field-list`、`gh project item-list`、`gh project item-edit`（需要 `project` 权限）。Project 的编号和字段 ID 记在 LOCAL.md，不要按标题去猜。
