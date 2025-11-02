from sqlalchemy.orm import Session
from app.models.user import User

class UserCRUD:
    """CRUD operations for User model"""
    @staticmethod
    def get_user(db: Session, user_id: str):
        return db.query(User).filter(User.id == user_id).first()

    @staticmethod
    def get_user_by_email(db: Session, email: str):
        return db.query(User).filter(User.email == email).first()

    @staticmethod
    def create_user(db: Session, user: User):
        db.add(user)
        db.commit()
        db.refresh(user)
        return user
