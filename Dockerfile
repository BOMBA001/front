# Этап сборки (builder)
FROM node:20-alpine AS builder  
WORKDIR /app

# Копируем файлы зависимостей для кэширования
COPY package.json yarn.lock* package-lock.json* ./

# Устанавливаем зависимости
RUN npm ci

# Копируем исходный код
COPY . .

# Собираем проект (Vite создаст файлы в /app/dist)
RUN npm run build

# Этап production
FROM nginx:1.29-alpine

# Удаляем дефолтную конфигурацию Nginx
# RUN rm /etc/nginx/conf.d/default.conf

# Копируем наш кастомный конфиг
# COPY ../../nginx/nginx.conf /etc/nginx/conf.d

# Копируем собранные файлы из этапа builder
COPY --from=builder /app/dist /usr/share/nginx/html

# Открываем порты 80, 443
EXPOSE 80 443

# Запускаем Nginx
CMD ["nginx", "-g", "daemon off;"]
