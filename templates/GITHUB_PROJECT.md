# GitHub Project Management View

The GitHub Project is not a second source of truth; it is the Owner's **reliable management view** of the whole team. Facts live in Issues and PRs; the Chief of Staff syncs Project fields from Issues so the board always matches reality.

## Who writes what

| Role | Writes |
| --- | --- |
| Each Lead | Only the body (`templates/ISSUE_STATUS.md`) and comments of the Issues it owns; never Project fields |
| Chief of Staff | **The only writer of Project fields.** Syncs from Issues on every tripwire check (every 2 hours on weekdays) and before each daily brief |
| Owner | May change Priority and Due directly; the Chief of Staff treats the Owner's change as authoritative at the next sync and writes it back to the Issue |

A single writer means bots never overwrite each other's fields.

## Fields

| Field | Values | Source |
| --- | --- | --- |
| Status | Backlog / Ready / In progress / In review / Blocked / Done | See "Status mapping" |
| Stage | Define / Early validation / Deliver / Verify / Release / Done | "Stage" in the Issue body |
| Lead | Product / Design / Engineering / QA / Chief of Staff | Owner of "Next" in the Issue body |
| Tier | Light / Standard / High-risk | Launch pack |
| Priority | P0 / P1 / P2 / P3 | Owner or Product Lead |
| Due | Date | "Expected completion" in the Issue body |
| Needs Owner | None / B / C | Open "Awaiting Owner decision" comments in the Issue |
| Risk | Low / Medium / High | Issue body; at least Medium while a tripwire is crossed |
| Deliverable | Link | Integration candidate PR or prototype link |
| Acceptance | Link | Launch pack section 4, acceptance checklist |
| Evidence | Link | QA Lead outcome comment or records under `evidence/` |

## Status mapping

| Issue situation | Status |
| --- | --- |
| Registered, launch pack not yet approved | Backlog |
| Launch pack approved, work not started | Ready |
| Defining, early validation, delivering | In progress |
| Integration candidate handed to the QA Lead | In review |
| Issue body says blocked, or an open Class C item blocks the main line | Blocked |
| QA Lead outcome is passed, and the Issue records the Owner's release decision and the release | Done |

A merged PR, finished Crew or closed Issue **alone** never sets Status to Done.

## Views

| View | Shows |
| --- | --- |
| Portfolio | Grouped by project: each feature's Status and Due |
| Needs Owner | Items where Needs Owner is not None — the only view the Owner needs daily |
| Pipeline | Columns by Stage |
| Lead workload | Grouped by Lead |
| Overdue | Due before today and not Done |

## Sync rules

- When the Project and an Issue disagree, update the Project from the Issue and note it under "Data gaps" in the daily brief.
- When an Issue body is missing a field (e.g. no stage), do not guess; ask the responsible Lead in the brief to add it.
- Among GitHub's built-in Project workflows, enable only "auto-add items"; do not enable "closed means Done", which breaks the Done rule above.
- Useful commands: `gh project field-list`, `gh project item-list`, `gh project item-edit` (requires the `project` scope). Record the Project number and field IDs in LOCAL.md; never guess them from titles.
