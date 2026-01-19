# Frontend-Backend Init Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Create a runnable Ant Design Pro (Umi 4) frontend and FastAPI + SQLite backend with real DB-backed endpoints and no mock data.

**Architecture:** Root split into `frontend/` and `backend/`. Frontend uses Ant Design Pro scaffold and proxies `/api` to backend. Backend exposes `/api/health` and `/api/items` backed by SQLite. No mock data.

**Tech Stack:** Ant Design Pro (Umi 4 + TS), Node + yarn, FastAPI, uv, SQLite (stdlib `sqlite3`).

### Task 1: Verify toolchain

**Files:**
- None

**Step 1: Check tool versions**

Run: `node -v && npm -v && yarn -v && uv --version`
Expected: all commands succeed and print versions.

**Step 2: Commit**

SKIP (user requested no git commits unless explicitly asked).

### Task 2: Scaffold frontend (Ant Design Pro)

**Files:**
- Create: `frontend/` (Ant Design Pro project)

**Step 1: Install pro-cli**

Run: `npm i @ant-design/pro-cli -g`
Expected: pro-cli installed successfully.

**Step 2: Create project**

Run: `pro create frontend`
Expected: interactive prompt. Choose:
- Umi version: `umi@4`
- Scaffold: `simple`
- Package manager: `yarn`

If CLI supports non-interactive flags, prefer them. Otherwise proceed interactively.

**Step 3: Install dependencies**

Run: `cd frontend && yarn`
Expected: node_modules installed without errors.

**Step 4: Verify dev server**

Run: `cd frontend && yarn start`
Expected: dev server starts on port 8000 with no errors.

**Step 5: Commit**

SKIP (user requested no git commits unless explicitly asked).

### Task 3: Scaffold backend (FastAPI + SQLite)

**Files:**
- Create: `backend/pyproject.toml`
- Create: `backend/app/main.py`
- Create: `backend/app/db.py`
- Create: `backend/app/models.py`
- Create: `backend/app/schemas.py`
- Create: `backend/app/routers/items.py`

**Step 1: Initialize project**

Run: `cd backend && uv init`
Expected: pyproject created.

**Step 2: Install Python 3.13 (managed)**

Run: `cd backend && uv python install 3.13`
Expected: Python 3.13 installed or already present.

**Step 3: Add dependencies**

Run: `cd backend && uv add fastapi uvicorn`
Expected: dependencies added to pyproject.

**Step 4: Add SQLite-backed API**

Implement minimal DB init and CRUD with `sqlite3` (stdlib). Ensure:
- `GET /api/health` checks DB connectivity.
- `GET /api/items` returns real rows.
- `POST /api/items` inserts a row.

**Step 5: Verify backend**

Run: `cd backend && uv run uvicorn app.main:app --port 8001 --reload`
Expected: server starts with no errors.

**Step 6: Commit**

SKIP (user requested no git commits unless explicitly asked).

### Task 4: Wire frontend to backend

**Files:**
- Modify: `frontend/config/config.ts` (or equivalent Umi config)
- Modify: `frontend/src/services/*` and a page to call `/api/items`
- Remove/disable: any mock config or mock data

**Step 1: Configure proxy**

Set `/api` proxy to `http://localhost:8001`.

**Step 2: Remove mock**

Delete or disable mock folder/config. Ensure no mock responses.

**Step 3: Add real request**

Create a simple page that calls `/api/items` and renders results.

**Step 4: Manual verification**

Run frontend and backend and verify:
- `/api/health` reachable
- `/api/items` returns real DB data (empty list ok)

**Step 5: Commit**

SKIP (user requested no git commits unless explicitly asked).

### Task 5: Docs and CLAUDE.md

**Files:**
- Create/Modify: `CLAUDE.md` (architecture summary)
- Update: `docs/project-summary.md` (if required by project protocol)

**Step 1: Document architecture**

Add tree, responsibilities, and boundaries.

**Step 2: Commit**

SKIP (user requested no git commits unless explicitly asked).
