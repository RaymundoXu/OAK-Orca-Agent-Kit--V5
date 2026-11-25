# Money, Permissions, Migration and Clinical Safety

This file applies to high-risk projects and to any change that touches money, permissions, production data, or children's or patient data. These rules are never relaxed because of tier, schedule pressure or anyone's verbal urging. A project's own AGENTS.md may be stricter, never looser.

## 1. Amounts and ledgers

- Store money as integer minor units (cents) or decimal strings, never floats. Compute and check totals, tax and invoice amounts in code; never trust numbers produced by an AI.
- Bank evidence establishes receipt. Remittance advice, AI judgement and confidence scores alone are never grounds for posting.
- Ledgers never lose or duplicate: each real payment is recorded exactly once, across reruns, retries and concurrency.
- Balances, holds, in-flight and paid amounts must be covered by tests, including conservation of the final cent.

## 2. Payments and external actions

- A payment is always an explicit human action. Development environments may simulate it; every production payment is Class C in the authority table.
- Each payment has a stable identity (for example a withdrawal number). Retries reuse that identity and never create a new one.
- Duplicate prevention is enforced by code and database: idempotency keys plus unique constraints, with the related tests as required CI checks (see `oak/ENFORCEMENT.md`). Agent discipline alone does not count.
- **Unknown outcome means no resend.** After a timeout, disconnect or page refresh, check Orca's execution records, local operation records and the actual state of the other system (bank, accounting software, practice-management system, etc.). No success receipt is not proof that nothing happened.
- Only an operation durably recorded as "outcome unknown" and confirmed not to have executed may be resent explicitly, **with the same identity**. Operations known to have succeeded or failed are never resent.
- Real payment and send quotas, failure counters, and hard limits set by the Owner are never reset — not by new sessions, new models or rule changes.
- Email, SMS and third-party writes follow the same rules.

## 3. Permissions and identity

- Enforce permissions on the server, and in the database where appropriate. Hiding a button in the UI is not access control.
- Each organisation's external integrations use that organisation's own connection and credentials.
- Credentials are stored encrypted on the server; APIs never return full credentials; credentials, real financial data and real patient data never go into Git or test fixtures.
- Production credentials are never stored where any agent can read them — only in the deployment environment or with the Owner personally. Agent machines hold only test and staging credentials.
- Tests use synthetic data by default. Read-only checks against real data are Class C, and only redacted summaries are recorded.

## 4. Independent review

The following changes require independent review by the QA Lead, and the reviewer must use **a model from a different company** than the Crew that wrote the code (Engineering Lead and Codex Crew use Codex; QA Lead uses Claude Code):

- Money calculations, ledgers, payments, invoices.
- Permissions, identity, organisation isolation.
- Concurrency and retry logic.
- Production data migration and cutover.

Review targets a fixed commit or diff. If the code changes afterwards, re-review only the affected parts. Reviewers report problems; they do not fix them and approve their own fix. Without a qualified reviewer the status is "awaiting verification", never "passed".

## 5. Production migration and cutover

Production migrations follow this order. Every step is recorded, and the whole is Class C:

1. Rehearse end to end on a synthetic or redacted copy: freeze writers, consistent snapshot, restore, reconciliation and rollback all work.
2. Freeze **all** writers of the old system, including scheduled jobs, sync jobs and old pages.
3. Take one consistent final snapshot and record the cutoff time.
4. Restore into the new system; the Engineering Lead runs the first reconciliation.
5. The QA Lead independently recomputes from the same cutoff: identity and permission mapping, per-account balances to the cent, holds and locks, history, duplicates and orphans.
6. Confirm a single scheduler and a single writer of record, then switch routing to the new system.
7. Keep a rehearsed rollback. While a payment lock is active, never roll back to the old write path.
8. Verify at the original address: existing accounts log in, balances and history are visible, core flows work.

A rehearsal result is never a production reconciliation result.

## 6. Children's and patient data, and clinical boundaries

Applies to any feature that handles children's assessments, treatment records or health information:

- AI answers are general information and communication support, not diagnosis or clinical judgement. Any individualised intervention advice must be marked as needing confirmation by a qualified professional.
- The design must state when automatic answers stop and the user is referred to an appropriate professional.
- Each child's data is strictly isolated: a shared family account does not mean every child's records are visible to all, and one child's data is never used to answer about another.
- Photos and video need explicit consent and a design covering upload, storage, retention, deletion and access. The word "anonymised" does not replace that design.
- Before launch, document which data goes to which model provider, in which region it is processed, and whether it may be used for training; the Owner approves this as Class C.
- Prototypes use fictional data only. Before any real child or patient data is connected, the project moves to the high-risk tier.
