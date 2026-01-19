# Task Plan: 前后端分离项目初始化

## Goal
创建一个前后端分离的最小可运行项目：前端 Ant Design Pro（Umi + TS），后端 FastAPI + SQLite，并提供基本启动方式与示例接口/页面，禁止假数据。

## Current Phase
Phase 5

## Phases

### Phase 1: Requirements & Discovery
- [x] Understand user intent
- [x] Identify constraints and requirements
- [x] Document findings in findings.md
- **Status:** complete

### Phase 2: Planning & Structure
- [x] Define technical approach
- [x] Create project structure
- [x] Document decisions with rationale
- **Status:** complete

### Phase 3: Implementation
- [x] Create frontend skeleton (Ant Design Pro + Umi + TS)
- [x] Create backend skeleton (FastAPI + SQLite)
- [x] Add minimal API and FE request example (real DB)
- **Status:** complete

### Phase 4: Testing & Verification
- [x] Verify basic run instructions
- [x] Document test results in progress.md
- **Status:** complete

### Phase 5: Delivery
- [ ] Review outputs
- [ ] Deliver to user
- **Status:** in_progress

## Key Questions
1. 前端包管理器：npm / pnpm / yarn？
2. 后端依赖管理：uv / poetry / pip + venv？
3. Ant Design Pro 默认 Umi，是否接受替换 Vite？（已接受）
4. 是否需要数据库与基础模型？（已选 SQLite，且禁止假数据）
5. 端口与跨域策略（默认 5173/8000 + CORS）是否接受？

## Decisions Made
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

## Errors Encountered
| Error | Attempt | Resolution |
|-------|---------|------------|
| `frontend` 执行 `yarn` 失败：Umi 解析 `config/config.ts` 报错（ERR_VM_MODULE_LINK_FAILURE），详见 `frontend/node_modules/.cache/logger/umi.log` | 1 | 已通过 `yarn config set nodeLinker node-modules` 解决 |
| `pro create --help` 触发交互并报错（ERR_USE_AFTER_CLOSE），疑似非 TTY 环境导致 inquirer 退出 | 2 | 已改用 `pro --help` 获取非交互选项 |

## Notes
- Update phase status as you progress: pending → in_progress → complete
- Re-read this plan before major decisions
- Log ALL errors
