import easyocr

reader = easyocr.Reader(['ru'])


def extract_text(image_path: str):
    result = reader.readtext(image_path)
    text = " ".join([r[1] for r in result])
    return text


if __name__ == "__main__":
    text = extract_text("data/images/train/contract_03.png")
    print(text)
