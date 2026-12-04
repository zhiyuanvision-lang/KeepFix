# KeepFix

KeepFix guards historical bug fixes so AI coding agents do not accidentally delete load-bearing edge-case guards during refactors.

This directory is the pure declarative Skill package for the Claude Official Plugin Directory (manifest, icon, and `SKILL.md`).

## Full Local Setup (MCP Server, Hooks & Guard Panel)

To enable the local KeepFix `stdio` MCP server (`keepfix_hints`, `keepfix_check`, `keepfix_seal`, `keepfix_rebind`, `keepfix_scan`, `keepfix_open`), automatic `PreToolUse` / `Stop` hooks, and the interactive guard review panel in Claude Code, run:

```bash
npx -y keepfix-mcp@latest install --claude
```
