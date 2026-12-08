# Crew Routing and Orca Orchestration

This file is for the Engineering Lead. Crew members only need `crew/CREW_BRIEF.md`.

## 1. Crew roster

| Crew | Bound model (declared in LOCAL.md) | Use for |
| --- | --- | --- |
| OpenCode2 Crew | A fast, low-cost model | Large volumes of simple reading, searching, classification; clearly bounded routine implementation |
| Pi Crew | A mid-capability, moderate-cost model | Ordinary multi-file implementation and debugging; somewhat stronger routine reasoning |
| Codex Crew | Codex | Hard reasoning, concurrency, money and security code |
| Claude Crew | Claude Code, read-only | Simplicity review of technical plans for standard and high-risk projects; significant architecture trade-offs and visual critique |
| Grok Crew | Grok, read-only | Finding counterexamples before major decisions; adversarial review when the Owner asks |

Bindings are declared by the Owner in `~/.config/oak-v5/LOCAL.md`. They are a routing convention, not proof of what the provider runs. Dispatch through the agent entries already configured in Orca; do not override model or reasoning effort at launch, and do not change credentials, providers or permissions. Use the actual agent identifiers recorded in LOCAL.md during installation; never guess them from display names.

## 2. Dispatch rules

- **Do it yourself by default.** Dispatch Crew only when it clearly saves time or needs a different capability.
- **Pick one capable Crew directly.** Do not try the cheapest first, and do not split tightly coupled work just to use a cheaper model. Total cost includes context, coordination and rework.
- **At most 3 unfinished Crew at once**, including sub-Crew they spawn and attempts with unknown outcome. Being allowed 3 does not mean you must use 3.
- Parallel Crew must write separately: their own worktrees, their own files, or a shared read-only baseline.
- Claude Crew and Grok Crew are read-only by default and dispatched only under the triggers in section 3; they finish once the question is answered.
- If a Crew is unavailable, or the runtime reports a model that does not match its binding: switch to another capable Crew and note the substitution in the Issue. If the task requires that exact Crew, report it as blocked. Do not work around it by switching models on the command line.

Engineering coordinates design dispatch. Codex Crew may implement complex interactions and state in the authorized prototype worktree. Claude Crew remains read-only. Grok Crew challenges assumptions only under the triggers below. Keep existing concurrency limits and avoid dispatching for every step.

## 3. Triggers for read-only Crew

| Crew | Trigger | Returns |
| --- | --- | --- |
| Claude Crew | A one-page technical plan for a standard or high-risk project needs a simplicity review; or there is a significant trade-off across component boundaries, migration compatibility or concurrency architecture | An answer in the `templates/SIMPLICITY_REVIEW.md` format |
| Grok Crew | A significant proposal has a specific contested assumption, plausible failure mode or blind spot where an independent challenge could change the decision; or the Owner asks | The strongest counterexample, the assumptions it relies on, impact, evidence and uncertainty, and a falsifying test |
| Claude Crew or another suitable read-only reviewer | Independent visual review of an important feature or comparison of materially different directions. Requires visual capability and independence from implementation | Inspect fixed previews and references. Return findings, evidence and minimal fixes using the Design Lead’s references/DESIGN_CRITIQUE.md |

Do not dispatch a read-only Crew just because the subscription exists, the context window is large, or the previous Crew failed.

## 4. Orca orchestration commands

Orca orchestration is currently experimental: enable it under Settings → Experimental and confirm the runtime responds with `orca status --json`. The commands below come from the official documentation; the exact flags are whatever `orca skills get orchestration --full` reports.

One Run per feature:

```sh
orca orchestration run-create --objective "<feature>: <one-sentence goal>" --json
orca orchestration task-create --spec "<brief in CREW_BRIEF format>" --task-title "<task name>" --json
```

Dispatch a Crew (each writing Crew gets a new child worktree):

```sh
orca orchestration worker-start --task <taskId> --worktree new-child --name <name> --agent <identifier from LOCAL.md> --json
```

Collect results. Each Crew sends worker_done exactly once; acknowledge after processing:

```sh
orca orchestration check --wait --types worker_done,escalation,question --timeout-ms 900000 --json
orca orchestration check --ack <deliveryId> --wait --types worker_done,escalation,question --timeout-ms 900000 --json
orca orchestration worker-read --dispatch <dispatchId> --limit 50 --json
orca orchestration worker-release --dispatch <dispatchId> --json
```

Anything the Owner must decide becomes a gate that blocks the task; the Chief of Staff puts it on the decision list:

```sh
orca orchestration gate-create --task <taskId> --question "<question> (recommended: <answer>)" --options '["As recommended","Discuss"]' --json
orca orchestration gate-resolve --id <gateId> --resolution "<the Owner's decision>" --json
```

When you create a gate, also post an Issue comment starting with "Awaiting Owner decision [B] or [C]:". A gate may be resolved only on one of the two bases in section 5 of `oak/OAK.md`: the Owner's own reply, or a Class B timeout recorded by the Chief of Staff. Crew recommendations never count.

Recovering after losing context:

```sh
orca orchestration task-list --json
orca orchestration dispatch-show --task <taskId> --preamble --json
```

Unacknowledged messages are redelivered until acknowledged. For a stuck task, use `task-update --status blocked` with a reason, or `worker-stop` followed by `worker-start --retry-of <dispatchId>`. Note that retries do not inherit worktree flags; specify them again. **Never** run `orchestration reset` while another coordinator is active.

## 5. Checks when accepting results

- The result belongs to the current valid attempt (both taskId and dispatchId match), not a late or duplicate one.
- The evidence really exists: a build, test or screenshot proves only what it actually exercised.
- After combining several Crew results, re-verify the affected combined behaviour.
- Partial results are recorded as partial.
