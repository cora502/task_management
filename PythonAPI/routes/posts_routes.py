from fastapi import APIRouter, Depends, status
from sqlalchemy.orm import Session
from typing import List
from config.database import get_db
from controllers import post_controller
from models.schemas import PostCreate, PostUpdate, PostResponse

router = APIRouter(prefix="/posts", tags=["Posts"])

@router.get("/", response_model=List[PostResponse])
def read_posts(db: Session = Depends(get_db)):
    return post_controller.get_all_posts(db)

@router.get("/{post_id}", response_model=PostResponse)
def read_post(post_id: int, db: Session = Depends(get_db)):
    return post_controller.get_post_by_id(db, post_id)

@router.post("/bulk", response_model=List[PostResponse], status_code=status.HTTP_201_CREATED)
def create_many_posts(posts: List[PostCreate], db: Session = Depends(get_db)):
    return post_controller.create_many_posts(db, posts)

@router.post("/", response_model=PostResponse, status_code=status.HTTP_201_CREATED)
def create_post(post: PostCreate, db: Session = Depends(get_db)):
    return post_controller.create_post(db, post)

@router.put("/{post_id}", response_model=PostResponse)
def update_post(post_id: int, post: PostUpdate, db: Session = Depends(get_db)):
    return post_controller.update_post(db, post_id, post)

@router.delete("/{post_id}")
def delete_post(post_id: int, db: Session = Depends(get_db)):
    return post_controller.delete_post(db, post_id)

