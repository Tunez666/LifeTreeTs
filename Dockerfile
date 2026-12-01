FROM node:24-bookworm-slim

WORKDIR /app

# Устанавливаем зависимости backend
COPY backend/package*.json ./
RUN npm ci

# Копируем исходный код
COPY backend/ ./

# Генерируем Prisma Client
RUN npx prisma generate

# Собираем NestJS
RUN npm run build

# Production-режим
ENV NODE_ENV=production

EXPOSE 3000

# Запускаем собранное приложение
CMD ["npm", "run", "start:prod"]
