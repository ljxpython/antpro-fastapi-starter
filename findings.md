# Findings & Decisions

## Requirements
- 前后端分离项目初始化
- 前端：Ant Design Pro（基于 React + Umi + TS）
- 后端：FastAPI + Python
- 复杂度：简单（单前端 + 单后端）
- 前端包管理器：yarn
- 后端依赖管理：uv
- Python 版本：3.13
- 部署方式：仅本地开发
- 目录结构：默认（/frontend + /backend）
- 初始化产物：完整脚手架（可直接运行）
- 前端构建：接受 Ant Design Pro 默认 Umi
- 数据库：SQLite
- 禁止假数据/Mock，必须真实链路

## Research Findings
- 当前仓库根目录暂无项目骨架代码
- 需要建立 frontend/ 与 backend/ 目录并生成最小可运行结构
- 启动流程要求：明确目标/约束/成功标准，确认协作分工，并在各阶段更新 task_plan.md、findings.md、progress.md
- 启动问答提示：需确认复杂度、Python 版本、依赖管理、部署方式、目录结构与初始化产物范围
- 原则：优先复用成熟库，走最简单路径，关键结论需有证据，禁止 mock 替代真实链路
- 依赖复用要求：依赖必须为真实生产级实现，禁止复制/裁剪依赖代码，仅生成最小胶水逻辑
- 决策模型：关键结论需证据；方案需评估可行性/代价/风险/可验证性并给出推荐项
- 需要确认：Ant Design Pro 默认 Umi 构建，与 Vite 不同

## Technical Decisions
| Decision | Rationale |
|----------|-----------|
| Ant Design Pro（Umi + TS） | 用户要求 |
| FastAPI | 用户选择 A |
| 复杂度：简单 | 用户选择 A |
| 前端包管理器：yarn | 用户选择 C |
| 后端依赖管理：uv | 用户选择 A |
| Python 版本：3.13 | 用户选择 A |
| 部署方式：仅本地开发 | 用户选择 A |
| 目录结构：默认 | 用户选择 A |
| 初始化产物：完整脚手架 | 用户选择 B |
| 前端构建：Umi | 用户确认 |
| 数据库：SQLite | 用户选择 B |
| 禁止假数据/Mock | 用户要求 |

## Issues Encountered
| Issue | Resolution |
|-------|------------|
|       |            |

## Resources
- /Users/bytedance/PycharmProjects/test/plant_workflow
- /Users/bytedance/PycharmProjects/test/plant_workflow/.codex/skills/project-kickoff/references/workflow.md
- /Users/bytedance/PycharmProjects/test/plant_workflow/.codex/skills/project-kickoff/references/stack-questions.md
- /Users/bytedance/PycharmProjects/test/plant_workflow/.codex/skills/project-kickoff/references/principles.md
- /Users/bytedance/PycharmProjects/test/plant_workflow/.codex/skills/project-kickoff/references/dependency-reuse.md
- /Users/bytedance/PycharmProjects/test/plant_workflow/.codex/skills/project-kickoff/references/decision-model.md
- /Users/bytedance/PycharmProjects/test/plant_workflow/.claude/skills/project-kickoff/references/ant-design-pro.md
- /Users/bytedance/PycharmProjects/test/plant_workflow/docs/plans/2026-01-19-frontend-backend-design.md
- /Users/bytedance/PycharmProjects/test/plant_workflow/docs/plans/2026-01-19-frontend-backend-init-plan.md

## Visual/Browser Findings
- 无

---
*Update this file after every 2 view/browser/search operations*
*This prevents visual information from being lost*
