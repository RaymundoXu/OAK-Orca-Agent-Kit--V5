# AGENTS.md — OAK V5 repository

This repository holds the source of OAK (Orca Agent Kit) V5. Codex usually does one of two things here:

1. **Install or upgrade**: when the Owner says "install OAK V5", "follow this repo" or "upgrade to the latest", follow `install/INSTALL.md` (English) or `install/INSTALL.zh-CN.md` (Chinese) step by step from step 0. Reply to the Owner in the language they use.
2. **Maintain the rules**: when the Owner asks for a rule change, edit this repository and open a PR for review; after merge, rerun `install/install.sh --lang <en|zh-CN> --apply` and `install/verify.sh`.

## Read first
1. `README.md`: structure and file map.
2. `install/INSTALL.md`: installation steps and hard limits.
3. `oak/OAK.md` when you need to understand the rules.

## Hard limits during installation (summary; full list in INSTALL.md)
- Do not modify or delete any existing rules directory (for example an older OAK in `~/.config/orca-oak/`) or any bot the Owner says is in use.
- Do not edit any project repository's AGENTS.md unless the Owner explicitly says "switch <project> to V5".
- Delete nothing: pause only, and let the Owner decide about deletion.
- Do not change models, accounts, billing or permissions; do not open paid services or re-authenticate.
- Give the Owner a checklist for UI steps, then read the result back to verify.

## Maintenance rules
- Every content file exists in two languages: `X.md` (English) and `X.zh-CN.md` (Chinese). **Change both in the same PR** and keep their meaning identical.
- Each rule lives in exactly one file (see the README file map). Test new rules against the six principles in section 2 of `oak/OAK.md`.
- Update `CHANGELOG.md` and `VERSION` on every change: wording only → patch (5.0.1); rules added or removed → minor (5.1.0); roles or flow changed → major (6.0.0).
- Documentation-only changes need no pilot. Keep the user manuals (`docs/USER_MANUAL*.md`) in step with the rules.
- Never commit credentials, real business data, patient data, personal information, or machine-local records such as `LOCAL.md` or `INSTALL_LOG.md`.
