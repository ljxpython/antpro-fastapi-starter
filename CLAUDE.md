# 架构概览

本项目是前后端分离的最小可运行样板：
- 前端：Ant Design Pro（Umi 4 + TS）
- 后端：FastAPI + SQLite（标准库 sqlite3）
- 真实链路：前端通过 `/api/*` 代理到后端，无 mock 数据

## 目录结构（关键）

```
plant_workflow/
├── Makefile                         # 开发命令入口（启动/停止/日志）
├── frontend/                         # 前端应用（Umi 4）
│   ├── config/
│   │   ├── config.ts                 # Umi 主配置（proxy、mock 开关、插件）
│   │   └── proxy.ts                  # 本地 /api 代理到后端
│   ├── src/
│   │   ├── pages/
│   │   │   └── items/
│   │   │       └── index.tsx          # 物品列表页，调用真实后端
│   │   ├── services/
│   │   │   └── items.ts               # /api/items 请求封装
│   │   └── locales/
│   │       └── zh-CN/menu.ts          # 菜单文案（含 items）
│   └── .yarnrc.yml                    # Yarn 配置（node-modules linker）
├── backend/                          # 后端应用（FastAPI + SQLite）
│   ├── pyproject.toml                # uv 依赖与虚拟环境配置
│   └── app/
│       ├── main.py                   # FastAPI 入口与健康检查
│       ├── db.py                     # SQLite 连接与初始化
│       ├── schemas.py                # 请求/响应模型
│       └── routers/
│           └── items.py              # /api/items 接口
├── docs/
│   └── plans/                        # 设计与执行计划
├── logs/                             # 运行日志（Makefile 自动生成）
├── task_plan.md                      # 任务计划（阶段状态）
├── findings.md                       # 需求与决策记录
└── progress.md                       # 进度与验证记录
```

## 模块职责与边界

- `frontend/` 仅负责 UI 与 API 调用：
  - 所有数据必须走 `/api/*`，不允许 mock 数据。
  - `config/proxy.ts` 控制本地代理边界，避免前端直接连后端域名。
- `backend/` 仅负责 API 与数据持久化：
  - `db.py` 负责创建与打开 SQLite，避免在路由中散落连接逻辑。
  - `routers/items.py` 只处理 items 资源，路由前缀固定为 `/api`。

## 依赖关系

- 前端依赖后端：`/api` 代理到 `http://127.0.0.1:8001`
- 后端不依赖前端：可独立启动与测试

## 关键架构决策

- 禁止 mock：删除 mock 目录并在 Umi 配置中关闭 mock。
- SQLite 真实存储：所有列表与创建操作直连数据库。
- 使用最小页面与服务层：保证链路清晰、易验证。

## 变更日志

- 2026-01-19：初始化前后端骨架，新增真实 /api/items 链路，移除 mock。
- 2026-01-19：新增 Makefile 统一启动/停止/日志命令。
