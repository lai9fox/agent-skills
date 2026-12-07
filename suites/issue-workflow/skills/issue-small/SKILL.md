---
name: issue-small
description: 复现预期明确的局部问题，完成小改动、复测并按 GitHub Issue 约定交付。
---

# 处理小改动

先读取[共享执行约定](../issue-next/references/entry-rules.md)。

先复现当前表现，明确预期表现、触发条件和可判定的验收方法；界面调整可用相同条件下的前后对照。无法复现时先停止，补充排查证据或向用户核实条件，不凭猜测改动。若预期需要产品决策或影响面超出局部，转交[梳理需求](../issue-define/SKILL.md)；若预期明确但改动涉及权限模型、数据结构、接口契约或跨模块架构，转交[编写或修订方案](../issue-design/SKILL.md)走方案与独评流程。

若任务已有已验证的中间进展，沿用已有证据而不重做。随后按[实现验收项](../issue-implement/SKILL.md)完成最小改动，按[验证候选版本](../issue-verify/SKILL.md)沿原复现路径复测并记录根因、证据及未验证项，最后按[交付候选版本](../issue-deliver/SKILL.md)到达约定终点。
