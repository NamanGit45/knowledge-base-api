from fastapi import APIRouter
from fastapi.responses import JSONResponse
from app.db.session import check_database

router = APIRouter()

@router.get("/health")
def health_check()-> dict[str,str]:
    return {"status": "ok"}

@router.get("/ready")
def ready():
    if not check_database():
        return JSONResponse(
            content={"status": "unavailable", "database": "down"}, 
            status_code=503,
        )
    return {"status": "ready", "database": "up"}
