FROM scratch AS source
ADD smartvest-source.tar.gz /

FROM node:22-bookworm-slim AS ui
WORKDIR /ui
COPY --from=source /frontend/package*.json ./
RUN npm ci --no-audit --no-fund
COPY --from=source /frontend/ ./
RUN npm run build

FROM python:3.11-slim
WORKDIR /srv/backend
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
COPY --from=source /backend/requirements-render.txt ./
RUN pip install --no-cache-dir -r requirements-render.txt
COPY --from=source /backend/app ./app
COPY --from=source /backend/data ./data
COPY --from=source /backend/deploy.py ./
COPY --from=ui /ui/dist /srv/frontend/dist
USER 10001
EXPOSE 10000
CMD ["sh", "-c", "exec uvicorn deploy:app --host 0.0.0.0 --port ${PORT:-10000} --workers 1"]

