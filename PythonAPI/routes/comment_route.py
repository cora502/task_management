from fastapi import APIRouter, Depends, status
from sqlalchemy.orm import Session
from typing import List
from config.database import get_db
from controllers import comment_controller
from models.schemas import CommentCreate, CommentResponse

router = APIRouter(prefix="/comments", tags=["Comments"])

@router.get("/post/{post_id}", response_model=List[CommentResponse])
def read_post_comments(post_id: int, db: Session = Depends(get_db)):
    return comment_controller.get_comments_by_post(db, post_id)

@router.get("/",response_model=List[CommentResponse])
def read_comments(db:Session = Depends(get_db)):
    return comment_controller.get_all_comments(db)

@router.post("/", response_model=CommentResponse, status_code=status.HTTP_201_CREATED)
def create_comment(comment: CommentCreate, db: Session = Depends(get_db)):
    return comment_controller.create_comment(db, comment)