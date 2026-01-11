import os
from datetime import date
from fastapi import FastAPI, Header, HTTPException
from pydantic import BaseModel, Field
from sqlalchemy import create_engine, text

DATABASE_URL = os.getenv("DATABASE_URL", "")
API_KEY = os.getenv("API_KEY", "")

if not DATABASE_URL:
    raise RuntimeError("DATABASE_URL is required")

engine = create_engine(DATABASE_URL, pool_pre_ping=True)

app = FastAPI(title="SmartSpending Social API", version="1.0.0")


def require_api_key(x_api_key: str | None):
    if API_KEY and x_api_key != API_KEY:
        raise HTTPException(status_code=401, detail="Unauthorized")


class PriceIn(BaseModel):
    product_name: str = Field(min_length=1)
    price: float = Field(gt=0)
    supermarket: str = Field(min_length=1)
    zone: str = Field(min_length=1)
    observed_at: date


@app.get("/health")
def health():
    return {"status": "ok"}


@app.post("/v1/prices")
def add_price(payload: PriceIn, x_api_key: str | None = Header(default=None)):
    require_api_key(x_api_key)

    with engine.begin() as conn:
        conn.execute(
            text("""
                INSERT INTO prices (product_name, price, supermarket, zone, observed_at)
                VALUES (:product_name, :price, :supermarket, :zone, :observed_at)
            """),
            payload.model_dump(),
        )

    return {"status": "ok"}


@app.get("/v1/prices/social")
def social_prices(product: str, zone: str, x_api_key: str | None = Header(default=None)):
    require_api_key(x_api_key)

    with engine.begin() as conn:
        row = conn.execute(
            text("""
                WITH base AS (
                    SELECT *
                    FROM prices
                    WHERE LOWER(product_name) = LOWER(:product)
                      AND LOWER(zone) LIKE LOWER(:zone_like)
                ),
                per_store AS (
                    SELECT
                        supermarket,
                        COUNT(*) AS reports,
                        AVG(price) AS avg_price,
                        MIN(price) AS min_price,
                        MAX(observed_at) AS last_seen
                    FROM base
                    GROUP BY supermarket
                    ORDER BY MIN(price)
                    LIMIT 1
                ),
                overall AS (
                    SELECT
                        COUNT(*) AS total_reports,
                        AVG(price) AS avg_price,
                        MIN(price) AS min_price,
                        MAX(observed_at) AS last_seen
                    FROM base
                )
                SELECT
                    o.total_reports,
                    o.avg_price,
                    o.min_price,
                    o.last_seen,
                    p.supermarket AS cheapest_store
                FROM overall o
                LEFT JOIN per_store p ON TRUE
            """),
            {"product": product, "zone_like": f"%{zone.lower()}%"},
        ).mappings().first()

    if not row or row["total_reports"] == 0:
        return {}

    # Normalizar floats para JSON
    return {
        "total_reports": int(row["total_reports"]),
        "avg_price": float(row["avg_price"]),
        "min_price": float(row["min_price"]),
        "cheapest_store": row["cheapest_store"],
        "last_seen": str(row["last_seen"]),
    }

