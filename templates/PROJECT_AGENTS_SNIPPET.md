# 项目切换到 OAK V5 时加进项目 AGENTS.md 的段落

只有 Raymond 明确说“<项目> 切换到 V5”时才使用。切换前，项目要先有 `AUTHORITY.md`，档位也要定好。项目原有的业务和资金规则全部保留。下面这段替换掉原来指向 `~/.config/orca-oak/` 的 OAK V3/V4 引用：

```markdown
## OAK V5
- 本项目使用 OAK V5。开工先读 `~/.config/oak-v5/oak/OAK.md`，再读本文件、`AUTHORITY.md` 和当前状态。
- 项目档位：<轻量 / 标准 / 高风险>。高风险档另读 `~/.config/oak-v5/oak/MONEY_SAFETY.md`。
- 工程由 Engineering Lead 负责（Codex），独立验证由 QA Lead 负责（Claude Code）。
- 授权以本项目 `AUTHORITY.md` 为准；拿不准按 C 类处理。
- 本项目已有的业务、资金和隐私规则继续有效；与 OAK V5 冲突时，取更严的一方。
```
