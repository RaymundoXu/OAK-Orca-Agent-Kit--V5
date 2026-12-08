# Changelog / 变更记录

## 5.2.1 — 2026-12-09

Design Workflow 2.0 · Owner-approved version exception for this update.
设计流程专项更新，本次版本号经 Owner 指定。

- Research each module, refine a Golden Screen and verify complete tasks with realistic synthetic data.
  按模块研究参考，精修标杆页面，用虚构数据验证完整任务。
- Add on-demand design system, motion and critique guides. Preserve approved directions, independent review and existing authority.
  新增设计系统、交互动效及审查指南。沿用已确认方向、独立审查与现有权限。
- Align five Leads, Crew briefs, routing, launch pack and manuals with evidence and frontend reuse.
  统一五个角色、派工、上线包及手册中的验证证据和前端复用要求。

## 5.2.0 — 2026-12-09

- Carry the user goal and remaining gap through existing handoffs, verification and daily reporting.
  从派工到验收、日报，沿用现有记录追踪用户目标和剩余差距。
- Assess safe recovery separately from redesign. Investigate constraints and alternatives before asking for an Owner decision.
  分开评估安全恢复与长期改造。先查约束和替代路径，再提出必要决策。
- Preserve existing gates, timeouts, mandatory safeguards and release criteria.
  保留既有审批、时限、强制保护和上线条件。

## 5.1.0 — 2026-12-03

Closes the gap where a verified feature was reported done but never shipped.
补上“验收通过却没上线，还被记成完成”的漏洞。

- Chief of Staff: new delivery blockage check — a candidate with no PR to main 24 hours after QA passes, or a merged PR with no release record after 24 hours, goes under "Finished but not released" in the daily brief. Configuration the Owner must do after release goes under "Needs you".
  Chief of Staff：新增交付卡点检查——QA 通过后 24 小时没开 PR 到 main，或合并后 24 小时没有上线记录，写进每日汇总的“做完未上线”；上线后要 Owner 做的配置写进“需要你”。
- Chief of Staff: "done" now requires all three of QA pass, merged into main, and released and usable by the Owner. Local branches, preparation branches and update packages are not delivery.
  Chief of Staff：“完成”必须同时满足 QA 通过、已合并进 main、已上线且 Owner 能用到；本地分支、准备分支、更新包不算交付。
- Engineering Lead: open the PR to main within 24 hours of QA passing; the launch pack lists every migration and configuration step needed for the feature to be usable; confirm the feature is visible and usable in production before marking it released.
  Engineering Lead：QA 通过后 24 小时内开 PR 到 main；上线包列全让功能可用的迁移和配置；上线后确认生产界面可见、可用，才标“已上线”。
- Daily brief template gains a "Finished but not released" section; user manuals gain a matching FAQ entry.
  每日汇总模板新增“做完未上线”一栏；用户手册增加对应的常见情况。

## 5.0.0 — 2026-11-25

First open-source release. Merges OAK V4 and the Bot Team harness into one system.
首个开源版本。把 OAK V4 和 Bot Team 合并为一套制度。

**Structure / 结构**
- Two layers: Leads (management, resident Orca Bots) and Crew (execution, formerly "Workers").
  分为两层：Leads（管理层，常驻 Orca Bot）和 Crew（执行层，原来的 Worker）。
- Engineering Director and OAK Director merged into a single Engineering Lead.
  Engineering Director 和 OAK Director 合并为 Engineering Lead。
- Delivery Manager becomes Chief of Staff: the Owner's single daily contact, no longer a message relay or sole status writer.
  Delivery Manager 改为 Chief of Staff：Owner 唯一的日常对接人，不再传话，也不再独家写状态。
- QA Director becomes QA Lead, using a different company's model from the Engineering Lead (Claude Code vs Codex).
  QA Director 改为 QA Lead，使用和 Engineering Lead 不同公司的模型（Claude Code 对 Codex）。
- Crew: Pi, OpenCode2, Codex, Claude (read-only), Grok (read-only). Model bindings are declared locally in LOCAL.md.
  Crew：Pi、OpenCode2、Codex、Claude（只读）、Grok（只读）。模型绑定在本机的 LOCAL.md 里声明。

**Process / 流程**
- Handoffs reduced to three fixed points: launch pack, integration candidate, release decision.
  交接减为三个固定节点：上线包、集成候选、上线决定。
- Project and change tiers (light, standard, high-risk) replace the earlier gate matrix.
  项目档位和单次改动档位（轻量、标准、高风险）取代原来的门禁矩阵。
- Per-project authority table (Classes A–D); Class B proceeds after 24 hours, Class C never proceeds on timeout.
  每个项目一张授权表（A 到 D 类）；B 类 24 小时后按建议执行，C 类永不超时执行。
- One-page technical plan, Claude Crew simplicity review, and five tripwires against over-engineering.
  一页技术方案、Claude Crew 简化审查和五项警戒线，用来防止过度设计。
- Owner-facing daily brief separated from evidence; Issue bodies limited to one screen.
  给 Owner 的每日汇总和证据分开存放；Issue 正文限一屏。
- Metrics and monthly retros; documentation-only changes need no pilot.
  加入度量和每月复盘；纯文档修改不再需要先跑试点。

**Enforcement and oversight / 执行与监督**
- Three enforcement layers (judgement, workflow, hard guards) with a rule-by-rule table and residual risks; CI guard workflow template; install step 7 audits guards per repository, changes only with Owner approval.
  三个执行层（判断、流程、硬性护栏），逐条列出关键规则的执行机制和剩余风险；附 CI 护栏模板；安装第 7 步逐个仓库检查护栏，修改需 Owner 批准。
- GitHub Project restored as the management view: Chief of Staff is the single writer of Project fields, synced from Issues; Done requires QA pass plus the Owner's release decision.
  恢复 GitHub Project 作为管理视图：Chief of Staff 是 Project 字段唯一的写入者，按 Issue 同步；Done 需要 QA 通过加 Owner 的上线决定。
- Class B timeout defined once (OAK section 5): weekends and away days excluded, objections, changed recommendations, "hold", and the gate-resolution basis.
  B 类超时规则只在总则第 5 节定义一次：不计周末和休假日，并写清反对、建议变化、“hold”以及 resolve gate 的依据。
- Early validation (stage 2a): a thin end-to-end slice tests the riskiest assumptions before building out; advisory only, separate from formal acceptance.
  早期验证（阶段 2a）：铺开前用一条端到端的薄切片验证高风险假设；只给建议，和正式验收分开。

**Delegated to Orca / 交给 Orca 原生功能**
- Task state, handoffs, retry identity, context recovery and worktree isolation now use Orca orchestration (Runs, Tasks, Dispatches, gates, worker_done).
  任务状态、交接、重试编号、上下文恢复和 worktree 隔离，改用 Orca orchestration（Run、Task、Dispatch、gate、worker_done）。

**Kept / 保留**
- All money, permission and migration invariants (now in `oak/MONEY_SAFETY.md`), with new sections on children's and patient data and clinical boundaries.
  全部资金、权限和迁移底线（整理进 `oak/MONEY_SAFETY.md`），并新增儿童与患者资料、临床边界的条款。
- At most 3 unfinished Crew, read-only Crew triggers, change approach after two failures, never resend on unknown outcome.
  最多 3 个未结束的 Crew、只读 Crew 的触发条件、失败两次就换方法、结果不明不重发。

**Bilingual / 双语**
- Every content file in English (`X.md`) and Chinese (`X.zh-CN.md`); the installer deploys the chosen language under canonical names.
  每个文件都有英文版（`X.md`）和中文版（`X.zh-CN.md`），安装脚本按所选语言部署到标准文件名。

## Earlier versions / 更早的版本
- Bot Team harness 1.0 (five Director bots). / Bot Team 1.0（五个 Director Bot）。
- 4.0.0-rc.1, never formally released. / 4.0.0-rc.1，未正式发布。
- V3: on-demand loading, proportional verification. / V3：按需加载、按比例验证。
- V2: built on Orca native orchestration. / V2：基于 Orca 原生编排。
