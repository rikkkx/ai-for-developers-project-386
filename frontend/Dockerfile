# --- Сборка статики ---
FROM node:22-alpine AS build

RUN corepack enable

WORKDIR /app

COPY api/tsp-output/schema api/tsp-output/schema

WORKDIR /app/frontend

COPY frontend/package.json frontend/pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile

COPY frontend/ ./
RUN pnpm exec kubb generate --force && pnpm exec tsc -b && pnpm exec vite build


# --- Раздача статики и прокси на backend ---
FROM nginx:1.27-alpine

COPY frontend/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/frontend/dist /usr/share/nginx/html

EXPOSE 80
