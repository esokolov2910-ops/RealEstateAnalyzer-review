# \# RealEstateAnalyzer

# 

# Мобильное приложение на Flutter (iOS) с серверной частью на FastAPI для автоматического распознавания и извлечения данных из документов о недвижимости.

# 

# \## 📌 Описание проекта

# 

# Система позволяет загружать сканы договоров купли-продажи, актов и других документов и автоматически извлекать:

# 

# \- Адрес объекта недвижимости

# \- Площадь

# \- Собственника

# \- Дату документа

# \- Тип документа

# 

# Цель проекта — автоматизация документооборота в сфере недвижимости.

# 

# ---

# 

# \## 🏗 Архитектура

# 

# Проект реализован по клиент-серверной архитектуре:

# 

# Flutter (iOS) → REST API (FastAPI) → OCR Engine → PostgreSQL

# 

# Используется Clean Architecture с разделением на слои:

# \- Presentation

# \- Domain

# \- Application

# \- Infrastructure

# 

# ---

# 

# \## 🛠 Технологический стек

# 

# \### Mobile

# \- Flutter 3.x

# \- Dart

# \- Bloc / Riverpod

# \- Dio (HTTP)

# 

# \### Backend

# \- Python 3.11

# \- FastAPI

# \- PostgreSQL

# \- SQLAlchemy

# \- Docker

# 

# \### OCR

# \- Tesseract OCR / PaddleOCR

# 

# ---

# 

# \## 🚀 Запуск backend

# 

# ```bash

# cd backend

# pip install -r requirements.txt

# uvicorn app.main:app --reload

