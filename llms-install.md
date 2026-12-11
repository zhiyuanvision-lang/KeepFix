# AI Refactor & Regression Guard · KeepFix — One-Click MCP Installation (`llms-install.md`)

KeepFix (`keepfix-mcp`) is a 100% local Node.js (>= 18) MCP server and regression guard for AI coding agents: it mines surviving historical bugfixes from Git history, warns coding agents (`< 60 tokens`) before they touch guarded files, and checks every `git diff` to catch deleted edge-case guards or inverted statement sequences (`[ORDER INVERTED]`) with zero comments added to your source code. **No API key, cloud account, cloning, or local build is required.**

## MCP Configuration (`cline_mcp_settings.json` / `mcp.json`)

Add the following entry under `"mcpServers"`:

```json
{
  "mcpServers": {
    "keepfix": {
      "command": "npx",
      "args": ["-y", "keepfix-mcp@latest", "mcp"],
      "disabled": false,
      "autoApprove": ["keepfix_hints", "keepfix_check", "keepfix_scan", "keepfix_open"]
    }
  }
}
```

## Optional Automatic Hooks (Claude Code / Cursor / Git `pre-commit`)

```bash
npx -y keepfix-mcp@latest install --cursor
npx -y keepfix-mcp@latest install --claude
npx -y keepfix-mcp@latest install --git-hook
```

## Verification

1. Ensure Node.js 18+ (`node -v`), `npx`, and `git` are available on the user's `PATH`.
2. Once connected over `stdio`, KeepFix exposes `keepfix_hints`, `keepfix_check`, `keepfix_seal`, `keepfix_rebind`, `keepfix_scan`, and `keepfix_open`.
