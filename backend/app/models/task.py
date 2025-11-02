from sqlalchemy import Column, String, TIMESTAMP, ForeignKey, JSON
from sqlalchemy.dialects.postgresql import UUID
from app.database import Base
import uuid

class Task(Base):
    """Task table representation"""
    __tablename__ = "tasks"
    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id = Column(UUID(as_uuid=True), ForeignKey("users.id"))
    command_text = Column(String, nullable=False)
    command_type = Column(String)  # voice or text
    status = Column(String, default="pending")  # pending, in_progress, completed, failed
    result = Column(JSON)
    error_message = Column(String)
    created_at = Column(TIMESTAMP)
    completed_at = Column(TIMESTAMP)
