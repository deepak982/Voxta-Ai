from sqlalchemy.orm import Session
from app.models.task import Task

class TaskCRUD:
    """CRUD operations for Task model"""
    @staticmethod
    def create_task(db: Session, task: Task):
        db.add(task)
        db.commit()
        db.refresh(task)
        return task

    @staticmethod
    def get_tasks(db: Session, user_id: str):
        return db.query(Task).filter(Task.user_id == user_id).all()
