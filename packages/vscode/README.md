# AI代码重构防回归与Bug修复保护 · KeepFix (AI Refactor & Regression Guard)

**[English Guide ↓](#english-guide) · [🌐 官方网站与文档](https://www.zhiyuanv.com/keepfix.html) · [📦 GitHub Releases](https://github.com/zhiyuanvision-lang/KeepFix/releases)**

**AI 智能体重构代码时只看局部上下文，极易把几周前专门修线上边缘故障的几行救命代码当成“冗余逻辑”顺手删掉。**  
**KeepFix** 专为 AI 编程（Cursor / VS Code / Claude Code / Codex / Antigravity / DeepSeek Harness）打造：自动从 Git 历史挖掘存活至今的关键 Bug 修复存入 `.keepfix/seals.jsonl`（**业务源码零注释污染**），改前自动提醒、误删或**语句顺序颠倒**时直接在编辑器标出**原生红波浪线 + Quick Fix 恢复提示词**并阻断回退；日常文件改名、行号平移与格式化 **0 误报**。

![AI代码重构防回归与Bug修复保护 · KeepFix 演示](https://www.zhiyuanv.com/gifs/demo-keepfix-zh.gif)

---

## ⚡ 核心能力

- **冷启动历史裸奔体检 + 15 秒消防演习**：一键扫描 Git 提交正文与补丁注释挖出高危历史修复；内置零磁盘改动的 15 秒交互式演习沙盒。
- **编辑器原生在场感知**：破损代码行直接显示红色 Diagnostics 波浪线、灯泡 Quick Fix 一键复制 AI 恢复提示词、函数头部切斯特顿之栏 CodeLens 与状态栏实时守护计数。
- **深层语义与防欺骗核对**：不仅抓误删，还能捕获多语句时序颠倒（`[ORDER INVERTED]`），并以字节级掩码隔离注释、字符串与兄弟函数同名干扰。
- **重构零误报 + 合法改写一键重绑**：跨目录重命名、Prettier/Black/rustfmt 格式化与同文件抽子函数自动静默跟进；换库改写可通过 `rebind` 在面板一键确认。

## 🚀 30 秒快速开始

1. 点击编辑器底部状态栏 **`KeepFix`** 或源代码管理栏顶部的 **盾牌图标（`打开 KeepFix 护栏面板`）**，即可体验 15 秒消防演习或一键守护 Git 历史修复。
2. 在面板顶部点击 **「一键开启自动拦截」**（或运行下方命令），同步挂载 Claude Code / Cursor 钩子与 Git `pre-commit` 门禁：

```bash
npx -y keepfix-mcp@latest install --cursor
npx -y keepfix-mcp@latest install --claude
```

7 天免登录免费试用，之后 KeepFix Pro 终身一次买断 ¥29.9 / $15（多端通用，100% 本机运行不传源码）。

---

<a id="english-guide"></a>

## English Guide — AI Refactor & Regression Guard · KeepFix

**Stop AI coding agents from accidentally deleting load-bearing historical bugfixes during refactors.**

![AI Refactor & Regression Guard · KeepFix Demo](https://www.zhiyuanv.com/gifs/demo-keepfix-en.gif)

- **Mine Git Bugfixes in 1 Click**: Automatically discover surviving high-confidence `fix:` commits from Git history with zero comments added to your source files.
- **Inline IDE Diagnostics & Stop Hooks**: Deleted fixes or inverted statement sequences (`[ORDER INVERTED]`) light up native red squiggles, Chesterton's Fence CodeLens, Quick Fix restore prompts, and Claude/Cursor hooks.
- **0 False Alarms on Daily Refactors**: Survives cross-folder file renames, line shifts, Prettier/Black/rustfmt formatting, and 2-hop helper extractions — 100% locally.
