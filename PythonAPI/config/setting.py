from pydantic_settings import BaseSettings

class Settings(BaseSettings):
    APP_NAME: str = "Python Item API"
    DATABASE_URL: str = "sqlite:///./posts.db"

settings = Settings()