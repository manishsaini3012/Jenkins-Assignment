FROM python:3.11

WORKDIR /app

COPY hello.py .

CMD ["python", "hello.py"]
