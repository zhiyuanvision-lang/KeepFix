### Arm Automatic Hooks & Review Legitimate Rebinds

Click **Enable Auto-Interception** at the top of the KeepFix panel to wire `PreToolUse` / `Stop` hooks for **Claude Code & Cursor** plus a local **Git `pre-commit` gate** in one click:

- Before editing a guarded file, agents receive a `< 60-token` invariant reminder.
- If an agent intentionally upgrades libraries (e.g. `Date.parse` → `DateTime.fromISO`), it submits `keepfix rebind` with a causal justification for your 1-click approval in the panel.
