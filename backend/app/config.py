from pydantic_settings import BaseSettings
from pathlib import Path

# Resolve .env file path relative to this config file
BASE_DIR = Path(__file__).resolve().parent.parent
ENV_FILE = BASE_DIR / ".env"

class Settings(BaseSettings):
    POSTGRES_DB: str
    POSTGRES_USER: str
    POSTGRES_PASSWORD: str
    POSTGRES_PORT: int
    REDIS_PASSWORD: str
    REDIS_PORT: int
    QDRANT_PORT: int
    QDRANT_GRPC_PORT: int
    OLLAMA_PORT: int
    BACKEND_PORT: int
    FRONTEND_PORT: int
    JWT_SECRET: str
    ACCESS_TOKEN_EXPIRE_MINUTES: int
    VITE_API_URL: str
    VITE_OLLAMA_URL: str
    VITE_QDRANT_URL: str
    DATABASE_URL: str
    REDIS_URL: str
    QDRANT_URL: str
    OLLAMA_URL: str

    class Config:
        env_file = str(ENV_FILE)
        case_sensitive = True
        extra = "ignore"