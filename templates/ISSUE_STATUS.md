# Issue Body Format

The Issue body holds only the current status. Overwrite it when the status changes; do not append. One screen, about 300 words. Verification outcomes and decisions go in comments; evidence goes in the PR or `evidence/`.

```markdown
## Current status (updated YYYY-MM-DD by <who>)
Tier: <…> · Stage: <define / early validation / deliver / verify / release / done>

**Done**
- Goal and acceptance: <who needs to do what, how to verify success>
- Current state: <verified capability, affected action and cause, flag unknowns>

**Next**
- <who> <closes which gap, separating recovery from longer-term work>, expected <date>

**Needs the Owner**
- <none / decision items, Class B or C>

**Expected completion**: <date> (originally <date>)

Links: launch pack · technical plan · integration candidate PR · Orca Run
```
