# issue-workflow：单人项目 AI 工作流套件

六个可单独安装的技能覆盖需求访谈、独立评审、实现、小改动和工作区交接。需求主笔、评审者和实现者都是任务角色。可以全程使用同一款 Agent，独立评审时开新会话，也可以按任务切换 Agent。

## 技能列表与调用入口

| 技能 | 用途 |
|---|---|
| [issue-review](skills/issue-review/SKILL.md) | 从一句想法、当前对话或已有 Issue 主持需求访谈，整理范围并按需建单 |
| [issue-check](skills/issue-check/SKILL.md) | 在独立会话复核待评的需求草案或技术方案，提交反例和修订建议 |
| [issue-next](skills/issue-next/SKILL.md) | 根据 Issue 的确认与交付记录，确定并执行七阶段流程的下一步 |
| [issue-small](skills/issue-small/SKILL.md) | 从复现到验证处理预期明确的小改动、Bug 或样式调整 |
| [issue-handoff](skills/issue-handoff/SKILL.md) | 盘点共享 workspace 实际进度，发交接评论并移交下一位 AI |
| [issue-resume](skills/issue-resume/SKILL.md) | 读取最近有效交接、核对 worktree 状态并继续执行下一步 |

## 安装与首次配置

### 1. 安装到项目或个人环境

按[仓库安装说明](../../README.md)执行本地或 GitHub 源命令。安装程序只分发选中的技能目录及其中的 references。每个技能均可单装。

### 2. 为业务项目添加 Issue 模板（按项目可选）

将本套件的 `project-templates/.github/ISSUE_TEMPLATE/` 复制到目标业务仓库的 `.github/ISSUE_TEMPLATE/` 并提交到默认分支后，即可在 GitHub 的 **Issues → New issue** 中选用「新需求」或「小改动调整」表单。

### 3. 按任务配置工具权限

本地访谈可直接开始。需要读写 Issue 时，使用当前环境已授权的 GitHub 接口；编码、验证和交接时再使用相应的 workspace、Git 和测试工具。

## 使用说明与决策约定

- **调用方式**：
  - `issue-review` 可不带链接直接输入一句想法开始本地访谈（例如“使用 issue-review，帮我梳理按月份导出账单的需求”），聊完需要建单时直接说“把当前草案建到 OWNER/REPO”。
  - 其余 5 个命令传入目标 Issue 完整链接即可驱动对应阶段。
- **决策与产物归属**：
  - Issue 正文保留原始想法与最新定稿；访谈、评审、确认、交接记录写在评论中，由当前主笔合并结论。
  - 新功能在 **需求定稿、技术方案通过、正式发布** 三处明确人工确认。
  - 进入实现时按任务建立 workspace 与 worktree，需要交接时让接收会话打开相应 workspace；分仓时选一个主 Issue，各仓 PR 均引用其完整链接。
- **参考文档源文件（`docs/`）**：
  - [入口约定](docs/entry-rules.md)
  - [七阶段提示词](docs/stages.md)
  - [Workspace 交接模板](docs/handoff.md)

> **维护提示**：小改动流程直接维护在 [issue-small 的技能说明](skills/issue-small/SKILL.md)。所有共享流程文档以 `docs/` 为唯一编辑源。修改 `docs/` 后，请在仓库根目录执行 `./scripts/sync-refs.sh`，将更新同步到各 Skill 的 `references/` 目录中。


## 可选客户端入口

优先使用所在客户端的技能选择器或按名称调用。熟悉的快捷方式仍可使用，例如 Codex 的 `$issue-review` 和 Antigravity 的 `/issue-review`。

- Gemini CLI 用户如需固定斜杠命令，可将 [可选命令模板](project-templates/.gemini/commands/) 中对应已装技能的 TOML 合入项目的 `.gemini/commands/`，再运行 `/commands reload`。也可装在个人命令目录。[Gemini CLI 自定义命令](https://geminicli.com/docs/cli/custom-commands/)
- Antigravity App 全局安装后若找不到技能，可将安装目录的绝对路径加入个人 `~/.gemini/config/skills.json` 的 `entries`，保留已有条目。skills CLI 1.7.1 的 antigravity 全局目录为 `~/.gemini/antigravity/skills/`。[发现规则](https://antigravity.google/docs/customization-discovery)
