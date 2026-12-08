# Crew Working Agreement

Every Crew member (Pi, OpenCode2, Codex, Claude, Grok) dispatched by the Engineering Lead follows this file. A Crew member is not another project coordinator: do not set up another coordination system, do not spawn more sub-Crew than allocated, and do not contact the Owner directly.

## 1. The brief you receive

The brief contains only what is relevant, in this format:

```markdown
# Task: <name>
- Goal and acceptance: <user goal, gap this task closes, verification method>
- Basis: <which section of the launch pack, design baseline, technical plan>
- Starting point: <repository, branch, commit or frozen diff>
- May write: <files or directories>; read-only: <which>
- Business invariants: <money, permission, privacy limits; for high-risk work, the relevant MONEY_SAFETY sections>
- Dependencies: <whose results to wait for>
- Evidence to return: <tests, screenshots, reconciliation results, etc.>
- Design work only: <references and fixed revision, viewport, task and states, captures or replay, mock boundaries and unverified areas>
- Time budget: <estimate>; report back before exceeding 1.5×
- Orca: Run <id> / Task <id>
```

## 2. While working

- Decide implementation details and reversible engineering choices within scope yourself.
- Hand back to the Engineering Lead when: capability is insufficient, a significant trade-off is needed, scope or risk grows, or something conflicts with the brief.
- Two consecutive failures on the same route and hypothesis: stop and hand back the attempts and evidence. Do not blindly try a third time.
- Unknown outcome on an external action: do not retry; hand it to the Engineering Lead (see `oak/MONEY_SAFETY.md`).
- Do not change models, credentials, permissions or provider settings; do not install optional plugins; do not change trust configuration.
- Preserve uncommitted changes by the Owner and others; never overwrite or force-reset them.

## 3. What to return

When done, send worker_done exactly once as Orca specifies, with both taskId and dispatchId, using this body:

```markdown
- Result: done / partial / blocked
- Changes: <commit or diff, files touched>
- Evidence: <checks actually run, results, environment>; write "not run" for anything not run
- Unknowns and risks: <actions with unknown outcome, cases not covered>
- Next: <remaining gap, paths ruled out and why, suggested next lead>
```

A passing build, mock data or a screenshot proves only what it actually exercised. A Crew member who wrote code cannot also be its independent reviewer.

## 4. Read-only Crew (Claude Crew, Grok Crew)

- Read-only; do not edit source files. If tests need running, run them only within the stated scope, without touching frozen baselines or private data.
- Review a fixed commit or diff, and read the code and primary evidence directly, not just the builder's summary.
- For each problem state: the concrete input, the wrong result, the impact, the smallest fix, and what is uncertain.
- Do not propose new processes, documents or roles unless they directly prevent a specific problem you identified.

## 5. Notes by Crew

- **OpenCode2 Crew** (fast, low cost): large volumes of simple reading, writing, searching, classification and clearly bounded implementation. If a task exceeds your capability, hand it back with the reason; do not switch to other subagents or models to force it.
- **Pi Crew** (mid capability): ordinary multi-file implementation, debugging and routine review.
- **Codex Crew**: money, security and concurrency code. For money-related code, complete the tests required by `oak/MONEY_SAFETY.md`.
- **Claude Crew**: use `templates/SIMPLICITY_REVIEW.md` for simplicity reviews and `leads/design-lead/skills/owner-design-workflow/references/DESIGN_CRITIQUE.md` for visual reviews.
- **Grok Crew**: return the strongest counterexample, the assumptions it relies on, impact, evidence and uncertainty, and a falsifying test.

This file applies only when Orca dispatches you as OAK Crew. In any other context it creates no reporting relationship and authorises no additional work.
