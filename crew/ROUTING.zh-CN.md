# Crew 派工与 Orca orchestration 用法

本文件给 Engineering Lead 用。Crew 自己只需要读 `crew/CREW_BRIEF.md`。

## 1. Crew 名单

| Crew | 绑定的模型（在 LOCAL.md 里声明） | 什么时候用 |
| --- | --- | --- |
| OpenCode2 Crew | 速度快、成本低的模型 | 大量简单的读取、搜索、分类；范围明确的常规实现 |
| Pi Crew | 能力中等、成本适中的模型 | 普通的多文件实现和调试；需要更强一点的常规推理 |
| Codex Crew | Codex | 难度高的推理、并发、资金和安全相关代码 |
| Claude Crew | Claude Code，只读 | 高风险档和标准档的技术方案简化审查；复杂架构取舍、视觉审查 |
| Grok Crew | Grok，只读 | 重大决定前找反例；Owner 明确要求对抗性审查时 |

绑定由 Owner 在 `~/.config/oak-v5/LOCAL.md` 里声明，是路由约定，不是对提供商后台的证明。派工时用 Orca 里已经配置好的 agent 入口，不在启动时覆盖模型或推理强度，不改凭据、提供商或权限设置。实际可用的 agent 标识，以安装时记录在 `~/.config/oak-v5/LOCAL.md` 里的为准，不要根据显示名称去猜。

## 2. 派工规则

- **默认自己做。** 只有能明显省时间，或需要另一种能力时才派 Crew。
- **直接选一个能胜任的 Crew。** 不要先让便宜的试一遍，也不要为了用便宜模型硬拆紧密耦合的工作。总成本包括上下文、协调和返工。
- **同时最多 3 个未结束的 Crew**，包括 Crew 自己派出的子 Crew 和结果未知的尝试。允许 3 个不代表必须派 3 个。
- 并行的 Crew 必须分开写入：各自的 worktree、各自负责的文件，或者共享一个只读基线。
- Claude Crew 和 Grok Crew 默认只读，并且只在第 3 节的触发条件下派出；问题回答完就结束。
- 某个 Crew 不可用，或运行时报告的模型和绑定不一致：换一个能胜任的 Crew，并在 Issue 里写明替换。如果任务必须用那个 Crew，就报告阻塞。不要用命令行绕过去切换模型。

设计派工由 Engineering Lead 协调。复杂交互与状态实现可用 Codex Crew，限制在获准的原型工作树。Claude Crew 只读，Grok Crew 仅按下列触发条件质疑假设。复用现有并发上限，避免为每个步骤派人。

## 3. 只读 Crew 的触发条件

| Crew | 触发条件 | 交回什么 |
| --- | --- | --- |
| Claude Crew | 标准档以上的一页技术方案需要简化审查；或者有跨组件边界、迁移兼容、并发架构这类有分量的取舍 | 按 `templates/SIMPLICITY_REVIEW.md` 的格式回答 |
| Grok Crew | 一个有分量的方案存在具体的争议假设、可能的失败方式或盲点，独立挑战可能改变决定；或 Owner 要求 | 最强的反例、依赖的假设、影响、证据与不确定性，以及一个能证伪的测试 |
| Claude Crew 或其他合适的只读审查者 | 重要功能的独立视觉审查，或需要比较实质不同的设计方向。须具备视觉能力且未实现该版本 | 查阅固定预览及参考，按 Design Lead 的 references/DESIGN_CRITIQUE.md 交回问题、证据和最小修改建议 |

不要只因为订阅存在、上下文窗口大或上一个 Crew 失败了，就派只读 Crew。

## 4. Orca orchestration 常用命令

Orca orchestration 目前是实验功能，需要在 Settings → Experimental 里打开，用 `orca status --json` 确认运行时有响应。下面是官方文档里的命令，具体参数以 `orca skills get orchestration --full` 的输出为准。

一个功能对应一个 Run：

```sh
orca orchestration run-create --objective "<功能名>：<一句话目标>" --json
orca orchestration task-create --spec "<给 Crew 的简报，按 CREW_BRIEF 格式>" --task-title "<任务名>" --json
```

派出 Crew（每个写入型 Crew 用新的子 worktree）：

```sh
orca orchestration worker-start --task <taskId> --worktree new-child --name <名字> --agent <LOCAL.md 里记录的标识> --json
```

收结果。worker_done 每个 Crew 只发一次，处理完要确认：

```sh
orca orchestration check --wait --types worker_done,escalation,question --timeout-ms 900000 --json
orca orchestration check --ack <deliveryId> --wait --types worker_done,escalation,question --timeout-ms 900000 --json
orca orchestration worker-read --dispatch <dispatchId> --limit 50 --json
orca orchestration worker-release --dispatch <dispatchId> --json
```

需要 Owner 决定的事，建成 gate 卡住对应任务，再由 Chief of Staff 放进待决清单：

```sh
orca orchestration gate-create --task <taskId> --question "<问题>（建议：<答案>）" --options '["按建议","另议"]' --json
orca orchestration gate-resolve --id <gateId> --resolution "<Owner 的决定>" --json
```

建 gate 的同时，在 Issue 里发一条以“待 Owner 决定 [B] 或 [C]：”开头的评论。resolve gate 的依据只有 `oak/OAK.md` 第 5 节规定的两种：Owner 本人的回复，或 Chief of Staff 记录的 B 类超时。Crew 的建议不算。

上下文丢失后恢复：

```sh
orca orchestration task-list --json
orca orchestration dispatch-show --task <taskId> --preamble --json
```

未确认的消息会一直重发，直到被确认。卡住的任务用 `task-update --status blocked` 写明原因，或者先 `worker-stop`，再用 `worker-start --retry-of <dispatchId>` 重试。注意：重试不会继承 worktree 参数，要重新指定。有其他协调者在运行时，**不要**执行 `orchestration reset`。

## 5. 收结果时检查什么

- 结果对应的是当前有效的那次尝试（taskId 和 dispatchId 都对得上），不是迟到或重复的旧结果。
- 证据真实存在：构建、测试、截图各自只证明它实际跑过的那部分。
- 多个 Crew 的结果合起来以后，受影响的组合行为要重新验证。
- 部分完成就记成部分完成。
