### 一键挂载自动拦截钩子与确认合法重绑

点击 KeepFix 面板顶部的 **「一键开启自动拦截」**，即可一键配置 **Claude Code / Cursor** 的 `PreToolUse` 与 `Stop` 钩子及 **Git `pre-commit`** 本地门禁：

- 智能体修改受保护文件前自动收到 `< 60 Tokens` 的不变量提醒；
- 架构升级换库时，智能体通过 `keepfix rebind` 提交新锚点与因果说明，你在面板中一键确认即可平滑更新指纹。
