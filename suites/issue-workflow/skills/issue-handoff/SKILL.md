---
name: issue-handoff
description: 在共享工作区中盘点本方实际进度，将 GitHub Issue 和相关 worktree 移交给接收会话。
---

# 交出当前工作

先读取[共享执行约定](../issue-next/references/entry-rules.md)，定位本次要移交的 Issue。

按[工作区交接模板](../issue-next/references/handoff.md)的「交出任务」逐仓核对实际 Git 状态、改动归属、可复核的验证记录与剩余待办。在 Issue 下发布交接评论，写明仓库相对路径、允许接手的范围、分支、HEAD、暂存/未暂存/未跟踪状态及下一步；未指定接收方时填写“下一个调用 issue-resume 的会话”。仅记录进度与交接范围，不替用户提交、推送或清理。确认评论发布成功后给出评论链接，并停止编辑已交出的文件；若状态未变化且已有等价交接，直接复用原评论。
