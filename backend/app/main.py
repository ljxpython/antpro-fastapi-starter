"""应用入口。"""

from fastapi import FastAPI, HTTPException
from fastapi.responses import PlainTextResponse, RedirectResponse

from .db import get_connection, init_db
from .routers.items import router as items_router

app = FastAPI()


@app.on_event("startup")
def on_startup() -> None:
    init_db()


@app.get("/api/health")
def health() -> dict:
    try:
        with get_connection() as conn:
            conn.execute("SELECT 1")
        return {"status": "ok"}
    except Exception as exc:  # pragma: no cover - 简单健康检查
        raise HTTPException(status_code=500, detail="db error") from exc


app.include_router(items_router)
@app.get("/", include_in_schema=False)
def root() -> RedirectResponse:
    return RedirectResponse(url="http://localhost:8000/items")


@app.get("/favicon.ico", include_in_schema=False)
def favicon() -> PlainTextResponse:
    return PlainTextResponse("", status_code=204)
