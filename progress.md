# Progress Log

## 2026-01-19
- 初始化规划文件：task_plan.md、findings.md、progress.md
- 已确认技术栈：React + Vite + TS；FastAPI
- 确认复杂度：简单
- 前端包管理器：yarn
- 后端依赖管理：uv
- Python 版本：3.13
- 部署方式：仅本地开发
- 目录结构：默认（/frontend + /backend）
- 初始化产物：完整脚手架
- 前端调整：Ant Design Pro（默认 Umi）
- 确认：接受 Ant Design Pro 默认 Umi
- 数据库：SQLite
- 禁止假数据/Mock
- 环境检查：node v25.1.0 / npm 11.7.0 / yarn 3.5.1 / uv 0.6.10
- 生成设计文档：docs/plans/2026-01-19-frontend-backend-design.md
- 生成实现计划：docs/plans/2026-01-19-frontend-backend-init-plan.md
- 已安装 pro-cli，并以非交互模式创建 `frontend`（template=simple）
- `frontend` 执行 `yarn` 失败：Umi 解析 `config/config.ts` 报错（ERR_VM_MODULE_LINK_FAILURE），已通过 `yarn config set nodeLinker node-modules` 修复
- 已验证 `yarn start` 可启动（输出 Local http://localhost:8000，mako build 成功）
- 后端初始化完成：`uv init` + `uv add fastapi uvicorn`
- 已创建 FastAPI + SQLite 最小实现（`backend/app/*`）
- 已验证后端可启动（Uvicorn 监听 http://127.0.0.1:8001）
- 已配置前端代理：`/api` -> `http://127.0.0.1:8001`
- 已关闭并移除 mock（前端不再使用 mock 数据）
- 已新增 Items 页面与真实请求（GET/POST `/api/items`）
- 后端接口验证通过：/api/health 200；/api/items GET/POST 200/201
- 前端再次启动验证通过（mako build 成功）
- 新增 CLAUDE.md 架构说明
- 修复后端根路径访问 404：新增 `/` 重定向到前端与 `/favicon.ico` 204 响应
- 修复前端空白页：去除登录态强制跳转与外部 baseURL，统一走本地 `/api` 代理
- 前端资源 404 修复：关闭 mako（改用 webpack dev server）以正确提供 `/umi.js`
- 新增 Makefile：支持前后端启动/停止/日志（端口查找通过 `lsof -i`）
- 新增搭建文档：`docs/setup.md`（完整复刻步骤与踩坑记录）

## Test Results
- 尚未运行测试
