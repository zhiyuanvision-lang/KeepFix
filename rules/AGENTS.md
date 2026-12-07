# KeepFix bugfix guard rule

Historical bug fixes in this workspace may be sealed in `.keepfix/seals.jsonl`. Use MCP server `keepfix_keepfix` (`call_mcp_tool` with `ServerName: "keepfix_keepfix"`):

1. **Before refactoring or simplifying a file**: call `keepfix_hints` with the files you will touch, and treat every invariant it returns as a hard constraint, even when the guarded code looks redundant.
2. **Before reporting that you are done**: call `keepfix_check`. If a guard is `violated`, restore the deleted logic; only if your rewrite keeps the same invariant in another form, call `keepfix_rebind` with a one-sentence reason so the user can review it.
3. **After fixing a non-trivial bug**: call `keepfix_seal` with `file`, `why`, `invariant` and the minimal `guardSnippets`.
4. **When guards were reported**: call `keepfix_open`, then append one clickable pill with the URL-encoded absolute path of the repository so one click opens the guard panel in the right-hand pane:
   `[KeepFix](sidecar://keepfix/keepfix/?repo=%2Fabsolute%2Fpath%2Fto%2Frepository)`
   (At most one KeepFix pill per message.)

Never retire a guard unless the user asks for it.
