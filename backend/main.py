from fastapi import FastAPI, UploadFile, File
import shutil
import os
from service import process_document
from ocr import extract_text
import spacy

app = FastAPI()

# загружаем модель
nlp = spacy.load("ner_model")

UPLOAD_DIR = "temp"
os.makedirs(UPLOAD_DIR, exist_ok=True)


@app.post("/ocr")
async def process_file(file: UploadFile = File(...)):
    file_path = os.path.join(UPLOAD_DIR, file.filename)

    # сохраняем файл
    with open(file_path, "wb") as buffer:
        shutil.copyfileobj(file.file, buffer)

    # OCR
    text = extract_text(file_path)

    # NER
    doc = nlp(text)

    result = {}
    for ent in doc.ents:
        result[ent.label_] = ent.text

    return {
        "text": text,
        "entities": result
    }