# Section to Add to a Project's AGENTS.md When Switching to OAK V5

Use only when the Owner explicitly says "switch <project> to V5". Before switching, the project needs an `AUTHORITY.md` and a settled tier. All of the project's existing business and money rules stay. If the project previously referenced an older OAK or another harness's rules directory, replace that reference with:

```markdown
## OAK V5
- This project uses OAK V5. Start by reading `~/.config/oak-v5/oak/OAK.md`, then this file, `AUTHORITY.md` and the current state.
- Project tier: <light / standard / high-risk>. High-risk projects also read `~/.config/oak-v5/oak/MONEY_SAFETY.md`.
- Engineering is owned by the Engineering Lead (Codex); independent verification by the QA Lead (Claude Code).
- Authority follows this project's `AUTHORITY.md`; when unsure, treat as Class C.
- This project's existing business, money and privacy rules remain in force; where they conflict with OAK V5, the stricter rule wins.
```
