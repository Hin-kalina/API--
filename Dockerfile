FROM python:3.12-slim-bookworm

RUN pip install --upgrade pip==26.1.2
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY Api_calc.py .

EXPOSE 8000

CMD ["uvicorn", "Api_calc:app", "--host", "0.0.0.0", "--port", "8000"]
