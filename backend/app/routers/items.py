"""物品接口。"""

from __future__ import annotations

from datetime import datetime, timezone
from fastapi import APIRouter

from ..db import get_connection
from ..schemas import Item, ItemCreate

router = APIRouter(prefix="/api", tags=["items"])


def _row_to_item(row) -> Item:
    return Item(id=row["id"], name=row["name"], created_at=row["created_at"])


@router.get("/items", response_model=list[Item])
def list_items() -> list[Item]:
    with get_connection() as conn:
        rows = conn.execute(
            "SELECT id, name, created_at FROM items ORDER BY id DESC"
        ).fetchall()
    return [_row_to_item(row) for row in rows]


@router.post("/items", response_model=Item, status_code=201)
def create_item(payload: ItemCreate) -> Item:
    created_at = datetime.now(timezone.utc).isoformat()
    with get_connection() as conn:
        cursor = conn.execute(
            "INSERT INTO items (name, created_at) VALUES (?, ?)",
            (payload.name, created_at),
        )
        conn.commit()
        row = conn.execute(
            "SELECT id, name, created_at FROM items WHERE id = ?",
            (cursor.lastrowid,),
        ).fetchone()
    return _row_to_item(row)
