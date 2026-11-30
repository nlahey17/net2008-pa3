FROM python:3.12-slim

WORKDIR /app

RUN useradd -m appuser && mkdir -p /out && chown appuser:appuser /out

COPY logsum.py .

USER appuser
ENTRYPOINT ["python", "logsum.py"]
