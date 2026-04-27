from ocr import extract_text
import spacy

nlp = spacy.load("ru_core_news_sm")

def process_document(path: str):
    text = extract_text(path)
    doc = nlp(text)

    entities = {}
    for ent in doc.ents:
        entities[ent.label_] = ent.text

    return text, entities