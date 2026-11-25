# OAK V5 Design Notes

English | [中文](DESIGN.zh-CN.md)

This document explains why V5 is designed the way it is. The rules themselves are in `oak/` and `leads/`; this is only the reasoning. V5 comes from a private deployment in which one Owner ran several business software projects on Orca, using OAK V2 through V4 and then a five-Director "Bot Team". The observations below come from that deployment, with project and company details removed.

## 1. Problems with earlier versions

### 1.1 What we saw across projects

| Project type | Size | Observed |
| --- | --- | --- |
| Financial reconciliation portal | ~90k lines of code; ~400k words of docs, including 40k+ words of decision records | Status files full of identifiers and hashes the Owner could not read; repeated stalls when the computer locked |
| Wallet migration and launch | ~4k lines on main plus a ~4k-line candidate change; three Issue bodies over 100k characters combined | "Not verified" everywhere, waiting for sign-off from Finance, banking and archive roles that were all the Owner; slices reviewed one by one; stalls when the browser locked |
| Internal tool prototype | ~8k lines; an MVP note of a few hundred words | Moved smoothly with a low-code tool and a few lines of rules |

Conclusion: process weight did not match project risk, what was written for the Owner was unreadable to the Owner, and there was no single place for things waiting on the Owner.

### 1.2 Two rule sets said the same things

| Topic | Bot Team | OAK V4 | Consequence |
| --- | --- | --- | --- |
| Engineering lead | Engineering Director | OAK Director | Two directors and an extra handoff on the engineering path |
| Context recovery | Shared protocol, every SOUL | Context continuity protocol | Context rebuilt twice per task |
| Failure and unknown outcomes | Shared protocol, every SOUL | Overview, director rules, rollback rules | Different wording; models followed the stricter one |
| Approval and authority | Owner workflow, shared protocol | Human gates | Stacked thresholds, more items waiting on the Owner |
| Independent review | Design and QA each verify | Independent verification gate | The same version reviewed twice |
| Status | GitHub Project writable only by Delivery | Issues and Orca each own part | Every status update passed through an intermediary |
| Handoffs | 8 fields + ACK | Worker handoff contract | Two receipts per handoff |

### 1.3 Written rules re-implemented Orca features

V4 used prose to require "at most three unfinished workers", "accept only settled results", "context rehydration" and "director-owned gates". Orca orchestration already provides these: Task and Dispatch state, worker_done sent once with both identifiers, `dispatch-show --preamble`, redelivery until acknowledged, and decision gates. Prose rules depend on the model's diligence and must be read at the start of every task. V5 hands these to Orca and keeps prose only for business invariants Orca cannot know.

## 2. Orca capabilities used (checked 2026-11-25)

| Capability | How V5 uses it | Limits |
| --- | --- | --- |
| [Orchestration](https://orca.dev/docs/cli/orchestration): Run, Task, Dispatch, Worker, messages, decision gate | Engineering Lead is the coordinator; one Run per feature; Owner decisions become gates | Experimental; docs state no parallel cap, only a default nesting depth of 4 |
| [Bots](https://orca.dev/docs/bots): resident, with soul and memory, connectable to Slack, GitHub, Linear | The five Leads | Work only while the computer is on and online; external requests wait up to a day |
| [Bot schedules and triggers](https://orca.dev/docs/bots) | Chief of Staff daily brief and tripwire checks | Template schedules start disabled |
| [Permission modes](https://orca.dev/docs/bots/security): Ask for approval / Accept edits / Approve for me / Full access | Chief of Staff and QA Lead use Ask for approval | Default is Full access; officially not a hard guarantee; all bots act on GitHub as the Owner |
| [Automations](https://orca.dev/docs/cli/automations) | Alternative way to schedule | — |
| [Remote Orca Server, SSH, cloud VMs](https://orca.dev/docs/ways-to-run) | Preferred when an always-on machine exists | Cloud VMs are experimental and self-paid |
| Keep computer awake | Used without an always-on machine | Closing a Mac lid still sleeps it |
| [Mobile app, Design Mode, Computer Use](https://github.com/stablyai/orca) | Read briefs and answer gates on the phone; Design Lead uses Design Mode; QA Lead clicks through real flows | Depend on a desktop session |

## 3. Design principles

See section 2 of `oak/OAK.md`: one layer, one job; if Orca guarantees it, don't write it as a rule; rigor follows risk; the Owner appears in only three places; separate what the Owner reads from evidence; rules must prove they are useful.

## 4. Earlier versions vs V5

| Aspect | V4 + Bot Team | V5 |
| --- | --- | --- |
| Management layers on the engineering path | 3 | 1 (Engineering Lead) |
| Handoffs per feature | One per cross-department step, each with 8 fields + ACK | Exactly 3 |
| Bots that contact the Owner | 5 | 1 (Chief of Staff) |
| Owner approval points | Scattered across Issues, plus sign-offs for roles that were the Owner anyway | Launch pack, daily decision list, release decision |
| Review | Every slice through Design and QA, plus OAK's own gate | One review per integration candidate, rigor by tier; high-risk reviewed by a different company's model |
| When effort becomes visible | Halfway through | At launch pack approval; tripwires alert automatically |
| Guarding against over-engineering | A same-family management layer supervising continuously | A different model's simplicity review before building, plus tripwires |
| Rule files | 36 files, ~11k words, two overlapping systems | Each rule appears once |
| Do rules ever shrink? | Only added; policy changes required pilots first | Monthly retro; rules that never helped go to the Owner for removal |

## 5. Costs and mitigations

| Cost | Mitigation |
| --- | --- |
| One less standing layer of supervision on the engineering path | High-risk work verified independently by a different company's model; simplicity review before building; tripwires during delivery |
| A wrong Chief of Staff report misleads the Owner | Every item links to evidence; weekly spot checks |
| Changing scope after approval goes through change control | Intentional: the cost is visible when scope changes |
| Orchestration is still experimental | Only documented commands; test in a throwaway repo after Orca upgrades |
| Bots have no separate GitHub permissions | Independence comes from separate sessions and models; hard rules are enforced at layer 3 (branch protection, required CI checks, credential isolation); see `oak/ENFORCEMENT.md` |
| Without an always-on machine, a closed lid stops work | Keep computer awake; schedule Owner-present work in daytime; move to a Remote Orca Server when possible |
