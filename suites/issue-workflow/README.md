# 基于 GitHub Issue 的工作流

按[仓库安装说明](../../README.md)整套安装。客户端会发现 11 个独立入口，按本次想完成的动作选择。

| 技能 | 适用场景 |
|---|---|
| [issue-define](skills/issue-define/SKILL.md) | 从一句想法或已有 Issue 访谈、起草需求，接收独评反馈并修订 |
| [issue-check-requirements](skills/issue-check-requirements/SKILL.md) | 在新会话独立评审需求草案 |
| [issue-design](skills/issue-design/SKILL.md) | 为已确认范围编写或修订技术方案 |
| [issue-check-design](skills/issue-check-design/SKILL.md) | 在新会话对照实际代码和验收项评审方案 |
| [issue-implement](skills/issue-implement/SKILL.md) | 实现约定行为，记录改动与相关检查 |
| [issue-verify](skills/issue-verify/SKILL.md) | 验收指定候选，报告通过、失败和未验证项 |
| [issue-deliver](skills/issue-deliver/SKILL.md) | 交付可合并 PR、包或部署，记录实际结果 |
| [issue-small](skills/issue-small/SKILL.md) | 复现并处理可直接判断预期的小改动 |
| [issue-handoff](skills/issue-handoff/SKILL.md) | 盘点工作区并交给下一会话 |
| [issue-resume](skills/issue-resume/SKILL.md) | 核实交接后的状态，执行剩余约定任务 |
| [issue-next](skills/issue-next/SKILL.md) | 根据记录选择专项能力，继续推进 Issue |

例如，使用 `$issue-define` 描述想法，决定建单时再指定仓库。已有 Issue 时，使用 `$issue-verify <Issue 链接>` 只验证候选；使用 `$issue-next <Issue 链接>` 连续推进。完整流程在需求和方案两处独评后分别确认；涉及生产发布时再确认对应候选及目标。各项目沿用自己的技术栈、验证命令和交付方式。

技术方案也可以先在本地完成。用 `$issue-design` 起草，将带版本的方案和已确认验收项交给新会话的 `$issue-check-design`，再由主笔处理意见并记录你的确认。明确说“把这版同步到目标 Issue”后，主笔才回填定稿、独评结论和确认记录。随后调用 `$issue-next` 即可沿用该版本的证据继续推进。

[共享执行约定](skills/issue-next/references/entry-rules.md)、[七阶段路由](skills/issue-next/references/stages.md)和[工作区交接模板](skills/issue-next/references/handoff.md)随 issue-next 安装，其余入口通过同级目录读取。修改共享规则只需编辑这一份。

## 可选项目模板

将 [Issue 表单](project-templates/.github/ISSUE_TEMPLATE/) 合入业务仓库的 `.github/ISSUE_TEMPLATE/` 并提交到默认分支，可从 GitHub 新建需求或小改动。
