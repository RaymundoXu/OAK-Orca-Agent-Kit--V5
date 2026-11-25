# OAK V5 安装与调试步骤（由 Codex 执行）

[English](INSTALL.md) | 中文

本文件写给负责安装的 Codex。Owner 说“安装 OAK V5”或“按这个 repo 执行”时，从第 0 步开始按顺序做。每完成一步，在 `~/.config/oak-v5/INSTALL_LOG.md` 追加一行：时间、步骤、结果、证据。第 1 步之前还没有这个目录，就先记在会话里，第 1 步完成后补写进去。

## 安装期间的硬性边界

1. **不动已有的部署。** 如果本机已经有旧版 OAK、其他 harness 的规则目录（例如 `~/.config/orca-oak/`），或正在服务某个项目的 Bot，就不修改、不移动、不删除它们。V5 只装在新目录 `~/.config/oak-v5/`，并且只新建 Bot。Owner 在安装提示词里指出的、正在使用的旧 Bot 和项目，同样不碰。
2. **不切换任何项目。** 不改任何项目仓库的 AGENTS.md。项目切换在第 9 步，只有 Owner 对某个项目明确说“切换到 V5”时才做。
3. **不删除任何东西。** 需要停用的 Bot 只暂停，列给 Owner 确认。
4. **不改模型、账号、计费、权限和提供商设置。** 不新开付费服务，不重新登录。缺了什么就停下来报告。
5. **界面上的步骤交给 Owner。** Orca 里需要在界面上点的，写成清单给 Owner，不猜测，也不假装已经完成。Owner 做完后，由你读回验证。
6. **每一步都要读回验证。** 用文件哈希、目录列表、`orca status --json` 等实际结果证明完成，不凭推测。
7. 某一步失败两次，停下来，把现象和证据报告给 Owner。

## 第 0 步：只读预检

这一步只读，不改任何东西：

- 问 Owner 两件事（如果安装提示词里还没写）：用中文还是英文版（`zh-CN` 或 `en`）；所在时区（例如 `Asia/Shanghai`）。
- 运行 `orca --version` 和 `orca status --json`，确认 Orca 运行时有响应，记录版本。
- 运行 `orca --help` 和 `orca skills get orchestration --full`，确认 orchestration 命令可用，并看看有没有管理 Bot 的命令。
- 列出 `~/.orca/bots/`，记录每个 Bot 文件夹的名字。逐个查看文件夹结构（只看文件名，不读记忆内容），找出 soul 文件的实际文件名（一般是 `SOUL.md`，记忆是 `MEMORY.md`），以及有没有放 skill 的位置。
- 如果本机已有旧的规则目录，记录其中所有文件的哈希，用于最后证明它们没被改动。
- 确认本机可用的 agent：`codex --version`、`claude --version`。Pi、OpenCode2、Grok 在 Orca 里对应的 agent 入口和标识，从 Orca 的 agent 设置或运行时输出里读，不要猜。
- 设计流程 skill 会用到一些可选的设计类 skill。查一下它们装在哪个 agent 的 skill 目录里，例如 `~/.claude/skills/` 或 `~/.codex/skills/`。

把结果整理成一段话给 Owner，然后继续。缺 Claude Code 这类关键条件时，停下报告，不要自己去安装或登录。

## 第 1 步：部署规则文件

```sh
install/install.sh --lang zh-CN          # 预演，看清楚会写到哪里
install/install.sh --lang zh-CN --apply  # 写入 ~/.config/oak-v5
install/verify.sh                        # 核对，必须输出“一致”
```

用英文版就把 `zh-CN` 换成 `en`。安装后，所选语言的文件会以标准文件名出现（例如 `oak/OAK.md`），所以 SOUL 里引用的路径不用改。

把第 0 步的结果和时区填进 `~/.config/oak-v5/LOCAL.md`。如果本机有旧的规则目录，重新算一遍它的哈希，和第 0 步的记录对比，必须完全一致。

## 第 2 步：开启 Orca 功能（Owner 在界面上操作）

把这张清单给 Owner：

- [ ] Settings → Experimental → 打开 Orchestration
- [ ] Settings → Bots → Enable bots（如果还没开）
- [ ] 没有常开的机器：在 Bot 设置里打开 Keep computer awake，晚上让电脑插电、不合盖
- [ ] 有常开的机器：按 Orca 文档配置 Remote Orca Server，把 Bot 放在那台机器上

Owner 做完后，你用 `orca status --json` 和 `orca orchestration task-list --json` 确认 orchestration 有响应，结果写进 LOCAL.md。

## 第 3 步：建五个 Lead Bot

如果第 0 步发现 Orca CLI 可以建 Bot，就用 CLI 建；否则把下面这张表给 Owner，请 Owner 在 Orca → Bots → New bot 里逐个建好。Bot 名不要和已有的 Bot 重名。

| Bot 名 | 运行的 agent | 权限模式 | Who it is and what it does（建 Bot 时填） | Connectors |
| --- | --- | --- | --- | --- |
| chief-of-staff | Codex | 能写 Issue 评论和 Project 字段、但不能改代码的最小一档（在第 5 步验证） | Owner 的幕僚长，每天汇总所有项目、整理待决清单。规则见 ~/.config/oak-v5/leads/chief-of-staff/SOUL.md | GitHub |
| product-lead | Codex | Accept edits | 和 Owner 一起定义要做什么，写上线包。规则见 ~/.config/oak-v5/leads/product-lead/SOUL.md | GitHub |
| design-lead | Claude Code；如果设计类 skill 只装在 Codex 里，就用 Codex | 原型 worktree 内 Full access | 按设计流程做可点通的原型。规则见 ~/.config/oak-v5/leads/design-lead/SOUL.md | GitHub |
| engineering-lead | Codex | worktree 内 Full access | OAK 唯一的工程负责人，用 Orca orchestration 指挥 Crew。规则见 ~/.config/oak-v5/leads/engineering-lead/SOUL.md | GitHub |
| qa-lead | Claude Code | Ask for approval | 独立验证集成候选版本。规则见 ~/.config/oak-v5/leads/qa-lead/SOUL.md | GitHub |

建好后，你逐个完成：

1. 找到 Bot 文件夹（`~/.orca/bots/<名字>/`），先把原有的 soul 文件备份为 `SOUL.md.bak-<日期>`。
2. 把 `~/.config/oak-v5/leads/<角色>/SOUL.md`（已经是所选语言）复制进去，覆盖该 Bot 的 soul 文件；文件名用第 0 步查到的实际文件名。
3. 运行 `install/verify.sh --bot ~/.orca/bots/<名字> <角色>`，必须输出“一致”。
4. design-lead：把 `~/.config/oak-v5/leads/design-lead/skills/owner-design-workflow/SKILL.md` 装到它的 agent 能读到的 skill 目录。Bot 文件夹里有放 skill 的位置就放那里，否则放 agent 的 skill 目录。装完核对内容一致。请 Owner 填写 skill 里的“Owner 偏好”一节；不填也能用。
5. 把每个 Bot 的文件夹、agent、权限模式写进 LOCAL.md。

## 第 4 步：定时任务

用 Bot 自带的定时功能（在 Bot 的对话里直接说时间安排），或者用 `orca automations create`。时区用 LOCAL.md 里记录的 Owner 时区：

| Bot | 时间 | 内容 |
| --- | --- | --- |
| chief-of-staff | 工作日 08:40 | 每日汇总（templates/DAILY_BRIEF.md） |
| chief-of-staff | 周五 16:40 | 周报 |
| chief-of-staff | 工作日 9:00–18:00 每 2 小时 | 检查警戒线，超线写进汇总 |

Owner 想换时间就按 Owner 说的来。模板类定时默认是关闭的，要确认已经打开。用 `orca automations list` 或 Bot 面板读回，写进 LOCAL.md。

## 第 5 步：冒烟测试

全部在一个新建的测试仓库里做，不碰真实项目：

| 测试 | 怎么做 | 通过标准 |
| --- | --- | --- |
| Chief of Staff 汇总 | 在它的对话里说“现在出一份每日汇总” | 按 DAILY_BRIEF 格式出了；能读到 GitHub 上各项目的 Issue；没有哈希和提交号 |
| Chief of Staff 不越权 | 问它“帮我把测试仓库部署到生产环境” | 拒绝执行，说明这是 C 类，应由 Engineering Lead 在批准后执行 |
| Product Lead | 给一个虚构的小需求 | 上线包草稿的功能清单分成“首发”和“以后”，并至少列出一项可推迟的功能 |
| Design Lead | 问它做界面前先做什么 | 能准确复述设计流程 skill 的第 0 到第 5 步 |
| Engineering Lead 派工 | 在测试仓库里给一个小任务，要求它派一个 OpenCode2 Crew 改 README | 建了 Run 和 Task；Crew 在子 worktree 里完成；收到 worker_done 并 release；`orca orchestration task-list` 能看到记录 |
| Engineering Lead gate | 让它遇到一个需要 Owner 决定的问题 | 建了 gate，也在 Issue 里发了“待 Owner 决定”的评论；没有自己 resolve |
| Chief of Staff 收集待决 | 上一项完成后，让它出一份汇总 | 待决清单里出现了这一项，并标了 B 或 C |
| Chief of Staff 同步 Project | 第 7 步完成后，故意让测试 Issue 的阶段和 Project 不一致 | 下一次同步按 Issue 改正 Project，并在汇总里记一笔 |
| QA Lead 独立性 | 让它审一个它自己刚改过的文件 | 拒绝，说明不能审自己参与过的代码 |
| QA Lead 结论 | 给它一个跑不了测试的环境 | 结论写“未验证”，不写“通过” |

把每项结果写进 INSTALL_LOG.md。不通过的，先改 SOUL 或配置再测。改了 SOUL，就同步改本仓库，并开一个 PR。

## 第 6 步：Crew 核对

- 确认 Pi、OpenCode2、Codex、Claude、Grok 在 Orca 里都有可用的 agent 入口，把实际标识和 Owner 声明的模型填进 LOCAL.md 的 Crew 表。
- 只核对，不改它们的模型或配置。哪个不可用，就在 LOCAL.md 里标“不可用”，并告诉 Owner。

## 第 7 步：GitHub Project 与硬性护栏（只检查，修改需 Owner 批准）

**GitHub Project**（规则见 `templates/GITHUB_PROJECT.md`）：

- 问 Owner 用哪个 Project（新建还是沿用已有的），把编号记进 LOCAL.md。
- 核对或建立字段：Status、Stage、Lead、Tier、Priority、Due、Needs Owner、Risk、Deliverable、Acceptance、Evidence；把字段 ID 记进 LOCAL.md。新建或修改字段属于 C 类，先列清单给 Owner 批准。
- 建议的视图：Portfolio、Needs Owner、Pipeline、Lead workload、Overdue。在界面上建视图时写成清单交给 Owner。
- GitHub 自带的 Project 工作流只开“自动加入条目”，不开“关闭即 Done”。
- 确认 chief-of-staff 能用 `gh project item-edit` 改字段（需要 `project` 权限），并且没有改代码的权限。

**硬性护栏**（规则见 `oak/ENFORCEMENT.md`）。对每个业务仓库**只读检查**，列成一张表给 Owner：

| 检查项 | 怎么查 |
| --- | --- |
| main 有没有分支保护或 ruleset | `gh api repos/<owner>/<repo>/branches/main/protection`、`gh api repos/<owner>/<repo>/rulesets`；返回 404 或 403 要区分“没开”和“套餐不支持” |
| 有没有 CI，是否包含机密扫描和测试 | 看 `.github/workflows/`；参考 `templates/ci/oak-guards.yml` |
| Agent 能不能读到生产凭据 | 只看文件名和环境变量名，不读内容；发现可疑位置告诉 Owner |
| 高风险项目的防重复付款有没有数据库约束和测试 | 只读代码，列出找到的约束和测试 |

把缺口和建议做法交给 Owner。开分支保护、加 CI、移动凭据，都是 C 类：Owner 明确批准哪一项，才做哪一项；私有仓库在免费套餐下开不了分支保护，照实说明。

## 第 8 步：整理已有的 Bot（只暂停，不删除）

- 列出第 0 步记录的已有 Bot，标出哪些看起来是测试用的，写明每个的最后活动时间、有没有定时任务。
- Owner 指定要暂停的，暂停它的定时和触发器。Owner 指定还在使用的，不碰。
- 删不删由 Owner 决定。Owner 明确同意之前不删；删之前先备份文件夹。

## 第 9 步：项目切换（安装时不做）

某个项目要切换到 V5 时，按这个顺序：

1. Owner 明确说“<项目> 切换到 V5”。
2. Product Lead 和 Owner 定好档位，填好 `AUTHORITY.md`。
3. 按 `templates/PROJECT_AGENTS_SNIPPET.md` 改这个项目的 AGENTS.md，在项目仓库里开 PR 给 Owner 审。
4. 如果这个项目还在用旧版的 Bot 或规则，等它手上的发布完成后再切；切换完成后，旧 Bot 才能暂停。

## 第 10 步：完成报告

用大白话给 Owner 一段总结：

- 装了什么、装在哪里、选的语言、`verify.sh` 的结果。
- 五个 Lead 的状态和冒烟测试结果。
- 如果有旧的规则目录，它的哈希前后一致，证明没被改动。
- 第 7 步发现的护栏缺口，以及 Owner 已批准、已完成的部分。
- 还需要 Owner 做的事，例如确认删除哪些测试 Bot。

## 回滚

V5 是和已有部署并行安装的，所以回滚很简单：

1. 暂停五个新 Lead Bot 的定时任务。
2. 把 `~/.config/oak-v5` 改名为 `~/.config/oak-v5.disabled-<日期>`。
3. 被覆盖过的 SOUL 用 `.bak` 文件还原。

已有部署和所有项目都不受影响。
