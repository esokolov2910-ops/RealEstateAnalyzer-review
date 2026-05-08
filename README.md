# 🏠 RealEstateAnalyzer

Мобильное приложение на Flutter (Android) с серверной частью для автоматического распознавания документов о недвижимости с использованием OCR.

---

## 📌 Описание проекта

**RealEstateAnalyzer** предназначен для автоматизации извлечения ключевых данных из договоров и актов недвижимости.

Система позволяет:

- 📄 Загружать документы (PDF / фото)
- 🔍 Распознавать текст с помощью OCR
- 📊 Извлекать ключевые данные:
  - Адрес объекта
  - Площадь
  - Собственник
  - Кадастровый номер
- 💾 Сохранять результаты в базе данных
- 📱 Просматривать историю анализа в мобильном приложении

---

## 🏗 Архитектура проекта

Проект реализован по модульной клиент-серверной архитектуре:

- RealEstateAnalyzer/
- │
- ├── backend/ # Серверная часть (Python, OCR, API)
- ├── mobile/ # Flutter Android приложение
- ├── docs/ # Документация проекта
- ├── .gitverse/ # CI/CD pipeline
- ├── README.md
- └── CHANGELOG.md

---

### 🏗 Архитектурный подход

Проект разделён на две независимые части:

- Backend отвечает за OCR, обработку документов и REST API.
- Mobile приложение отвечает за пользовательский интерфейс и отображение результатов анализа.

Взаимодействие происходит через HTTP REST API.

---

## 🛠 Технологический стек

### Backend
- Python 3.11
- OCR (Tesseract)
- REST API
- PostgreSQL

### Mobile
- Flutter
- Dart
- HTTP API интеграция

### DevOps
- GitVerse
- CI/CD Pipeline
- Branch strategy: main / develop / feature/*

---

## 🔄 Git Workflow

- `main` — стабильная версия проекта
- `develop` — основная ветка разработки
- `feature/*` — ветки для реализации новых задач
- Слияние выполняется только через Pull Request
- Прямой push в `main` запрещён
- Перед merge обязателен успешный CI

---

## ⚙️ CI/CD

Настроен базовый pipeline в GitVerse.

Pipeline выполняет:

- Установку зависимостей backend
- Проверку Flutter проекта
- Анализ кода
- Проверку сборки

CI автоматически запускается при:
- push в `develop`
- создании Pull Request

---

## 📋 Требования

### Backend
- Python 3.11+
- PostgreSQL
- Tesseract OCR

### Mobile
- Flutter SDK 3.x
- Android Studio
- Android SDK

---

## 🚀 Как запустить проект локально

### Backend

```bash
cd backend
pip install -r requirements.txt
python main.py

Mobile
cd mobile
flutter pub get
flutter run

```

## 📂 Структура веток

- main
-   ↑
- develop
-   ↑
- feature/*

---
## 👥 Команда проекта

- Евгений Колесник — OCR / CI-CD
- Даниил Куклин — Mobile / Backend

---

## 📞 Контактная информация

- 📧 Email: kuklindal@mail.ru
- 💬 Telegram: @kuklindanya

---