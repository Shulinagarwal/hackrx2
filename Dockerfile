FROM python:3.11-slim

RUN apt-get update && apt-get install -y \
    build-essential libglib2.0-0 libsm6 libxext6 libxrender-dev wget \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8000

ENV API_KEY=AIzaSyCn_qLK6GuFHcACihDgS9xaQ_OTSwyQylg

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
