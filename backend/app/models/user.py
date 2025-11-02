from sqlalchemy import Column, String, Boolean, TIMESTAMP
from app.database import Base
import uuid
from sqlalchemy.dialects.postgresql import UUID

class User(Base):
    """User table representation"""
    __tablename__ = "users"
    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    email = Column(String(255), unique=True, nullable=False)
    username = Column(String(100), unique=True, nullable=False)
    password_hash = Column(String(255), nullable=False)
    is_active = Column(Boolean, default=True)
    created_at = Column(TIMESTAMP)
    updated_at = Column(TIMESTAMP)
