from fastapi import FastAPI
from config.database import engine, Base
from config.setting import settings
from routes import posts_routes, user_route, comment_route
import models.db_models

Base.metadata.create_all(bind=engine)

app = FastAPI(title=settings.APP_NAME)

app.include_router(user_route.router)
app.include_router(posts_routes.router)
app.include_router(comment_route.router)

@app.get("/")
def root():
    return {"message": f"Welcome to {settings.APP_NAME}"}