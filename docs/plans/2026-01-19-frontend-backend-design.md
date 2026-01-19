# Frontend-Backend Init Design (Ant Design Pro + FastAPI + SQLite)

**Goal:** Initialize a runnable frontend/backend split project with Ant Design Pro (Umi 4 + TS) and FastAPI + SQLite, no mock data, and a minimal real DB-backed API.

**Constraints:**
- Frontend must use Ant Design Pro official pro-cli, Umi 4, simple template, yarn install.
- Backend uses uv for dependency management and Python 3.13.
- Local-only deployment.
- No mock or fake data.

## Architecture
- Root contains planning/docs and two apps: `frontend/` and `backend/`.
- Frontend: Ant Design Pro (Umi 4) with a simple page calling `/api/items`.
- Backend: FastAPI app exposing real DB-backed endpoints and a health check.
- SQLite DB stored in `backend/app/data/app.db` (location finalized in implementation).

## Directory (Target)
```
project/
├── docs/
│   └── plans/
├── frontend/            # Ant Design Pro (Umi 4) app
└── backend/             # FastAPI app (uv + SQLite)
    ├── pyproject.toml
    └── app/
        ├── main.py
        ├── db.py
        ├── models.py
        ├── routers/
        └── schemas.py
```

## Data Flow
1. User opens Ant Design Pro page.
2. Page calls `/api/items` via Umi request.
3. FastAPI queries SQLite and returns real rows (empty if none).
4. UI renders response list.

## API
- `GET /api/health`: returns service status and DB connectivity result.
- `GET /api/items`: returns items from SQLite.
- `POST /api/items`: inserts a new item to SQLite.

## Error Handling
- Backend uses global exception handling to return `{ code, message, data }`.
- Frontend uses request interceptor for unified error messaging.

## Testing (Lightweight)
- Backend: one smoke test for `/api/health` and `/api/items`.
- Frontend: manual run validation (no mock).

## Notes
- No mock data or mock API layer.
- Exact schema can be replaced once business requirements are confirmed.
