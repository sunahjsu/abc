FROM efreidevopschina.azurecr.io/cache/library/python:3.10-alpine
WORKDIR /app

COPY requirements.txt .
COPY dedupe.py .
COPY test_dedupe.py .

RUN pip install -r requirements.txt
RUN pip install pytest
EXPOSE 5000

CMD ["python", "-m", "pytest", "-v", "--tb=short", "test_dedupe.py"]