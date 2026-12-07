---
name: issue-handoff
description: 在共享 workspace 中盘点本方实际进度，将 GitHub Issue 和相关 worktree 移交给接收会话。
---

# 交出当前工作

按 [入口约定](../issue-next/references/entry-rules.md) 读取本次提供的 Issue。

使用 [workspace 交接模板](../issue-next/references/handoff.md) 的「交出任务」。逐仓检查实际 Git 状态、改动归属、可核实的验证记录和待办。在 Issue 下发布交接评论，注明仓库相对路径、允许接手的范围、分支、HEAD、暂存/未暂存/未跟踪及下一步。接收方未指定时写“下一个调用 issue-resume 的会话”。仅记录进度和交接范围，不替用户提交、推送或清理。成功后给出评论链接并停止编辑已交出的文件。若状态未变且已有相同交接，复用原评论。
