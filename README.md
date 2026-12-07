# agent-skills

面向支持 `SKILL.md` 客户端的个人技能仓库。[issue-workflow](suites/issue-workflow/README.md) 提供基于 GitHub Issue 的七阶段工作流、明确预期的小改动流程与会话交接。11 个技能整套安装，在客户端分别选择。

## 安装 issue-workflow

在目标项目根目录使用 Node.js 22.20 或更新版本，从维护仓库 [lai9fox/agent-skills](https://github.com/lai9fox/agent-skills) 安装。个人环境安装可在 `add` 命令末尾加 `-g`。

```sh
suite='https://github.com/lai9fox/agent-skills/tree/main/suites/issue-workflow'
npx skills add "$suite" --skill '*'
npx skills list
```

如需从本地源码安装，将下列路径替换为实际源码位置。

```sh
suite=/path/to/agent-skills/suites/issue-workflow
npx skills add "$suite" --list
npx skills add "$suite" --skill '*'
```

GitHub 源安装后可执行 `npx skills update -p`（项目）或 `npx skills update -g`（个人）。本地源更新后重新执行原安装命令。业务项目可按需复制 GitHub Issue 表单，见[套件说明](suites/issue-workflow/README.md)。
