# agent-skills

个人集中维护的 Agent Skills 仓库，适用于支持 `SKILL.md` 标准的客户端，并通过 `npx skills` 在多台设备间同步。

## 仓库结构

```text
agent-skills/
├── suites/                     # 独立闭环的 Skill 套件（按领域隔离）
│   └── issue-workflow/         # 单人项目需求与交付工作流（6 个 Skill + 模板）
└── scripts/
    └── sync-refs.sh            # 将共享参考文档同步到各 Skill 的 references/
```

## 套件与技能索引

### 闭环套件（`suites/`）

| 套件 | 包含技能 | 说明 |
|---|---|---|
| [issue-workflow](suites/issue-workflow/README.md) | `issue-review`、`issue-check`、`issue-next`、`issue-small`、`issue-handoff`、`issue-resume` | 基于 GitHub Issue 的单人项目七阶段工作流与会话交接 |

### 独立技能（`skills/`）

*后续新增的通用单点 Skill 放于 `skills/<skill-name>/SKILL.md` 并在此登记。*

## 多设备命令行接入

在目标业务项目的根目录运行。使用 Node.js 22.20 或更新版本。下面用实际验证过的 `skills@1.7.1`，套件保存在 Git 或本地目录里，无需向 npm 发布本仓库。[skills CLI 安装说明](https://github.com/vercel-labs/skills)

### 从本地源码试用

```sh
# 修改为本机源码位置；此示例可在本机直接使用
suite=/Users/lai/github/agent-skills/suites/issue-workflow
npx skills@1.7.1 add "$suite" --list
npx skills@1.7.1 add "$suite" --skill '*'
```

### 多设备安装

当源码已推送到可访问的 GitHub 仓库时，将下方 OWNER 和 main 替换为实际所有者与分支。在业务项目中执行项目级安装；个人环境安装使用 `-g`。具体发现目录取决于所用客户端。

```sh
suite='https://github.com/OWNER/agent-skills/tree/main/suites/issue-workflow'

# 整个套件，安装到当前项目
npx skills@1.7.1 add "$suite" --skill '*'

# 只安装需求访谈技能到个人环境
npx skills@1.7.1 add "$suite" --skill issue-review -g

# 整个套件安装到个人环境
npx skills@1.7.1 add "$suite" --skill '*' -g
```

安装时由 CLI 识别可用客户端；出现选择菜单时按本机需要选择。安装后在客户端的技能列表中检查技能名。客户端专用快捷方式见[可选兼容说明](suites/issue-workflow/README.md#可选客户端入口)。

独立技能将来放入顶层 `skills/` 后，可用 `https://github.com/OWNER/agent-skills/tree/main/skills` 作为安装源并用 `--skill 名称` 选择。直接指定子目录可避免根目录新增技能后改变套件的发现结果。

### 更新

使用 GitHub 源安装后，按安装范围执行 `npx skills@1.7.1 update -g` 或在业务项目中执行 `npx skills@1.7.1 update -p`。本地路径安装后，源码更新时重新执行原 add 命令。更新前可用 `npx skills@1.7.1 list`（全局加 `-g`）检查安装位置。手动复制的 Issue 表单和可选快捷命令随业务项目维护。

## 维护与更新流程

小改动流程直接维护在 [issue-small/SKILL.md](suites/issue-workflow/skills/issue-small/SKILL.md)。

1. **新增独立 Skill**：在 `skills/<skill-name>/SKILL.md` 编写含 `name` 和 `description` 的 YAML 文件头，相关参考文档和脚本放进该 Skill 目录内（保证自包含），并在本页索引表登记。
2. **修改 `issue-workflow` 的共享流程文档**：直接编辑 `suites/issue-workflow/docs/` 下的源文件，然后运行同步脚本把变更分发到对应 Skill 的 `references/` 目录：
   ```bash
   ./scripts/sync-refs.sh
   ```
3. 发布前运行 `./scripts/sync-refs.sh --check`。缺失或过期的分发副本会返回非零退出码。提交共享文档时一并提交同步后的 references。
