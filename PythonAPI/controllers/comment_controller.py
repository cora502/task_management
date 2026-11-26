from sqlalchemy.orm import Session
from models.db_models import Comment
from models.schemas import CommentCreate

def get_comments_by_post(db: Session, post_id: int):
    return db.query(Comment).filter(Comment.post_id == post_id).all()

def get_all_comments(db: Session):
    return db.query(Comment).all()

def create_comment(db: Session, comment_data: CommentCreate):
    new_comment = Comment(**comment_data.model_dump())
    db.add(new_comment)
    db.commit()
    db.refresh(new_comment)
    return new_comment