# 变更记录

## 5.0.0 — 2026-11-25

把 OAK V4 和 Bot Team Harness 1.0 合并为 OAK V5。V4 原文保留在 RaymundoXu/orca-oak。

**结构**
- 分为两层：Leads（管理层，常驻 Orca Bot）和 Crew（执行层，原来的 Worker）。
- Engineering Director 和 OAK Director 合并为 Engineering Lead，工程路径上只剩一层管理。
- Delivery Manager 改为 Chief of Staff：作为 Raymond 唯一的日常对接人，不再传话，也不再独家写状态。
- QA Director 改为 QA Lead，并规定使用和 Engineering Lead 不同公司的模型（Claude Code 对 Codex）。
- 原来的 Pi、OpenCode2 Worker 改称 Pi Crew、OpenCode2 Crew；新增 Codex Crew；Claude Architect 和 Grok Challenger 改称 Claude Crew、Grok Crew，仍然只读。

**流程**
- 交接从“每次跨部门都写回执”改为三个固定节点：上线包、集成候选、上线决定。
- 新增项目档位（轻量、标准、高风险）和单次改动档位，取代 DIRECT/STANDARD/FULL 和 B/F/W/I/R 门禁矩阵。
- 新增授权表（A/B/C/D 四类）；B 类 24 小时不回复就按建议执行，C 类永不超时执行。
- 新增一页技术方案、Claude Crew 简化审查和五项警戒线，用来防止过度设计。
- 汇报分成老板层（每日一页，发在 Chief of Staff 对话里）和证据层；Issue 正文限一屏。
- 新增度量与每月复盘，没起作用的规则交 Raymond 决定是否删除。
- 纯文档修改不再需要先跑试点；版本改用 git 标签和本文件记录。

**交给 Orca 原生功能**
- 任务状态、交接、重试编号、上下文恢复、worktree 隔离，改用 Orca orchestration 的 Run、Task、Dispatch、gate 和 worker_done。
- 定时汇报改用 Bot 定时或 Orca automations。

**保留**
- 全部资金、权限、迁移底线（整理进 `oak/MONEY_SAFETY.md`），并新增儿童与患者资料、临床边界的条款。
- Crew 模型绑定、最多 3 个未结束的 Crew、只读 Crew 的触发条件、两次失败换方法、结果不明不重发。
- Raymond 的设计流程 skill 原文。

**运行环境**
- 暂不添置常开机器：在 MacBook 上开启 Keep computer awake，需要 Raymond 在场的事排在白天。

## 更早的版本（摘自 V4 仓库）
- 2026-11-21：Bot Team Harness 1.0（五个 Director Bot）。
- 2026-11-02：V4 候选（4.0.0-rc.1），始终未正式发布。
- 2026-10-25：Pi/OpenCode2 固定绑定；Codex 唯一 Director；默认 Solo。
- 2026-10-16：V3，按需加载、按比例验证。
- 2026-10-07：V2.1，上下文连续性修订。
- 2026-10-03：V2.0，基于 Orca 原生编排。
