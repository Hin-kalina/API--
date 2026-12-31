FROM python:3.15-alpine

RUN apk add --no-cache gcc musl-dev libffi-dev

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Обновляем pip до актуальной версии
RUN pip install --upgrade pip

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY Api_calc.py .

EXPOSE 8000

CMD ["uvicorn", "Api_calc:app", "--host", "0.0.0.0", "--port", "8000"]
