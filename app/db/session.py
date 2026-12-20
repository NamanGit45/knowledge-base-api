from sqlalchemy import create_engine,text
from sqlalchemy.exc import SQLAlchemyError

from app.core.config import get_settings

settings = get_settings()
engine = create_engine(settings.database_url)

def check_database()-> bool:
    try:
        with engine.connect() as conn:
            conn.execute(text("SELECT 1"))
        return True
    except SQLAlchemyError:
        return False
    # except SQLAlchemyError as e:
    #     print(f"Database connection error: {e}")
    #     return False