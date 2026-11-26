from sqlalchemy.orm import Session
from fastapi import HTTPException, status
from models.db_models import Post
from models.schemas import PostCreate, PostUpdate
from typing import List

def get_all_posts(db: Session):
    return db.query(Post).all()

def get_post_by_id(db: Session, post_id: int):
    post = db.query(Post).filter(Post.id == post_id).first()
    if not post:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Post with id {post_id} not found"
        )
    return post

def create_post(db: Session, post_data: PostCreate):
    new_post = Post(**post_data.model_dump())
    db.add(new_post)
    db.commit()
    db.refresh(new_post)
    return new_post

def update_post(db: Session, post_id: int, post_data: PostUpdate):
    post = get_post_by_id(db, post_id)
    update_fields = post_data.model_dump(exclude_unset=True)

    for key, value in update_fields.items():
        setattr(post, key, value)

    db.commit()
    db.refresh(post)
    return post

def delete_post(db: Session, post_id: int):
    post = get_post_by_id(db, post_id)
    db.delete(post)
    db.commit()
    return {"message": f"Post {post_id} deleted successfully"}
def create_many_posts(db: Session, posts_data: List[PostCreate]):
    new_posts = [Post(**post.model_dump()) for post in posts_data]
    db.add_all(new_posts)
    db.commit()
    
    for post in new_posts:
        db.refresh(post)
        
    return new_posts