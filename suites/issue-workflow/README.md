# 基于 GitHub Issue 的工作流

按[仓库安装说明](../../README.md)整套安装。客户端会发现 11 个独立入口，按本次要完成的动作选用即可。

| 技能 | 适用场景 |
|---|---|
| [issue-define](skills/issue-define/SKILL.md) | 从想法或已有 Issue 访谈、起草带版本的需求，处理独评反馈并按要求建单 |
| [issue-check-requirements](skills/issue-check-requirements/SKILL.md) | 在新会话独立评审本地或 Issue 中的需求草案 |
| [issue-design](skills/issue-design/SKILL.md) | 为已确认需求编写或修订技术方案，并按指令同步定稿 |
| [issue-check-design](skills/issue-check-design/SKILL.md) | 在新会话对照实际代码和验收项独立评审方案 |
| [issue-implement](skills/issue-implement/SKILL.md) | 按已确认方案或小改动范围实现验收项，记录改动与检查结果 |
| [issue-verify](skills/issue-verify/SKILL.md) | 逐项验收指定候选版本，报告通过、失败与未验证项 |
| [issue-deliver](skills/issue-deliver/SKILL.md) | 将已验证候选交付为可合并 PR、包或部署，核对生产授权并回填结果 |
| [issue-small](skills/issue-small/SKILL.md) | 复现并处理预期明确的局部小改动，按约定复测与交付 |
| [issue-handoff](skills/issue-handoff/SKILL.md) | 盘点共享工作区实际进度并移交给下一会话 |
| [issue-resume](skills/issue-resume/SKILL.md) | 核实交接后的代码与工作区状态，继续执行剩余约定任务 |
| [issue-next](skills/issue-next/SKILL.md) | 根据已有证据路由到对应专项技能，连续推进 Issue 至下一个确认、独评或交付点 |

例如，可用 `$issue-define` 从一句话想法开始访谈，决定建单时再指定仓库；已有 Issue 时，用 `$issue-verify <Issue 链接>` 单独验收候选，或用 `$issue-next <Issue 链接>` 连续推进。完整流程在需求与方案两处独评后分别由用户确认；涉及生产发布（含对外发包与线上部署）时再核实对应目标与候选。各项目沿用自身的技术栈、验证命令和交付方式。

需求与技术方案均支持先在本地完成。例如用 `$issue-design` 在本地起草，将带版本的方案和已确认验收项交给新会话的 `$issue-check-design` 评审，再由主笔处理意见并记录你的确认。仅在你明确要求“把这版同步到目标 Issue”后，主笔才回填定稿、独评结论和确认记录；随后调用 `$issue-next` 即可沿用该版本的证据继续推进。

[共享执行约定](skills/issue-next/references/entry-rules.md)、[七阶段路由](skills/issue-next/references/stages.md)和[工作区交接模板](skills/issue-next/references/handoff.md)随 `issue-next` 安装，其余入口通过同级目录读取；修改共享规则只需编辑这一份。

## 可选项目模板

将 [Issue 表单](project-templates/.github/ISSUE_TEMPLATE/) 合入业务仓库的 `.github/ISSUE_TEMPLATE/` 并提交到默认分支，即可在 GitHub 直接新建需求或小改动。
