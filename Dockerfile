FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py main.py ./

ENV HOST=:: \
    PORT=80 \
    LOG_LEVEL=info

EXPOSE 80
CMD ["python", "main.py"]