
FROM python:3.12-slim

WORKDIR /app

# Установка зависимостей с использованием Docker cache
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Создание непривилегированного пользователя
RUN useradd --create-home --uid 10001 appuser

# Копирование исходников
COPY --chown=appuser:appuser . .

# Запуск от непривилегированного пользователя
USER appuser

EXPOSE 8001

CMD ["gunicorn", "--bind", "0.0.0.0:8001", "app:app"]
