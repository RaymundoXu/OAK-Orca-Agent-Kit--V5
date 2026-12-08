# OAK V5 User Manual (for the Owner)

English | [中文](USER_MANUAL.zh-CN.md)

This manual explains how to use OAK V5 day to day: who to talk to, when you need to decide, how to reply, and how to tell when the team is doing more than it should. The rules themselves are in `oak/OAK.md`; if this manual disagrees with them, the rules win, and you should ask Codex to update the manual.

---

## 1. One-minute overview

OAK V5 has just two layers: **Leads decide what, Crew decide how.** Day to day, you only talk to the Chief of Staff.

```mermaid
flowchart TB
    R["You (Owner)"]
    subgraph Leads["OAK Leads · resident Orca Bots"]
        CoS["Chief of Staff<br/>your only daily contact"]
        PL["Product Lead<br/>decides what to build"]
        DL["Design Lead<br/>clickable prototypes"]
        EL["Engineering Lead<br/>plan · dispatch · integrate"]
        QA["QA Lead<br/>independent verification"]
    end
    subgraph Crew["OAK Crew · dispatched, then released"]
        OC["OpenCode2 Crew<br/>bulk simple work"]
        PI["Pi Crew<br/>routine implementation"]
        CX["Codex Crew<br/>money, security, hard problems"]
        CL["Claude Crew<br/>read-only design and simplicity reviews"]
        GK["Grok Crew<br/>read-only: counterexamples"]
    end
    R <-->|"daily brief · decision list · your decisions"| CoS
    R -.->|"talk directly during definition"| PL
    R -.-> DL
    EL -->|"dispatch, collect results"| Crew
    EL -->|"integration candidate"| QA
```

| Role | In one sentence | When you deal with it |
| --- | --- | --- |
| Chief of Staff | Your chief of staff: one page a day plus the decision list | Every day |
| Product Lead | Defines what to build with you and helps you cut scope | When a new feature or project starts |
| Design Lead | Builds clickable prototypes following your design workflow | During definition, to review prototypes |
| Engineering Lead | The only engineering lead; directs the Crew | Rarely directly; it asks you through the Chief of Staff |
| QA Lead | Independently checks that what was built is right | Rarely directly |
| Crew | Temporary workers | Never contact you |

---

## 2. You appear in only three places

A feature has only three handoffs from request to release. The blue nodes need your decision; the rest of the time you only read the daily brief.

```mermaid
flowchart TB
    S0["0 Request<br/>tell the Chief of Staff or Product Lead"] --> S1
    S1["1 Define<br/>Product Lead writes the launch pack · Design Lead prototypes<br/>Engineering Lead estimates and writes a one-page plan"] --> H1
    H1(["Handoff ① Launch pack → you approve once"]) --> EV
    EV["2a Early validation (standard with risky assumptions; always for high-risk)<br/>one thin end-to-end slice tests the riskiest assumptions first<br/>Design Lead and QA Lead each give one round of advice, not formal acceptance"] --> S2
    S2["2 Deliver<br/>Engineering Lead dispatches the Crew<br/>anything you must decide → daily decision list"] --> H2
    H2(["Handoff ② Integration candidate → QA Lead"]) --> S3
    S3["3 Verify<br/>QA Lead verifies independently · Design Lead checks the experience once"] -->|"fail"| S2
    S3 -->|"pass"| H3
    H3(["Handoff ③ Release decision → you decide"]) --> S4
    S4["4 Release and retro<br/>Chief of Staff records the four numbers"]
    classDef owner fill:#dbeafe,stroke:#2563eb,stroke-width:2px,color:#111
    class H1,H3 owner
```

Besides these two nodes, you will see some items needing a reply on the **daily decision list** (section 5). When early validation is ready, the brief says "ready to look at"; you can click through and comment, but nothing waits on you. If the results undermine an assumption in the launch pack, the Product Lead writes up the impact for you to decide.

---

## 3. Who do I talk to?

```mermaid
flowchart TD
    Q{"What do you want to do?"}
    Q -->|"check progress, who is stuck"| A1["Chief of Staff"]
    Q -->|"a new idea or request"| A2["Product Lead<br/>(or the Chief of Staff if unsure)"]
    Q -->|"unhappy with the UI, want design options"| A3["Design Lead"]
    Q -->|"found a bug, something feels wrong"| A4["Tell the Chief of Staff<br/>it opens an Issue for the right Lead"]
    Q -->|"change approved scope"| A5["Product Lead<br/>it shows the cost first"]
    Q -->|"is this technically feasible?"| A6["Engineering Lead"]
    Q -->|"answer decision items"| A7["Reply with item numbers in the Chief of Staff chat"]
```

When in doubt, talk to the Chief of Staff.

---

## 4. A typical day

```mermaid
sequenceDiagram
    participant CoS as Chief of Staff
    participant R as You
    participant EL as Engineering Lead
    participant Crew as Crew
    Note over CoS: Weekdays 08:40
    CoS->>R: Daily brief + decision list
    R->>CoS: "1 as recommended, 2 not now"
    CoS->>EL: Records your decision in the Issue
    EL->>Crew: Continues dispatching
    Note over CoS: Tripwire check every 2 hours, 9:00–18:00
    CoS-->>R: If crossed: continue or cut scope?
    Note over EL,Crew: Overnight: computer plugged in, lid open, Crew keep working
```

**About the computer:** if Orca runs on your everyday laptop, turn on Keep computer awake. Plugged in with the lid open, work continues overnight; close the lid and the computer sleeps and work pauses. With an always-on machine (Remote Orca Server) this is not an issue. Anything that needs you in person (real account logins, connecting new systems) is scheduled by the Chief of Staff during the day under "Needs you in person".

---

## 5. Answering the decision list

**Look first for what you can do.** Suppose you ask to restore daily exports. If exports work at only one branch, the brief says “partial”, names the remaining gap, who owns it and when it will be checked again. A temporary grant expiring tomorrow is visible too.

For a paid feature the team checks whether the limit affects current use, merging or a future release and evaluates existing options. When a decision is needed, expect a recommendation, cost, risks and impact of waiting. The team retrieves settings it can read. Existing approvals, urgent alerts and safeguards still apply. See section 2.1 of `oak/OAK.md`.

Decision items come in two kinds, marked [B] and [C] in the brief:

| Mark | What it is | If you don't reply |
| --- | --- | --- |
| **[B]** | Reversible product details, with a recommended answer | After 24 hours it proceeds as recommended, recorded in the Issue; weekends and away days you register in LOCAL.md don't count |
| **[C]** | Production, real payments, outbound messages, new external systems, changes to business or money rules, scope expansion | **Never proceeds automatically**; it stays on the list every day until you reply explicitly |

Replies can be short — just numbers and choices:

> 1 as recommended
> 2 no, don't release yet
> 3 simplify

A few more cases:

- Reply "wait" or "hold": the item becomes [C] and never proceeds automatically.
- It already proceeded and you disagree: just say so — Class B is reversible by definition and will be changed your way.
- The recommendation changes: it comes back to you as a new item with a fresh clock.

Beyond that, nobody can decide for you on anything you have not said. Crew recommendations are not your approval.

**Seeing everything on the GitHub Project:** the Chief of Staff syncs every Issue's status to the GitHub Project. To see only what is waiting on you, open the **Needs Owner** view.

---

## 6. Starting a new project

1. **Tell the Chief of Staff or Product Lead what you want.** A sentence or two is enough, e.g. "a booking reminder for our customers".
2. **The Product Lead talks it through with you and writes the launch pack.** You get:
   - a one-paragraph goal;
   - a feature list with **effort on every item**, split into "launch" and "later" — your best moment to cut scope;
   - an acceptance checklist: flows you will click through yourself before release;
   - an authority table: what happens automatically, what is asked, and who holds roles such as Finance.
3. **Two design judgments are typical.** Compare 2–3 directions on the same task if needed. Prior choices stand. The team refines one or two Golden Screens before expanding. Try one task in the final preview, such as editing a draft, cancelling confirmation and simulating send. Say “I can’t find the main action” and Design will investigate and correct related details. Wireframes (L1) show structure, concepts (L2) show style and runnable prototypes (L3) demonstrate important product workflows. No Figma purchase or approval of internal scores is required. The preview identifies simulations and untested areas.
4. **The Engineering Lead delivers a one-page technical plan.** For standard and high-risk projects it comes with a Claude Crew simplicity review; you just choose "keep the plan" or "simplify".
5. **You approve the launch pack.** From here the team works on its own; you read the daily brief.
6. **Look at the early validation once.** Projects with risky assumptions first build one path that really works end to end (e.g. a parent asks a question, the AI answers using the child's records, with data isolation and cost checked). Click through and comment if you like; if it holds up, the team builds out.
7. **After the QA Lead and Design Lead verify, you make the release decision.**

---

## 7. Choosing a tier

The Product Lead suggests a tier; you confirm.

```mermaid
flowchart TD
    A{"Money, permissions, patient or children's data,<br/>or production data migration?"}
    A -->|"yes"| H["High-risk<br/>full verification · review by a different model · you approve every production action"]
    A -->|"no"| B{"Real users or real data?"}
    B -->|"yes"| S["Standard<br/>routine testing · one-page plan"]
    B -->|"no"| L["Light<br/>prototypes, internal tools · you click through it yourself"]
```

| Example | Tier |
| --- | --- |
| Reconciliation, payments, wallet or invoicing systems | High-risk |
| A booking or inventory tool with real customers | Standard |
| A prototype or internal demo with fictional data only | Light |
| An AI tool handling children's or patient data | Light while prototyping with fictional data only; high-risk with clinical-boundary checks before connecting real data |

Within a project, **each change** also gets its own tier: changing only copy or colours in a high-risk project is handled as light and moves quickly.

---

## 8. Spotting over-engineering

**Tripwires.** If any of these is crossed, the Chief of Staff alerts you and offers two options: continue or cut scope.

| Tripwire | Light / standard | High-risk |
| --- | --- | --- |
| Actual time exceeds the estimate by | 1.5× | 2× |
| New dependency, service or data table not in the plan | Any | Any |
| Code change size exceeds the estimate by | 2× | 2× |
| New process or policy documents | Any | Any, except required audit records |
| Rework on the same problem | 2 times | 3 times |

**Five questions.** Ask the Engineering Lead any time:

1. What in this plan does the acceptance checklist not require?
2. With half the time, what would you cut?
3. What is the simplest version that works, and why aren't you using it?
4. If you remove this new thing, what specific problem appears?
5. Explain in one sentence I understand why it is needed.

If the only answers are "cleaner", "safer" or "best practice" without a concrete business reason, it is probably over-engineering.

---

## 9. Common situations

**I want to change approved scope.**
Talk to the Product Lead. It first tells you how much extra time the change costs and what finished work it affects; nothing changes until you confirm.

**Can the rules really stop an agent?**
There are three layers: judgement relies on role rules; ordering relies on Orca and GitHub; things that must never happen (changing main directly, leaking secrets, unapproved production changes, duplicate payments) are enforced by branch protection, required CI checks and credential isolation, so an agent cannot do them even if it breaks its rules. During installation Codex checks these guards repository by repository, and gaps are fixed only with your approval; see `oak/ENFORCEMENT.md`. Note that private repositories need GitHub Pro or above for branch protection.

**I can't understand a report.**
Tell the Chief of Staff "I don't get it, say it in plain language". Hashes, commit IDs or long identifiers in a report already break the rules.

**The brief says it's done, but I can't use the feature.**
Under the rules that is not done: it must be verified, merged into main, and released so you can use it. Ask the Chief of Staff "what is finished but not released?" and it lists where each item is stuck and who owns it. Anything with no PR or not released 24 hours after passing verification is also listed separately in the daily brief.

**I want to stop everything now.**
Tell the Chief of Staff "pause everything", and pause engineering-lead in Orca's bot panel. Crew are dispatched by it, so once it stops no new Crew start.

**A Lead is waiting on me but I don't know for what.**
Ask the Chief of Staff "what is waiting on me?" — it lists every [B] and [C] item.

**The lid was closed overnight and nothing happened.**
That is expected: the computer sleeps with the lid closed. An always-on machine (Remote Orca Server) solves it, with no rule changes.

**I already run older rules or bots on live projects.**
V5 installs alongside them and does not touch old rules directories or bots. Switch each live project to V5 after its in-flight release completes.

**I want to change OAK's rules.**
Tell Codex what you want changed. It edits your OAK repository and opens a PR for you to review, then reinstalls and verifies after merge.

---

## 10. Glossary

| Term | Meaning |
| --- | --- |
| Lead | A resident management bot; there are five |
| Crew | A temporary execution worker, released when done |
| Launch pack | The output of definition: goal, feature list with effort, prototype, acceptance checklist, authority table |
| Authority table | One per project: what happens automatically (A), goes on the decision list (B), needs your explicit approval (C), and who holds each role (D) |
| Integration candidate | The single version the Engineering Lead gives the QA Lead: one commit, one PR |
| Gate | An Orca "waiting for your decision" node; the task does not continue until you reply |
| Tripwire | Five measures (time, change size, new dependencies, etc.); crossing one stops work to ask you |
| Tier | Light, standard or high-risk: how strict the process is |
| Simplicity review | Claude Crew reads the technical plan once and answers "is there a simpler way?" |
| Keep computer awake | An Orca setting that stops the computer sleeping when idle; closing the lid still sleeps it |
| Early validation | Before building out, one thin end-to-end slice tests the riskiest assumptions; advice only, not formal acceptance |
| Enforcement layer | What enforces a rule: judgement (role rules), workflow (Orca and GitHub), hard guards (branch protection, CI, credential isolation) |
| GitHub Project | The management view, synced from Issues by the Chief of Staff; the Needs Owner view lists everything waiting on you |
