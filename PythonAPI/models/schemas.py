from pydantic import BaseModel, ConfigDict
from typing import Optional, List

# --- User Schemas ---
class UserBase(BaseModel):
    username: str
    email: str

class UserCreate(UserBase):
    pass

class UserResponse(UserBase):
    id: int
    model_config = ConfigDict(from_attributes=True)

# --- Comment Schemas ---
class CommentBase(BaseModel):
    body: str

class CommentCreate(CommentBase):
    post_id: int
    author_id: int

class CommentResponse(CommentBase):
    id: int
    post_id: int
    author_id: int
    model_config = ConfigDict(from_attributes=True)

# --- Post Schemas ---
class PostBase(BaseModel):
    title: str
    content: str
    published: bool = True

class PostCreate(PostBase):
    owner_id: int

class PostUpdate(BaseModel):
    title: Optional[str] = None
    content: Optional[str] = None
    published: Optional[bool] = None

class PostResponse(PostBase):
    id: int
    owner_id: int
    comments: List[CommentResponse] = []
    model_config = ConfigDict(from_attributes=True)