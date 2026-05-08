from pydantic import BaseModel, EmailStr, Field
from datetime import datetime


class UserRegister(BaseModel):
    name: str = Field(..., min_length=2, max_length=100)
    email: EmailStr
    password: str = Field(..., min_length=6)


class UserLogin(BaseModel):
    email: EmailStr
    password: str = Field(..., min_length=6)


class UserResponse(BaseModel):
    id: int
    name: str
    email: EmailStr

    class Config:
        from_attributes = True


class TokenResponse(BaseModel):
    access_token: str
    token_type: str = "bearer"


class MeResponse(BaseModel):
    id: int
    name: str
    email: EmailStr

    class Config:
        from_attributes = True


class DocumentResponse(BaseModel):
    id: int
    filename: str
    status: str
    risk_count: int
    created_at: datetime
    extracted_text: str | None = None
    extracted_entities_json: str | None = None

    class Config:
        from_attributes = True


class DashboardStatsResponse(BaseModel):
    total_documents: int
    monthly_analyses: int
    total_risks: int


class OCRResponse(BaseModel):
    id: int
    filename: str
    status: str
    risk_count: int
    text: str
    entities: dict
