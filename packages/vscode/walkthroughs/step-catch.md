### Catch Deleted Fixes & Order Inversions Inline (0 Refactor False Alarms)

Whenever an AI coding agent deletes a guarded edge-case fix or inverts multi-statement execution order (`[ORDER INVERTED]`), KeepFix highlights the exact function with a **red IDE Diagnostic squiggle**, a **Chesterton's Fence CodeLens** showing the original bug story, and a `💡 Quick Fix` to copy an AI restore prompt.

File renames across folders, line shifts, Prettier/Black/rustfmt formatting, and 2-hop helper extractions pass silently with **0 false alarms**.
