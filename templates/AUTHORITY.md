# <Project> Authority Table

Version: v1 · Approval date: <YYYY-MM-DD> · Tier: <light / standard / high-risk>

Every Lead and Crew member checks this table before asking "should I ask the Owner?". If unsure which class applies, treat it as Class C.

## Class A: do it, record afterwards
- Implementation details, test approach, task order, internal handoffs
- Deployments to isolated environments and rehearsals with synthetic data
- <project additions>

## Class B: daily decision list, with a recommended answer
- Timeout: 24 hours. For reversible actions, proceed with the recommendation when the time is up; the Chief of Staff records it in the Issue
- Product detail trade-offs that do not affect money, permissions or privacy
- <project additions>

## Class C: explicit Owner approval required, never on timeout
- Any production change: migration writes, deployment, routing or DNS, starting or stopping schedulers
- Real payments, banking actions, outbound email or messages
- Connecting a new external system or account
- Changing approved business rules, money rules or scope
- Testing with real customer, patient or children's data
- <project additions>

## Class D: who actually holds each role

| Role | Person | Notes |
| --- | --- | --- |
| Owner | <…> | |
| Finance / payment execution | <…> | |
| Bank reconciliation | <…> | |
| Reconciliation and rollback sign-off | <…> | |
| Archive owner | <…> | |
| Provides real login test accounts | <…> | |

Once a person is named here, confirm only with that person; do not seek sign-off from other roles.
