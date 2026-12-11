# Changelog

## 0.1.4 (2026-12-11)

- New store title "AI Refactor & Regression Guard · KeepFix", with a description and search keywords picked by what people type in each store.
- Refreshed demo GIFs and social preview.

## 0.1.3

- Errors for bad input are readable, empty actions say what happened, and the panel meets WCAG contrast.
- Store listings now share one source (`listing.json`): the title "AI Refactor & Bugfix Guard · KeepFix", core capabilities, and the same search keywords on every host.
- Entry points are easier to find in DeepSeek Harness, Antigravity and Cursor.

## 0.1.2

- The agent tools that look up, check, seal and rebind guards now also work in a folder without Git; a check there compares every guard with the current files.
- Replies are never empty: they say which folder and ledger were read, what was stored after a seal or rebind, and what to do when something is missing.
- A check with an unknown base ref, or in a repository without commits, no longer reports guards as intact without looking at them.

## 0.1.1

- New store title and description: "AI Refactor & Bugfix Guard · KeepFix", with search keywords to match.
- Added demo GIFs, a social preview and a 3-step walkthrough.

## 0.1.0

First release.

- Seal historical bug fixes in `.keepfix/seals.jsonl`: the guard survives line shifts, Prettier/Black/rustfmt/gofmt reformatting and file renames (also renames that are already committed, and plain `mv`).
- `keepfix check` compares the current `git diff` with every guard and reports deleted guards with the original reason, the missing code and the diff.
- Agents get a short warning before they edit a guarded file, and can `rebind` a guard after an equivalent rewrite for you to confirm or reject in the panel.
- Scan Git history for surviving `fix:` commits and turn them into guard candidates.
- Claude Code, Cursor, VS Code, Antigravity and DeepSeek Harness; MCP server `keepfix-mcp`.
