# agent-skills

面向支持 `SKILL.md` 客户端的个人技能仓库，安装与更新需要 Node.js 22.20 或更新版本。

- [create-workspace](skills/create-workspace/SKILL.md)：为一个或多个本地 Git 仓库创建同名工作分支与 worktree，并生成可在 VS Code 或 Cursor 中打开的 `.code-workspace` 文件。
- [issue-workflow](suites/issue-workflow/README.md)：提供基于 GitHub Issue 的七阶段工作流、明确预期的小改动流程与会话交接。整套安装 11 个技能，在客户端按场景调用。

## 安装和使用 create-workspace

从 GitHub 仓库直接安装到个人环境（去掉 `-g` 则仅安装到当前项目）：

```sh
npx skills add https://github.com/lai9fox/agent-skills/tree/main/skills/create-workspace --skill create-workspace -g
```

如需从本地源码安装，在本仓库根目录执行：

```sh
npx skills add ./skills/create-workspace --skill create-workspace -g
```

调用时提供工作区名称、存放工作区的父目录和仓库列表。仓库可用名称或本地路径指定，相对路径均以调用时的当前目录为基准；各仓库可分别指定起始分支，省略时使用远端默认分支。

> 用 `$create-workspace` 在 `./workspaces` 下创建名为 `checkout` 的工作区。仓库都在 `./src` 下，`web` 从 `develop` 开始，`api` 用默认分支。

两个仓库会各自检出名为 `checkout` 的本地分支，打开 `checkout.code-workspace` 即可同时使用两个 worktree：

```text
workspaces/
└── checkout/
    ├── checkout.code-workspace
    ├── web/
    └── api/
```

## 安装 issue-workflow

在目标项目根目录从 [lai9fox/agent-skills](https://github.com/lai9fox/agent-skills) 安装；如需安装到个人环境，在 `add` 命令末尾加 `-g`。

```sh
suite='https://github.com/lai9fox/agent-skills/tree/main/suites/issue-workflow'
npx skills add "$suite" --skill '*'
npx skills list
```

如需从本地源码安装，将下列路径替换为实际源码位置：

```sh
suite=/path/to/agent-skills/suites/issue-workflow
npx skills add "$suite" --list
npx skills add "$suite" --skill '*'
```

业务项目可按需复制 GitHub Issue 表单，详见[套件说明](suites/issue-workflow/README.md)。

## 更新

通过 GitHub 源安装的技能可执行 `npx skills update -p`（项目）或 `npx skills update -g`（个人）更新；本地源码安装后，更新源码并重新执行原安装命令即可。
