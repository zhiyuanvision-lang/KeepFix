<div align="center">
  <img src="https://raw.githubusercontent.com/zhiyuanvision-lang/KeepFix/main/packages/vscode/images/icon.png" width="84" height="84" alt="KeepFix Logo" />
  <h1>AI Refactor &amp; Regression Guard · KeepFix</h1>
  <p><strong>AI代码重构防回归与Bug修复保护——守护每一处历史边缘 Bug 修复不被智能体顺手误删或颠倒顺序</strong></p>
  <p><em>Keep every bug fix alive: mine surviving Git bugfixes, warn coding agents before edits, and catch deleted or inverted guards inline</em></p>

  <p>
    <a href="https://www.zhiyuanv.com/keepfix.html"><img src="https://img.shields.io/badge/🌐_官方网站与指南-KeepFix-059669?style=for-the-badge" alt="Official Website" /></a>
    <a href="https://open-vsx.org/extension/inkmap/keepfix-vscode"><img src="https://img.shields.io/open-vsx/v/inkmap/keepfix-vscode?style=for-the-badge&label=Cursor%20%2F%20Open%20VSX&color=059669" alt="Open VSX" /></a>
    <a href="https://marketplace.visualstudio.com/items?itemName=inkmap.keepfix-vscode"><img src="https://img.shields.io/visual-studio-marketplace/v/inkmap.keepfix-vscode?style=for-the-badge&label=VS%20Code&color=0284c7" alt="VS Code Marketplace" /></a>
    <a href="https://www.npmjs.com/package/keepfix-mcp"><img src="https://img.shields.io/npm/v/keepfix-mcp?style=for-the-badge&label=npm%20MCP&color=cb3837" alt="npm keepfix-mcp" /></a>
  </p>

  <p>
    <a href="#简体中文"><strong>简体中文</strong></a> · <a href="#english"><strong>English</strong></a> · <a href="https://www.zhiyuanv.com/keepfix.html"><strong>产品主页</strong></a> · <a href="https://www.zhiyuanv.com/software.html#keepfix"><strong>Pro 终身买断</strong></a>
  </p>

  <p>
    <img src="https://www.zhiyuanv.com/gifs/demo-keepfix-zh.gif" width="880" alt="AI代码重构防回归与Bug修复保护 · KeepFix — 挖掘历史修复、拦截 AI 误删与顺序颠倒、重构自愈演示" />
  </p>
</div>

---

<a id="简体中文"></a>

## 为什么 AI 时代的代码重构急需 KeepFix？

用 **Cursor、Claude Code、Codex、DeepSeek Harness、Google Antigravity** 重构代码或开发新功能时，智能体只看当前局部上下文，极易把几周前专门修复线上边缘故障的几行关键防御代码（如 **iOS Safari 日期解析 `NaN`**、**金额元转分浮点舍入**、**并发先释放锁再唤醒等待队列**）当成“多余逻辑”顺手清理或颠倒顺序，导致老 Bug 反复复活。

**KeepFix** 为历史修复建立抗漂移护栏并存入 `.keepfix/seals.jsonl`（**业务源码零注释污染、100% 纯本机运行不传代码**）：

## 功能与核心优势

- **冷启动一键挖掘历史修复**：无需手工编写规则，自动扫描 Git 提交正文与补丁注释，按 4 维置信度筛出存活至今的关键 `fix:` 提交，支持 15 秒纯内存交互式消防演习。
- **改前轻量提醒（`< 60 Tokens`）**：Agent 读取或通过 Shell 触碰受保护文件前自动注入一句话不变量提醒，同时实时阻断直接编辑或 `rm` / `sed` 篡改 `.keepfix/seals.jsonl`。
- **编辑器红波浪线 + Stop Hook 双重秒级拦截**：关键防御代码被误删，或**两行代码都在但执行先后顺序被颠倒（`[ORDER INVERTED]`）**时，编辑器当场标出原生红色 Diagnostics 波浪线、函数顶部切斯特顿之栏 CodeLens 与一键恢复 Quick Fix，并在 Agent 结束回合前自动拦截打回返工。
- **日常重构零误报自愈**：跨目录文件重命名、行号大幅平移、Prettier / Black / rustfmt / gofmt 格式化以及同文件 2 跳辅助函数抽离均自动静默跟进；同时以字节级掩码隔离注释、日志字符串与未调用兄弟函数的同名伪匹配。
- **合法等价改写一键重绑（`rebind`）**：架构升级换库时，Agent 提交新锚点与因果证明（内置防单变量名欺骗校验），由人类在面板一键确认更新指纹。

支持 TypeScript / JavaScript、Python、Rust、Go、C / C++，以及 Shell、SQL、YAML 等通用文本文件。

## 安装

一键接入 Cursor、Claude Code、DeepSeek Harness 或 Git `pre-commit`：

```bash
npx -y keepfix-mcp@latest install --cursor
npx -y keepfix-mcp@latest install --claude
dsh plugin --profile web add dsh-keepfix
```

| 所在平台 | 安装与启用方式 |
| :--- | :--- |
| **VS Code / Cursor / Windsurf / TRAE** | 扩展市场搜索 **`KeepFix`** 安装（`inkmap.keepfix-vscode`），或从 GitHub Releases 下载 `.vsix` |
| **Claude Code（完整本地钩子 + MCP + 面板）** | `npx -y keepfix-mcp@latest install --claude` |
| **Claude 官方插件目录（纯声明技能）** | `/plugin marketplace add zhiyuanvision-lang/KeepFix` |
| **OpenAI Codex / ChatGPT** | `codex plugin marketplace add zhiyuanvision-lang/KeepFix` 或在 `chatgpt.com/plugins` 上传 Release 中的 `keepfix-chatgpt-plugin.zip` |
| **Google Antigravity** | 解压 GitHub Release 中的 `keepfix-antigravity-<版本>.zip` 并运行 `node install.mjs` |
| **DeepSeek Harness** | `dsh plugin --profile web add dsh-keepfix`（工具栏实时显示破损告警角标） |
| **Git `pre-commit` 本地门禁** | `npx -y keepfix-mcp@latest install --git-hook` |

## 示例：拦截 AI 误删与语句顺序颠倒

扫描老项目历史修复、手动锁定一条多语句时序不变量，并对当前 `git diff` 执行毫秒级核对：

```bash
npx -y keepfix-mcp@latest scan
npx -y keepfix-mcp@latest seal --file src/sync/lock.rs --symbol release_permit --why "持锁唤醒等待队列会导致立即争抢死锁" --invariant "必须先 drop(permit) 再调用 q.notify_waiters()" --snippet "drop(permit)" --snippet "q.notify_waiters()"
npx -y keepfix-mcp@latest check
```

### 团队 Git `pre-commit` / Lefthook 一键门禁

```yaml
pre-commit:
  commands:
    keepfix:
      run: npx -y keepfix-mcp@latest check
```

或一条命令安装原生钩子：`npx -y keepfix-mcp@latest install --git-hook`

## 诚实边界

- 默认钩子做毫秒级纯静态核对（绝不在后台静默执行任意外部 Shell 命令）；声明了 `verifyCmd` 的护栏可在面板点击「运行验证」或通过 `keepfix check --verify` 显式执行回归测试。
- 已隔离注释、字符串、日志字面量、顶部 `import` 与未调用兄弟函数的伪匹配；但若**同一个函数体内部**原本就有两处完全相同的表达式，仅删掉其中一处仍可能被另一处满足。
- 100% 本机运行，绝不上传任何源码或 Git 历史。

免登录免费试用 7 天，之后 KeepFix Pro 一次买断 ¥29.9 / \$15（不限设备数，无订阅续费）。

---

<a id="english"></a>

## English Guide — AI Refactor &amp; Regression Guard · KeepFix

<p align="center">
  <img src="https://www.zhiyuanv.com/gifs/demo-keepfix-en.gif" width="880" alt="AI Refactor & Regression Guard · KeepFix — Mine Git bugfixes, catch deleted or inverted guards inline, survive refactors with 0 false alarms" />
</p>

AI coding agents only see local context. Weeks after you fixed an iOS Safari date bug, an IEEE-754 rounding glitch, or a lock-release ordering race, an agent happily "cleans up" those odd-looking lines during a refactor — resurrecting the production bug.

**KeepFix** pins load-bearing historical bugfixes in `.keepfix/seals.jsonl` with **zero comments added to your source code** and **100% local execution**:

## Features

- **Cold-Start Git Archaeology**: Scan Git commit bodies and diff comments in one click to surface surviving high-confidence `fix:` commits — plus a 15-second in-memory Fire Drill sandbox.
- **Pre-Edit Context Injection (`< 60 tokens`)**: Warn agents right before they edit or run shell commands against guarded files, while blocking direct edits or shell tampering (`rm` / `sed`) on `.keepfix/seals.jsonl`.
- **Inline IDE Squiggles + Stop-Hook Interception**: Deleted fixes or **inverted multi-statement sequences (`[ORDER INVERTED]`)** immediately light up native red IDE Diagnostics, Chesterton's Fence CodeLens, Quick Fix restore prompts, and Claude/Cursor `Stop` hooks with the original bug story.
- **Zero-False-Alarm Refactor Survival**: File renames across directories, 50-line shifts, Prettier/Black/rustfmt/gofmt formatting, and 2-hop same-file helper extractions pass silently — while byte-level masking prevents comments, log strings, or uncalled sibling functions from spoofing a match.
- **1-Click Equivalent Rebind**: When migrating libraries legitimately, the agent submits `keepfix rebind` with a causal justification (screened against 1-token spoofing) for your 1-click approval.

## Install

```bash
npx -y keepfix-mcp@latest install --cursor
npx -y keepfix-mcp@latest install --claude
dsh plugin --profile web add dsh-keepfix
```

## Example: Catching Deleted &amp; Inverted Fixes

```bash
npx -y keepfix-mcp@latest scan
npx -y keepfix-mcp@latest check
```

### Team Git `pre-commit` & Lefthook Gate

```yaml
pre-commit:
  commands:
    keepfix:
      run: npx -y keepfix-mcp@latest check
```

Or install the native `.husky` / Git hook in one line: `npx -y keepfix-mcp@latest install --git-hook`

## Honest limits

- Background hooks perform fast static invariant checks and never execute arbitrary shell commands silently; run declared `verifyCmd` regression tests explicitly from the panel or via `keepfix check --verify`.
- Byte-level masking isolates strings, comments, imports, and uncalled sibling methods, though an identical duplicate expression *inside the exact same function body* can still mask a partial deletion.
- Runs 100% locally; zero source code is uploaded.

7-day free trial, then KeepFix Pro: one-time ¥29.9 / \$15, unlimited devices. https://zhiyuanv.com/keepfix.html
