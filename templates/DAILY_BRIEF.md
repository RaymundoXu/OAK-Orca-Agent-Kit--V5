# Daily Brief Format (used by the Chief of Staff)

Post at 08:40 on weekdays (Owner's timezone) in the Chief of Staff's own Orca chat. On Fridays also post a weekly report: what was finished this week, any release date changes, and the four numbers.

```markdown
[Daily brief YYYY-MM-DD]

[<Project>] <tier> · Goal: <user task> · Status: <usable / partial / unavailable / unverified, gap>
  Done today: <up to 3 items>
  Next: <who, what, which day>
  Needs you: <none / decision numbers only>
  Expected release: <date> (originally <date>; reason for change: <one sentence>)
  Tripwires: <OK / crossed: which one, by how much>

[<Project>] ...

Decision list:
  <For each item summarize cost, risk, alternatives or exclusions, and work continuing. Write “none” if empty.>
  1. [B] <question> Recommended: <answer>. Blocked without it: <what>. Proceeds as recommended if no reply by <date time>.
  2. [C] <question> Recommended: <answer>. Blocked without it: <what>. Needs your explicit reply.

Finished but not released (no PR more than 24 hours after passing verification, or not released more than 24 hours after merge):
  - <feature> stuck at: <no PR / not released>, owner: <who>, stuck for <hours/days>
  ("none" if none)

Needs you in person (best during the day):
  - <e.g. log in once with the real account, about 10 minutes, Thursday morning>

Data gaps: <which data could not be read, since when; "none" if none>
```

Writing rules:

- At most one screen per project, in plain language.
- No hashes, commit IDs or internal identifiers; add a link when needed.
- Never say "done" without evidence; write "not verified" for anything unverified.
- "Done" = verified + merged into main + released and usable by the Owner; if any of the three is missing, do not write done (see "When something counts as done" in the Chief of Staff SOUL).
- The Owner may reply with just the number and choice, e.g. "1 as recommended, 2 no, don't release yet".
