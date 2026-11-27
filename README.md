# LifeTree

A full-stack task and workspace management application. Users can register, sign in, create workspaces, organize tasks, and track their progress.

## Features

- User registration and login with JWT-based authentication
- Workspaces linked to their owners
- Task management inside workspaces
- Task statuses: `todo`, `in_progress`, and `done`
- Dashboard endpoints for workspace and task data
- DTO validation for incoming API requests

## Tech stack

- **Backend:** Node.js, TypeScript, NestJS
- **Frontend:** React, TypeScript, Vite
- **Database:** PostgreSQL
- **ORM:** Prisma
- **Authentication:** JWT, Passport, bcrypt
- **Infrastructure:** Docker Compose, Redis service

## Run locally with Docker

Requirements: Docker Engine and Docker Compose.

1. Clone the repository.
2. Create your local environment file:

   ```bash
   cp .env.example .env
   ```

3. Set unique local values for `POSTGRES_PASSWORD`, the matching password in `DATABASE_URL`, and `JWT_SECRET`.
4. Start the application:

   ```bash
   docker compose up --build
   ```

5. Apply Prisma migrations:

   ```bash
   docker compose exec backend npx prisma migrate deploy
   ```

The development services are available at:

- Frontend: http://localhost:5173
- Backend: http://localhost:3000

Stop the services with `docker compose down`. Add `-v` only if you also want to delete the local database and Redis volumes.

## Environment variables

Create `.env` from `.env.example`. Never commit your local `.env` file or real credentials.

| Variable | Purpose |
|---|---|
| `POSTGRES_DB`, `POSTGRES_USER`, `POSTGRES_PASSWORD` | PostgreSQL container configuration |
| `DATABASE_URL` | PostgreSQL connection string used by Prisma |
| `JWT_SECRET` | Secret used to sign JWTs |

## Project structure

- `backend/` — NestJS API, Prisma schema and migrations
- `frontend/` — React application
- `compose.yml` — local development services

This is a personal learning project and is not presented as a production-ready service.
