FROM python: 3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1
    PYTHONUNBUFFERED=1
    PIP_NO_CACHE_DIR=1


WORKDIR /app

RUN useradd --system --uid 10001 --no-create-home appuser

COPY requirements.txt
RUN pip install --require-hashes -r requirements.txt

COPY api ./api
COPY controllers ./controllers
COPY parametres ./parametres
COPY services ./services
COPY traitements ./traitements

USER 10001
expose 8000

CMD ["UVICORN", "api.main:app", "--host", "0.0.0.0", "--port", "8000"]
