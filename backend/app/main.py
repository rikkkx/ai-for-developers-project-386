from fastapi import FastAPI

from app.routers import users

app = FastAPI(title="Календарь звонков")
app.include_router(users.router, prefix="/api")


@app.get("/api/health")
async def read_health() -> dict[str, str]:
    return {"status": "ok"}
