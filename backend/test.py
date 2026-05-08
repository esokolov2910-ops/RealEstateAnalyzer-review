import spacy
from ocr import extract_text

nlp = spacy.load("ner_model")

text = extract_text("data/images/test/contract_02.png")

doc = nlp(text)

for ent in doc.ents:
    print(ent.text, ent.label_)
