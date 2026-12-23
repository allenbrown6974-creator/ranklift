# ── Stage 1: build the frontend ──────────────────────────────
FROM node:20-slim AS frontend
WORKDIR /frontend
COPY frontend/package*.json ./
RUN npm install
COPY frontend/ ./
# Build with same-origin API (frontend is served by the backend).
RUN npm run build

# ── Stage 2: runtime (backend + built frontend) ──────────────
FROM node:20-slim
WORKDIR /app/backend
COPY backend/package*.json ./
RUN npm install --omit=dev
COPY backend/ ./
# Bring the built frontend in where the backend expects it.
COPY --from=frontend /frontend/dist /app/frontend/dist
ENV FRONTEND_DIST=/app/frontend/dist
ENV PORT=3001
EXPOSE 3001
CMD ["node", "src/server.js"]
