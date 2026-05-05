from fastapi import FastAPI, UploadFile, File,Depends, HTTPException, status,Query
import shutil
import os
from service import process_document
from ocr import extract_text
import spacy
import json
from sqlalchemy.orm import Session
from database import Base, engine, get_db
from models import User
from schemas import UserRegister, UserLogin, UserResponse, TokenResponse, MeResponse
from auth import hash_password, get_user_by_email, authenticate_user, create_access_token, get_current_user
from datetime import datetime, timedelta
from fastapi import Depends
from models import Document, User
from schemas import DocumentResponse, DashboardStatsResponse,OCRResponse
from sqlalchemy import func
from fastapi.middleware.cors import CORSMiddleware
app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # можно потом сузить
    allow_credentials=False,
    allow_methods=["*"],
    allow_headers=["*"],
)
# загружаем модель

BASE_DIR = os.path.dirname(__file__)
MODEL_PATH = os.path.join(BASE_DIR, "ner_model")

nlp = spacy.load(MODEL_PATH)

UPLOAD_DIR = "uploads"
os.makedirs(UPLOAD_DIR, exist_ok=True)

Base.metadata.create_all(bind=engine)

@app.post("/ocr", response_model=OCRResponse)
async def process_file(
    file: UploadFile = File(...),
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user),
):
    if not file.filename:
        raise HTTPException(status_code=400, detail="Filename is missing")

    file_path = os.path.join(UPLOAD_DIR, file.filename)

    # 1. создаём запись в БД со статусом processing
    document = Document(
        user_id=current_user.id,
        filename=file.filename,
        status="processing",
        risk_count=0,
    )
    db.add(document)
    db.commit()
    db.refresh(document)

    try:
        # 2. сохраняем файл
        with open(file_path, "wb") as buffer:
            shutil.copyfileobj(file.file, buffer)

        # 3. OCR
        text = extract_text(file_path)

        # 4. NER
        doc = nlp(text)

        result = {}
        for ent in doc.ents:
            result[ent.label_] = ent.text

        # 5. простая логика рисков
        risk_count = 0
        risk_keywords = ["арест", "обременение", "задолженность", "спор", "ограничение"]
        lower_text = text.lower()
        for keyword in risk_keywords:
            if keyword in lower_text:
                risk_count += 1

        # 6. статус
        status = "risk_found" if risk_count > 0 else "done"

        # 7. обновляем запись в БД
        document.status = status
        document.risk_count = risk_count
        document.extracted_text = text
        document.extracted_entities_json = json.dumps(result, ensure_ascii=False)

        db.commit()
        db.refresh(document)

        # 8. ответ
        return {
            "id": document.id,
            "filename": document.filename,
            "status": document.status,
            "risk_count": document.risk_count,
            "text": text,
            "entities": result,
        }

    except Exception as e:
        document.status = "failed"
        db.commit()
        raise HTTPException(status_code=500, detail=f"OCR processing failed: {str(e)}")



@app.get("/")
def root():
    return {"message": "Auth API is running"}


@app.post("/auth/register", response_model=UserResponse, status_code=status.HTTP_201_CREATED)
def register(user_data: UserRegister, db: Session = Depends(get_db)):
    existing_user = get_user_by_email(db, user_data.email)
    if existing_user:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="User with this email already exists",
        )

    new_user = User(
        name=user_data.name,
        email=user_data.email,
        hashed_password=hash_password(user_data.password),
    )

    db.add(new_user)
    db.commit()
    db.refresh(new_user)

    return new_user


@app.post("/auth/login", response_model=TokenResponse)
def login(user_data: UserLogin, db: Session = Depends(get_db)):
    user = authenticate_user(db, user_data.email, user_data.password)
    if not user:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid email or password",
        )

    token = create_access_token({"sub": str(user.id)})

    return {
        "access_token": token,
        "token_type": "bearer",
    }


@app.get("/auth/me", response_model=MeResponse)
def me(current_user: User = Depends(get_current_user)):
    return current_user

@app.get("/documents/recent")
def get_recent_documents(
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user),
):
    documents = (
        db.query(Document)
        .filter(Document.user_id == current_user.id)
        .order_by(Document.created_at.desc())
        .limit(6)
        .all()
    )

    result = []
    for doc in documents:
        result.append({
            "id": doc.id,
            "filename": doc.filename,
            "status": doc.status,
            "risk_count": doc.risk_count,
            "created_at": doc.created_at.strftime("%d.%m.%y"),
        })

    return result
@app.get("/dashboard/stats")
def get_dashboard_stats(
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user),
):
    now = datetime.utcnow()
    month_ago = now - timedelta(days=30)

    total_documents = db.query(Document).filter(
        Document.user_id == current_user.id
    ).count()

    monthly_analyses = db.query(Document).filter(
        Document.user_id == current_user.id,
        Document.created_at >= month_ago
    ).count()

    total_risks = db.query(func.coalesce(func.sum(Document.risk_count), 0)).filter(
        Document.user_id == current_user.id
    ).scalar()

    return {
        "total_documents": total_documents,
        "monthly_analyses": monthly_analyses,
        "total_risks": total_risks,
    }
@app.get("/documents/{document_id}")
def get_document(
    document_id: int,
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user),
):
    document = db.query(Document).filter(
        Document.id == document_id,
        Document.user_id == current_user.id
    ).first()

    if not document:
        raise HTTPException(status_code=404, detail="Document not found")

    return {
        "id": document.id,
        "filename": document.filename,
        "status": document.status,
        "risk_count": document.risk_count,
        "created_at": document.created_at.isoformat(),
        "text": document.extracted_text,
        "entities": json.loads(document.extracted_entities_json) if document.extracted_entities_json else {},
    }

@app.get("/documents")
def get_documents(
    search: str | None = Query(None),
    sort_by: str = Query("date"),
    status: str | None = Query(None),
    limit: int = Query(10),
    offset: int = Query(0),
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user),
):
    query = db.query(Document).filter(
        Document.user_id == current_user.id
    )

    # 🔍 поиск
    if search:
        query = query.filter(Document.filename.ilike(f"%{search}%"))

    # 🔥 фильтр по статусу
    if status:
        query = query.filter(Document.status == status)

    # 🔥 общее количество (для пагинации)
    total = query.count()

    # 🔥 сортировка
    if sort_by == "date":
        query = query.order_by(Document.created_at.desc())
    elif sort_by == "name":
        query = query.order_by(Document.filename)
    elif sort_by == "status":
        query = query.order_by(Document.status)

    # 🔥 пагинация
    documents = query.offset(offset).limit(limit).all()

    return {
        "total": total,
        "items": [
            {
                "id": doc.id,
                "filename": doc.filename,
                "status": doc.status,
                "created_at": doc.created_at.strftime("%d.%m.%y"),
            }
            for doc in documents
        ]
    }
@app.get("/risks")
def get_risks(
    db: Session = Depends(get_db),
    current_user: User = Depends(get_current_user),
):
    documents = db.query(Document).filter(
        Document.user_id == current_user.id
    ).all()

    risks = []

    for doc in documents:
        if not doc.extracted_text:
            continue

        text = doc.extracted_text.lower()

        # 🔥 правила рисков
        if "арест" in text or "обременение" in text:
            risks.append({
                "title": "Обнаружено обременение",
                "description": f"Документ: {doc.filename}",
                "level": "critical"
            })

        if "задолженность" in text:
            risks.append({
                "title": "Обнаружена задолженность",
                "description": f"Документ: {doc.filename}",
                "level": "critical"
            })

        if "не указана площадь" in text or "нет кадастрового номера" in text:
            risks.append({
                "title": "Неполные данные",
                "description": f"Документ: {doc.filename}",
                "level": "warning"
            })

    # если рисков нет
    if not risks:
        return [
            {
                "title": "Рисков не обнаружено",
                "description": "Все документы проверены",
                "level": "ok"
            }
        ]

    return risks