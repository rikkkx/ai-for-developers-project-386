# Календарь встреч


[![hexlet-check](https://github.com/rikkkx/ai-for-developers-project-386/actions/workflows/hexlet-check.yml/badge.svg)](https://github.com/rikkkx/ai-for-developers-project-386/actions)

Разработайте совместно с ИИ сервис для бронирования календаря

Учебный проект Хекслета: https://ru.hexlet.io/programs/ai-for-developers
Как это должно работать: https://files.hexlet.app/a/2ipc5m

## Стек

- **Backend**: Python 3.12, FastAPI, SQLAlchemy 2 (async) + asyncpg, Alembic
- **Frontend**: React 19, Vite, TypeScript
- **Инфраструктура**: Docker Compose (Postgres 17, nginx, uvicorn)

## Установка

Клонирование и запуск (нужны [Docker](https://docs.docker.com/get-docker/) и Docker Compose):

```bash
git clone https://github.com/rikkkx/ai-for-developers-project-386.git
cd ai-for-developers-project-386
cp .env.example .env
docker compose up --build
```

При старте backend применяет миграции Alembic и поднимает API; frontend собирается в статику и раздаётся nginx, который проксирует `/api` на backend.

## Использование

Откройте <http://localhost:8000>:

1. Система спросит «Кто ты?» — введите имя.
2. Имя сохранится в базе, и при каждом визите система будет приветствовать вас: «Привет, {имя}!». Пользователь запоминается по cookie, поэтому данные переживают перезапуск `docker compose down && up`.

API доступно для отладки напрямую: <http://localhost:8001/api/health>.

Локальная разработка без Docker:

```bash
# backend: uv + Postgres на localhost:5432 (см. backend/.env.example)
cd backend && uv sync && uv run alembic upgrade head && uv run uvicorn app.main:app --port 8001
# frontend: Vite dev-сервер с прокси /api на :8001
cd frontend && npm install && npm run dev
```

Линтеры: `cd backend && uv run ruff check app alembic`, `cd frontend && npm run lint`.

Версии инструментов (node 22, python 3.12, uv, pnpm) закреплены через [mise](https://mise.jdx.dev/): у каждой папки (`api`, `frontend`, `backend`) свой `mise.toml`, корневой делегирует задачи в них:

```bash
mise run install   # зависимости во всех папках
mise run build     # api и frontend
mise run lint      # frontend и backend
mise run check     # проверка api и линтеры
mise run start     # весь сервис сразу: http://localhost:8000
mise run api:check # задача одной папки
```

Контракт API описан на TypeSpec в `api/`; `api/tsp-output/schema/openapi.yaml` генерируется (`mise run api:build`) и коммитится.

---

<details>
<summary>Автоматические тесты Хекслета</summary>

Тесты запускаются на каждый коммит. За запуск отвечает файл `.github/workflows/hexlet-check.yml` — не удаляйте и не переименовывайте ни его, ни репозиторий.

</details>

## О Хекслете

[Хекслет](https://ru.hexlet.io/) — школа программирования: авторские программы обучения с практикой, поддержкой наставников и реальными проектами, которые остаются в резюме. Этот репозиторий — один из таких проектов.
