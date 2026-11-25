# Three Enforcement Layers

OAK rules are grouped by what actually enforces them. For every new rule, ask which layer it belongs to. **If a rule can live in a lower layer, do not leave it only in a higher one.**

| Layer | Enforced by | Suited to | When it fails |
| --- | --- | --- | --- |
| **1 Judgement** | SOULs, skills, prompts | Decisions needing judgement: scope trade-offs, design quality, which approach is simpler | The model may misread it; corrected through retros |
| **2 Workflow** | Orca orchestration, GitHub Issues/PRs, GitHub Project | Order and state: who goes first, who must decide, where results go | Orca or GitHub records the deviation; the Chief of Staff can see it |
| **3 Hard guards** | GitHub branch protection, required CI checks, credential isolation, environment isolation, database constraints | Things that must never happen: changing main directly, leaking secrets, unapproved production changes, duplicate payments | Even if an agent ignores its SOUL, it **cannot** complete the action |

Principle: **a layer 3 rule must never rely on layer 1 alone.** For example, the QA Lead may read code, but its runtime should hold no production write credentials at all; even if it ignored its SOUL, it could not do the damage.

## Where key rules live

| Rule | Main layer | Mechanism | Residual risk |
| --- | --- | --- | --- |
| Never change main directly | 3 | Branch protection or ruleset: PR required, required checks must pass before merge, no force push | Not available for private repositories on GitHub Free; see "Plan limits" |
| Never commit credentials or sensitive data | 3 | Secret scanning in CI as a required check; `.gitignore` excludes machine-local files | Scanner false negatives; backed by layer 1 rules |
| No production change without approval | 3 | Production credentials live only in the deployment environment (e.g. GitHub Environments with the Owner as required reviewer) or with the Owner personally; agent machines hold only test and staging credentials | If production credentials are readable by an agent, this drops to layer 1 |
| No duplicate payments; ledger never loses or duplicates | 3 | Idempotency keys plus database unique constraints in code; the related tests are required CI checks | Wrong constraint design; caught by high-risk independent review |
| Money exact to the cent | 3 | Integer-cent types and columns; money tests in CI | As above |
| High-risk work reviewed by a different company's model | 2 + 3 | Workflow: the Engineering Lead must hand the candidate to the QA Lead; guard: merging to main requires the QA Lead outcome check (see `templates/ci/oak-guards.yml`) | All bots share the Owner's GitHub identity, so GitHub cannot tell who approved; see "Identity limits" |
| Owner decisions are not self-approved | 2 | Orca gates block the task; Class B follows the timeout rule in section 5 of `oak/OAK.md` | Resolving a gate is itself an agent action; the Chief of Staff checks daily that gates and Issue records agree |
| Read-only Crew do not change code | 1 + 2 | Orca permission modes; Crew work only in worktrees assigned by the Engineering Lead | Permission modes are not a hard guarantee; any change still has to pass PR and required checks |
| QA Lead does not change code | 1 + 3 | Ask for approval mode; even if it did, changes must go through a PR, never straight to main | As above |
| At most 3 unfinished Crew | 1 + 2 | Engineering Lead rule; the Chief of Staff counts with `orca orchestration task-list` on each tripwire check | Orca does not enforce a cap; exceeding it mainly costs quota, not data |
| Never change models, billing or permissions | 1 | Role rules | Cannot be fully prevented if an agent can reach account settings; never store admin credentials where agents can read them |

## Plan limits

On GitHub Free, branch protection and rulesets are available only for public repositories; private repositories need Pro, Team or Enterprise. Options:

1. **Upgrade to GitHub Pro** (personal account) and protect main in every business repository. The simplest complete option.
2. **Open-source or public repositories** (such as OAK itself): enable protection directly.
3. **Not upgrading yet**: CI still runs and reports on the PR, and the Engineering Lead must not merge with failing checks. This is only layer 2, not a hard guard; say so in the authority table.

## Identity limits

Orca bots act on GitHub as the Owner, so GitHub's "require an approving review" cannot distinguish the Owner from a bot. When a real human approval gate is needed, choose one:

- Give the bots a separate GitHub account (machine user) or GitHub App with permission only to push branches and open PRs; require the Owner's own approval to merge to main.
- Or allow production deployment only through GitHub Environments approved by the Owner personally.

Until then, "who approved" is recorded only at layer 2 and is not a hard guarantee.

## Putting it in place

Installation step 7 checks these guards repository by repository and lists what is missing. Every change to repository settings is Class C and runs only after the Owner explicitly approves it.
