# OAK V5 — Orca Agent Kit

English | [中文](README.zh-CN.md)

OAK is a set of rules for running an AI development team on [Orca](https://github.com/stablyai/orca). It is built for one person — the Owner — driving several software projects with multiple AI agents at once. V5 has two layers:

- **Leads (management):** Chief of Staff, Product Lead, Design Lead, Engineering Lead, QA Lead. Resident Orca Bots that decide what to build, check whether it is right, and report to the Owner.
- **Crew (execution):** Pi Crew, OpenCode2 Crew, Codex Crew, Claude Crew, Grok Crew. Dispatched by the Engineering Lead to do the work, then released.

```mermaid
flowchart TB
    R["Owner"] <-->|"daily brief · decision list · decisions"| CoS["Chief of Staff"]
    R -.->|"talk directly during definition"| PL["Product Lead"]
    R -.-> DL["Design Lead"]
    subgraph Leads["OAK Leads · resident Orca Bots"]
        CoS
        PL
        DL
        EL["Engineering Lead"]
        QA["QA Lead"]
    end
    EL -->|"dispatch · collect results"| Crew
    subgraph Crew["OAK Crew · temporary workers"]
        PI["Pi Crew"]
        OC["OpenCode2 Crew"]
        CX["Codex Crew"]
        CL["Claude Crew (read-only)"]
        GK["Grok Crew (read-only)"]
    end
    Crew --> REC["GitHub Issues/PRs · Orca Runs · project docs"]
```

## What it fixes

- **Too much process.** Rigor is set by three risk tiers, per project and per change; only money, permission and migration code gets the full treatment.
- **Too many scattered things waiting on the Owner.** The Owner appears in three places only: approving the launch pack, answering the daily decision list, and the release decision.
- **Unreadable reports.** One plain-language page per day for the Owner; evidence is kept separately.
- **Over-engineering.** A model from a different company reviews the plan for simplicity before building; five tripwires watch delivery.
- **Rules that only grow.** A monthly retro brings rules that never caught anything back for removal.
- **Rules that rely on model discipline.** Each rule sits in an enforcement layer; anything that must never happen is enforced by branch protection, required CI checks and credential isolation, not by prompts alone.
- **Problems found too late.** Risky assumptions are tested early with one thin end-to-end slice, before building out; formal acceptance stays at the end.

## Where to start

| You are | Read |
| --- | --- |
| The Owner | [User manual](docs/USER_MANUAL.md) |
| Codex (installing or maintaining) | [AGENTS.md](AGENTS.md) → [installation steps](install/INSTALL.md) |
| Any Lead or Crew | [OAK core rules](oak/OAK.md), then your role file |
| Curious about the design | [Design notes](docs/DESIGN.md) |

## Quick install

Requirements: Orca (with Bots and the experimental Orchestration feature enabled), Codex, Claude Code and GitHub. Pi, OpenCode2 and Grok are optional.

Open this repository (or your fork) in Orca and tell Codex:

```
Read AGENTS.md, then install OAK V5 following install/INSTALL.md from step 0, in English (en).
Give me a checklist for anything I need to click in the UI, and stop and tell me if any step fails twice.
```

The rules are installed to `~/.config/oak-v5/`, alongside any existing deployment, which is left untouched.

## File map

Every file has an English version (`X.md`) and a Chinese version (`X.zh-CN.md`). You choose one language at install time, and it is deployed under the canonical file names.

| File | Covers |
| --- | --- |
| `oak/OAK` | Core rules: two layers, design principles, lifecycle, tiers, tripwires, authority, records, reporting, failure handling, runtime, metrics |
| `oak/MONEY_SAFETY` | Invariants for money, permissions, production migration, and children's and patient data |
| `oak/ENFORCEMENT` | The three enforcement layers and where each key rule is enforced |
| `leads/<role>/SOUL` | Each Lead's responsibilities and boundaries |
| `leads/design-lead/skills/owner-design-workflow/SKILL` | Design workflow skill, with an optional Owner preferences section |
| `crew/ROUTING` | Which Crew to dispatch and how to use Orca orchestration (for the Engineering Lead) |
| `crew/CREW_BRIEF` | Crew brief format, return format and working agreement |
| `templates/` | Launch pack, authority table, technical plan, simplicity review, daily brief, Issue status, GitHub Project view, retro, project switch snippet; `templates/ci/oak-guards.yml` CI guard workflow |
| `install/` | Installation steps plus `install.sh` and `verify.sh` |
| `docs/` | User manual and design notes |

## Version and license

Current version in [VERSION](VERSION); history in [CHANGELOG](CHANGELOG.md). License: [MIT](LICENSE).
