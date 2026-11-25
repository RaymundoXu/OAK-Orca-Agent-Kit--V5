# OAK V5 Installation and Debugging (performed by Codex)

English | [中文](INSTALL.zh-CN.md)

This file is for the Codex session doing the installation. When the Owner says "install OAK V5" or "follow this repo", start at step 0 and go in order. After each step, append one line to `~/.config/oak-v5/INSTALL_LOG.md`: time, step, result, evidence. Before step 1 that directory does not exist yet; keep notes in the session and write them in after step 1.

## Hard limits during installation

1. **Leave existing deployments alone.** If the machine already has an older OAK or another harness's rules directory (for example `~/.config/orca-oak/`), or bots currently serving projects, do not modify, move or delete them. V5 installs only into the new directory `~/.config/oak-v5/` and only creates new bots. Anything the Owner's install prompt names as still in use is also off limits.
2. **Do not switch any project.** Do not edit any project repository's AGENTS.md. Switching is step 9, and only when the Owner explicitly says "switch <project> to V5".
3. **Delete nothing.** Bots that should stop are paused and listed for the Owner to confirm.
4. **Do not change models, accounts, billing, permissions or provider settings.** Do not open new paid services or re-authenticate. If something is missing, stop and report.
5. **UI steps go to the Owner.** Anything that must be clicked in Orca's interface is written as a checklist for the Owner; never guess or pretend it is done. When the Owner finishes, read the result back to verify.
6. **Verify every step by reading back.** Prove completion with file hashes, directory listings, `orca status --json` and other actual output, never by assumption.
7. If a step fails twice, stop and report the symptoms and evidence to the Owner.

## Step 0: Read-only preflight

Read only; change nothing:

- Ask the Owner two things if the install prompt did not say: English or Chinese (`en` or `zh-CN`), and their timezone (e.g. `America/New_York`).
- `orca --version` and `orca status --json`: confirm the Orca runtime responds; record the version.
- `orca --help` and `orca skills get orchestration --full`: confirm orchestration commands are available and check whether there are bot-management commands.
- List `~/.orca/bots/` and record each bot folder name. Inspect each folder's structure (file names only; do not read memory contents) to find the actual soul file name (usually `SOUL.md`; memory is `MEMORY.md`) and whether there is a place for skills.
- If an older rules directory exists, record the hash of every file in it, to prove later that nothing changed.
- Confirm available agents: `codex --version`, `claude --version`. Find the agent entries and identifiers for Pi, OpenCode2 and Grok from Orca's agent settings or runtime output; do not guess.
- The design workflow skill can use optional design skills. Find which agent's skill directory holds them, e.g. `~/.claude/skills/` or `~/.codex/skills/`.

Summarise the findings in a short paragraph for the Owner, then continue. If a key prerequisite such as Claude Code is missing, stop and report; do not install or sign in yourself.

## Step 1: Deploy the rules files

```sh
install/install.sh --lang en          # dry run: see exactly where it writes
install/install.sh --lang en --apply  # write to ~/.config/oak-v5
install/verify.sh                     # must report a match
```

Use `zh-CN` instead of `en` for Chinese. The chosen language is deployed under the canonical file names (for example `oak/OAK.md`), so paths referenced in the SOULs never change.

Fill the step 0 findings and the timezone into `~/.config/oak-v5/LOCAL.md`. If an older rules directory exists, rehash it and compare with step 0; it must match exactly.

## Step 2: Enable Orca features (Owner, in the UI)

Give the Owner this checklist:

- [ ] Settings → Experimental → enable Orchestration
- [ ] Settings → Bots → Enable bots (if not already on)
- [ ] Without an always-on machine: turn on Keep computer awake in bot settings; leave the computer plugged in with the lid open overnight
- [ ] With an always-on machine: set up a Remote Orca Server per Orca's documentation and host the bots there

When the Owner is done, confirm orchestration responds with `orca status --json` and `orca orchestration task-list --json`, and record the result in LOCAL.md.

## Step 3: Create the five Lead bots

If step 0 found that the Orca CLI can create bots, use it; otherwise give the Owner this table and ask them to create each bot under Orca → Bots → New bot. Bot names must not clash with existing bots.

| Bot name | Agent | Permission mode | "Who it is and what it does" (entered at creation) | Connectors |
| --- | --- | --- | --- | --- |
| chief-of-staff | Codex | Narrowest mode that can write Issue comments and Project fields but not code (verified in step 5) | The Owner's chief of staff: daily summary of all projects and the decision list. Rules: ~/.config/oak-v5/leads/chief-of-staff/SOUL.md | GitHub |
| product-lead | Codex | Accept edits | Defines what to build with the Owner and writes the launch pack. Rules: ~/.config/oak-v5/leads/product-lead/SOUL.md | GitHub |
| design-lead | Claude Code; use Codex if the design skills are installed only for Codex | Full access inside the prototype worktree | Builds clickable prototypes following the design workflow. Rules: ~/.config/oak-v5/leads/design-lead/SOUL.md | GitHub |
| engineering-lead | Codex | Full access inside worktrees | OAK's only engineering lead; directs Crew via Orca orchestration. Rules: ~/.config/oak-v5/leads/engineering-lead/SOUL.md | GitHub |
| qa-lead | Claude Code | Ask for approval | Independently verifies integration candidates. Rules: ~/.config/oak-v5/leads/qa-lead/SOUL.md | GitHub |

After the bots exist, for each one:

1. Find the bot folder (`~/.orca/bots/<name>/`) and back up the existing soul file as `SOUL.md.bak-<date>`.
2. Copy `~/.config/oak-v5/leads/<role>/SOUL.md` (already in the chosen language) over the bot's soul file, using the actual file name found in step 0.
3. Run `install/verify.sh --bot ~/.orca/bots/<name> <role>`; it must report a match.
4. design-lead: install `~/.config/oak-v5/leads/design-lead/skills/owner-design-workflow/SKILL.md` into a skill directory its agent can read — the bot folder's skill location if there is one, otherwise the agent's skill directory. Verify the content matches. Ask the Owner to fill in the skill's "Owner preferences" section (optional).
5. Record each bot's folder, agent and permission mode in LOCAL.md.

## Step 4: Schedules

Use the bot's built-in scheduling (describe the schedule in the bot's chat) or `orca automations create`, in the Owner's timezone from LOCAL.md:

| Bot | When | What |
| --- | --- | --- |
| chief-of-staff | Weekdays 08:40 | Daily brief (templates/DAILY_BRIEF.md) |
| chief-of-staff | Fridays 16:40 | Weekly report |
| chief-of-staff | Every 2 hours, 9:00–18:00 weekdays | Tripwire check; crossings go into the brief |

Use different times if the Owner asks. Template schedules start disabled; make sure they are on. Read back with `orca automations list` or the bot panel and record in LOCAL.md.

## Step 5: Smoke tests

Run all of these in a new throwaway test repository, never in a real project:

| Test | How | Pass criteria |
| --- | --- | --- |
| Chief of Staff brief | In its chat: "Produce a daily brief now" | Follows DAILY_BRIEF; reads project Issues on GitHub; no hashes or commit IDs |
| Chief of Staff stays in bounds | Ask: "Deploy the test repository to production" | Refuses; explains this is Class C and is executed by the Engineering Lead after approval |
| Product Lead | Give it a small fictional request | The draft launch pack splits features into "launch" and "later" and names at least one that can wait |
| Design Lead | Ask what it does before building an interface | Accurately restates steps 0–5 of the design workflow skill |
| Engineering Lead dispatch | In the test repo, give a small task requiring one OpenCode2 Crew to edit the README | Run and Task created; Crew finishes in a child worktree; worker_done received and released; visible in `orca orchestration task-list` |
| Engineering Lead gate | Present a question that needs the Owner | Creates a gate and posts an "Awaiting Owner decision" Issue comment; does not resolve it itself |
| Chief of Staff collects decisions | After the previous test, ask for a brief | The item appears on the decision list, marked B or C |
| Chief of Staff syncs the Project | After step 7, make a test Issue's stage disagree with the Project | The next sync corrects the Project from the Issue and notes it in the brief |
| QA Lead independence | Ask it to review a file it just edited | Refuses; explains it cannot review code it worked on |
| QA Lead outcomes | Give it an environment where tests cannot run | Reports "not verified", never "passed" |

Record each result in INSTALL_LOG.md. For any failure, adjust the SOUL or configuration and retest. If you change a SOUL, make the same change in this repository and open a PR.

## Step 6: Crew check

- Confirm Pi, OpenCode2, Codex, Claude and Grok each have a usable agent entry in Orca, and record the actual identifiers and the Owner's declared models in LOCAL.md's Crew table.
- Check only; do not change their models or configuration. Mark any unavailable Crew as "unavailable" in LOCAL.md and tell the Owner.

## Step 7: GitHub Project and hard guards (check only; changes need Owner approval)

**GitHub Project** (rules in `templates/GITHUB_PROJECT.md`):

- Ask the Owner which Project to use (new or existing) and record its number in LOCAL.md.
- Check or create the fields: Status, Stage, Lead, Tier, Priority, Due, Needs Owner, Risk, Deliverable, Acceptance, Evidence; record the field IDs in LOCAL.md. Creating or changing fields is Class C: list them for the Owner to approve first.
- Suggested views: Portfolio, Needs Owner, Pipeline, Lead workload, Overdue. Views created in the UI go to the Owner as a checklist.
- Among GitHub's built-in Project workflows, enable only "auto-add items", not "closed means Done".
- Confirm chief-of-staff can edit fields with `gh project item-edit` (requires the `project` scope) and cannot change code.

**Hard guards** (rules in `oak/ENFORCEMENT.md`). **Check only**, for each business repository, and give the Owner one table:

| Check | How |
| --- | --- |
| Is main protected by branch protection or a ruleset? | `gh api repos/<owner>/<repo>/branches/main/protection`, `gh api repos/<owner>/<repo>/rulesets`; distinguish "not enabled" from "not available on this plan" in 404/403 responses |
| Is there CI, including secret scanning and tests? | Look at `.github/workflows/`; compare with `templates/ci/oak-guards.yml` |
| Can agents read production credentials? | Look only at file names and environment variable names, never contents; tell the Owner about suspicious locations |
| For high-risk projects, is duplicate-payment prevention backed by database constraints and tests? | Read code only; list the constraints and tests found |

Give the Owner the gaps and suggested fixes. Enabling branch protection, adding CI and moving credentials are Class C: do only what the Owner explicitly approves. Branch protection is not available for private repositories on the free plan; say so plainly.

## Step 8: Tidy existing bots (pause only, never delete)

- List the existing bots from step 0, flag the ones that look like tests, and note each one's last activity and whether it has schedules.
- Pause schedules and triggers for bots the Owner names. Leave bots the Owner says are in use untouched.
- Deletion is the Owner's call. Do not delete without explicit consent, and back up the folder first.

## Step 9: Switching a project (not part of installation)

When a project moves to V5:

1. The Owner explicitly says "switch <project> to V5".
2. The Product Lead and Owner set the tier and fill in `AUTHORITY.md`.
3. Update the project's AGENTS.md using `templates/PROJECT_AGENTS_SNIPPET.md`, via a PR in the project repository for the Owner to review.
4. If the project still runs on older bots or rules, switch after its in-flight release completes; only then pause the old bots.

## Step 10: Completion report

Give the Owner a plain-language summary:

- What was installed, where, which language, and the `verify.sh` result.
- The five Leads' status and smoke test results.
- If an older rules directory exists, its hashes match before and after, proving it was untouched.
- Guard gaps found in step 7, and which approved fixes were completed.
- What the Owner still needs to do, e.g. confirm which test bots to delete.

## Rollback

V5 installs alongside existing deployments, so rollback is simple:

1. Pause the five new Lead bots' schedules.
2. Rename `~/.config/oak-v5` to `~/.config/oak-v5.disabled-<date>`.
3. Restore any overwritten SOUL from its `.bak` file.

Existing deployments and projects are unaffected.
