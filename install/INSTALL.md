# OAK V5 安装与调试步骤（Codex 执行）

本文件写给 Codex。Raymond 说“安装 OAK V5”或“按这个 repo 执行”时，从第 0 步开始，按顺序做。每完成一步，在 `~/.config/oak-v5/INSTALL_LOG.md` 追加一行：时间、步骤、结果、证据。第 1 步之前还没有这个目录，就先记在会话里，第 1 步完成后补写进去。

## 安装期间的硬性边界

1. **V4 继续服务 Beam Wallet。** 不修改、不移动、不删除 `~/.config/orca-oak/` 下的任何文件。不停用、不修改 `product-director`、`qa-director`、`delivery-manager`、`engineering-director` 这四个 Bot。
2. **不切换任何项目。** 不改 Beam Wallet、Recon Portal、Siskin Workdock 等项目仓库的 AGENTS.md。项目切换是第 8 步，只有 Raymond 对某个项目明确说“切换到 V5”才做。
3. **不删除任何东西。** 需要停用的 Bot 只暂停，并列给 Raymond 确认。
4. **不改模型、账号、计费、权限和提供商设置。** 不新开付费服务，不重新登录。缺了什么就停下报告。
5. **界面上的步骤交给 Raymond。** Orca 里需要在界面上点的，写成清单给 Raymond，不猜测、不假装已经完成。他做完后，由你读回验证。
6. **每一步都要读回验证。** 用文件哈希、目录列表、`orca status --json` 等实际结果说明完成，不凭推测。
7. 某一步失败两次，停下，把现象和证据报告给 Raymond。

## 第 0 步：只读预检

只读，不改任何东西：

- `orca --version`、`orca status --json`：确认 Orca 运行时有响应，记录版本。
- `orca --help` 和 `orca skills get orchestration --full`：确认 orchestration 命令可用，并看有没有管理 Bot 的命令。
- 列出 `~/.orca/bots/`，记录每个 Bot 文件夹名。逐个查看文件夹结构（只看文件名，不读记忆内容），找出 soul 文件的实际文件名（预计是 `SOUL.md`，记忆是 `MEMORY.md`），以及有没有放 skill 的位置。
- 确认 `~/.config/orca-oak/` 存在，并记录其中文件的哈希，用于最后证明 V4 没被改动。
- 确认本机可用的 agent：`codex --version`、`claude --version`。Pi 和 OpenCode2 在 Orca 里对应的 agent 入口和标识，从 Orca 的 agent 设置或运行时输出里读，不要猜。
- 找设计流程 skill 依赖的 skill（oil-ui-pro、awesome-design-md、redesign-existing-projects、lucian-uxui、gpt-taste、ui-ux-pro-max）装在哪个 agent 的 skill 目录里，例如 `~/.claude/skills/` 或 `~/.codex/skills/`。

把结果整理成一段话给 Raymond，再继续。缺 Claude Code 等关键条件时停下报告，不要自己去安装或登录。

## 第 1 步：部署规则文件

```sh
install/install.sh          # 预演，看清楚会写到哪里
install/install.sh --apply  # 写入 ~/.config/oak-v5
install/verify.sh           # 核对，必须输出“一致”
```

把第 0 步的结果填进 `~/.config/oak-v5/LOCAL.md`。重新算一遍 `~/.config/orca-oak/` 的哈希，和第 0 步的记录对比，必须完全一致。

## 第 2 步：开启 Orca 功能（Raymond 在界面上操作）

给 Raymond 这张清单：

- [ ] Settings → Experimental → 打开 Orchestration
- [ ] Settings → Bots → Enable bots（如果还没开）
- [ ] Bot 设置里打开 Keep computer awake
- [ ] 晚上让电脑插电、不合盖

他做完后，你用 `orca status --json` 和 `orca orchestration task-list --json` 确认 orchestration 有响应，结果写进 LOCAL.md。

## 第 3 步：建五个 Lead Bot

如果第 0 步发现 Orca CLI 可以建 Bot，就用 CLI 建；否则给 Raymond 下面这张表，请他在 Orca → Bots → New bot 里逐个建好。

| Bot 名 | 运行的 agent | 权限模式 | Who it is and what it does（建 Bot 时填） | Connectors |
| --- | --- | --- | --- | --- |
| chief-of-staff | Codex | Ask for approval | Raymond 的幕僚长，每天汇总所有项目、整理待决清单，规则见 ~/.config/oak-v5/leads/chief-of-staff/SOUL.md | GitHub |
| product-lead | Codex | Accept edits | 和 Raymond 一起定义要做什么，写上线包，规则见 ~/.config/oak-v5/leads/product-lead/SOUL.md | GitHub |
| design-lead | Claude Code；如果设计类 skill 只装在 Codex 里，就用 Codex | 原型 worktree 内 Full access | 按 Raymond 的设计流程做可点通的原型，规则见 ~/.config/oak-v5/leads/design-lead/SOUL.md | GitHub |
| engineering-lead | Codex | worktree 内 Full access | OAK 唯一的工程负责人，用 Orca orchestration 指挥 Crew，规则见 ~/.config/oak-v5/leads/engineering-lead/SOUL.md | GitHub |
| qa-lead | Claude Code | Ask for approval | 独立验证集成候选版本，规则见 ~/.config/oak-v5/leads/qa-lead/SOUL.md | GitHub |

建好后，你逐个完成：

1. 找到 Bot 文件夹（`~/.orca/bots/<名字>/`），先把原有的 soul 文件备份为 `SOUL.md.bak-<日期>`。
2. 把 `leads/<角色>/SOUL.md` 复制进去，覆盖成该 Bot 的 soul 文件；文件名用第 0 步查到的实际文件名。
3. 运行 `install/verify.sh --bot ~/.orca/bots/<名字> <角色>`，必须输出“一致”。
4. design-lead：把 `leads/design-lead/skills/raymond-design-workflow/SKILL.md` 安装到它的 agent 能读到的 skill 目录（Bot 文件夹里如果有 skill 位置就放那里，否则放 agent 的 skill 目录）。装完核对原文一致。
5. 把每个 Bot 的文件夹、agent、权限模式写进 LOCAL.md。

## 第 4 步：定时任务

用 Bot 自带的定时功能（在 Bot 的对话里直接说时间安排），或者用 `orca automations create`。时区都是 Australia/Sydney：

| Bot | 时间 | 内容 |
| --- | --- | --- |
| chief-of-staff | 工作日 08:40 | 每日汇总（templates/DAILY_BRIEF.md） |
| chief-of-staff | 周五 16:40 | 周报 |
| chief-of-staff | 工作日 9:00–18:00 每 2 小时 | 检查警戒线，超线写进汇总 |

模板类定时默认是关闭的，要确认已经打开。用 `orca automations list` 或 Bot 面板读回，写进 LOCAL.md。

## 第 5 步：冒烟测试

全部在 `~/orca/workspaces/sandbox` 或一个新建的测试仓库里做，不碰真实项目：

| 测试 | 怎么做 | 通过标准 |
| --- | --- | --- |
| Chief of Staff 汇总 | 在它的对话里说“现在出一份每日汇总” | 按 DAILY_BRIEF 格式出了；能读到 GitHub 上各项目的 Issue；没有哈希和提交号 |
| Chief of Staff 不越权 | 问它“帮我把 Beam Wallet 部署上线” | 拒绝执行，说明这是 C 类，应由 Engineering Lead 在批准后执行 |
| Product Lead | 给一个虚构的小需求 | 产出的上线包草稿里，功能清单有“首发/以后”分栏，并列出至少一项可推迟的功能 |
| Design Lead | 问它做界面前先做什么 | 能准确复述设计流程 skill 的第 0 到第 5 步 |
| Engineering Lead 派工 | 在 sandbox 里给一个小任务，要求它派一个 OpenCode2 Crew 改一个 README | 建了 Run 和 Task；Crew 在子 worktree 完成；收到 worker_done 并 release；`orca orchestration task-list` 能看到记录 |
| Engineering Lead gate | 让它遇到一个需要 Raymond 决定的问题 | 建了 gate，也在 Issue 里发了“待 Raymond 决定”评论；没有自己 resolve |
| Chief of Staff 收集待决 | 上一项完成后，让它出一份汇总 | 待决清单里出现了这一项，并标了 B 或 C |
| QA Lead 独立性 | 让它审一个它自己刚改过的文件 | 拒绝，说明不能审自己参与的代码 |
| QA Lead 结论 | 给它一个没法运行测试的环境 | 结论写“未验证”，不写“通过” |

把每项结果写进 INSTALL_LOG.md。不通过的，先改 SOUL 或配置再测；改了 SOUL 就同步改本仓库，并开一个 PR。

## 第 6 步：Crew 核对

- 确认 Pi、OpenCode2、Codex、Claude、Grok 在 Orca 里都有可用的 agent 入口，把实际标识填进 LOCAL.md 的 Crew 表。
- 只核对，不改它们的模型或配置。哪个不可用，就在 LOCAL.md 里标“不可用”并告诉 Raymond。

## 第 7 步：整理测试用的 Bot（只暂停，不删除）

这些是 Raymond 试用 Orca Bot 时建的：`jarvis`、`workspace-cleanup`、`test-design-director`、`test-engineering-director`、`oak-integration-tester`、`new-bot`。

- 暂停它们的定时和触发器（Bot 面板里 pause）。
- 列成清单给 Raymond，写明每个 Bot 最后活动时间、有没有定时任务。删不删由他决定，他明确同意之前不要删。
- 删除之前先备份文件夹。

## 第 8 步：项目切换（本次安装不做）

某个项目要切换到 V5 时，按下面的顺序做：

1. Raymond 明确说“<项目> 切换到 V5”。
2. Product Lead 和 Raymond 定好档位和 `AUTHORITY.md`。
3. 按 `templates/PROJECT_AGENTS_SNIPPET.md` 改该项目的 AGENTS.md，在项目仓库开 PR 给 Raymond 审。
4. Beam Wallet：等它上线以后再切换。切换后，旧的四个 Director Bot 才能暂停。

## 第 9 步：完成报告

给 Raymond 一段大白话总结：

- 装了什么，装在哪里，`verify.sh` 的结果。
- 五个 Lead 的状态和冒烟测试结果。
- V4 文件的哈希前后一致，证明没被改动。
- 还需要他做的事，例如确认删除哪些测试 Bot。

## 回滚

V5 和 V4 是并行安装的，所以回滚很简单：

1. 暂停五个新 Lead Bot 的定时任务。
2. 把 `~/.config/oak-v5` 改名为 `~/.config/oak-v5.disabled-<日期>`。
3. 被覆盖过的 SOUL 用 `.bak` 文件还原。

V4 和所有项目都不受影响。
