---
name: issue-resume
description: 从 GitHub Issue 最近一次相关交接恢复工作，核对共享 worktree 后执行约定的下一步。
---

# 接手已有交接

按 [入口约定](../issue-next/references/entry-rules.md) 读取本次提供的 Issue。

使用 [workspace 交接模板](../issue-next/references/handoff.md) 的「接手任务」。结合交接后的评论、提交和验收结果定位仍有效的交接；已完成的动作不要重做。逐仓核对分支、HEAD 和工作区改动，包括未提交文件。先检查最新提交、diff、PR 和可重复的测试证据，再判断后续评论所称的“已完成”是否成立。HEAD 不同但待办已验证完成时回填证据并结束；剩余范围或文件归属仍冲突时，只问缺失信息，保留当前分支和改动。匹配后直接执行所交下一步，限于约定范围，完成后写回验证结果。后续生产动作仍须用户确认。
