# 七阶段与专项入口

| 阶段 | 当前记录与下一步 | 阶段产物 |
|---|---|---|
| 1 需求提出 | 用 [issue-define](../../issue-define/SKILL.md) 复述想法并访谈；可在本地开始，按用户要求建单 | 原始想法、用户场景和目标 |
| 2 需求评审 | 由 [issue-define](../../issue-define/SKILL.md) 起草带版本的范围与编号验收项，交 [issue-check-requirements](../../issue-check-requirements/SKILL.md) 在本地或 Issue 独评，再由主笔收敛并请用户确认 | 已确认范围和编号验收项 |
| 3 技术方案 | 用 [issue-design](../../issue-design/SKILL.md) 将已确认范围映射到改动、验证及交付方式 | 带版本的可评审方案草案 |
| 4 方案评审 | 用 [issue-check-design](../../issue-check-design/SKILL.md) 在本地或 Issue 独评，主笔修订并请用户确认；本地定稿按明确指令同步，同版本证据齐全后进入实现 | 评审处理记录和已确认方案版本 |
| 5 编码实现 | 用 [issue-implement](../../issue-implement/SKILL.md) 实现当前方案 | 候选改动和相关检查结果 |
| 6 测试验证 | 用 [issue-verify](../../issue-verify/SKILL.md) 逐项验收；实现缺陷回实现，方案缺陷回方案主笔，行为分歧回需求主笔，修订后复验更新后的候选 | 带候选标识的验收证据 |
| 7 交付 | 用 [issue-deliver](../../issue-deliver/SKILL.md) 执行约定的 PR、包或部署交付；生产发布先确认 | 同一候选的交付记录及实际状态 |

短路径由 [issue-small](../../issue-small/SKILL.md) 判断适用性并推进。需要移交时使用 [issue-handoff](../../issue-handoff/SKILL.md)，接手时使用 [issue-resume](../../issue-resume/SKILL.md)。
