# <Project or feature> Launch Pack

Version: v1 · Approved by: Owner · Approval date: <YYYY-MM-DD> · Tier: <light / standard / high-risk>

The launch pack is the only output of handoff ①. Once the Owner approves it, delivery follows it. To change scope after approval, the Product Lead writes the impact first and the Owner decides.

## 1. Goal and users
<In one paragraph give the original user intent, current gap, observable action and verification method. For recovery work distinguish temporary restoration from sustained availability.>

## 2. Feature list

| Feature | Launch / later | Effort (person-days, Engineering Lead estimate) | Notes |
| --- | --- | --- | --- |
| <feature> | Launch | <x> | |
| <feature> | Later | <x> | Postponing saves <x> days; impact: <…> |
| **Launch total** | | **<x>** | |

The Product Lead lists at least one feature that could be postponed.

## 3. Prototype
- Link or commit: <…>
- DESIGN.md version: <…>
- Which data is fake: <…>
- Scope and decisions: <L1 / L2 / L3, Golden Screen, direction and final experience decisions or open items>
- Reproducible experience: <device and viewport, entry, main task, feedback and recovery, evidence and unverified areas>
- Integration boundary: <retained components and behaviors, adapters to replace, reuse limits and comparison method>

Light tier: this section may be brief.

## 4. Acceptance checklist
Flows the Owner will click through personally before release:

1. <role> on <device> does <action> and sees <result>
2. …

QA Lead confirmed every item is testable: yes / no

## 5. Authority table
See this project's `AUTHORITY.md` (template: `templates/AUTHORITY.md`).

## 6. Money or clinical invariants (high-risk only)
- <e.g. amounts exact to the cent; retrying the same withdrawal never double-charges; one child's data is never used for another>
- Applicable sections of `oak/MONEY_SAFETY.md`: <section x>

## 7. Technical plan
- One-page technical plan: <link> (not required for light tier)
- Simplicity review outcome: <keep plan / simplify / discuss>; Owner's choice: <…>
