# Настройка Plasmic для визуального редактирования

## Что такое Plasmic?

Plasmic — это визуальный редактор для React-компонентов. Он позволяет редактировать дизайн блоков вашего сайта прямо в браузере, без написания кода.

## Быстрый старт

### Шаг 1: Инициализация проекта Plasmic

Выполните в терминале:

```bash
npx @plasmicapp/cli init
```

Следуйте инструкциям:
1. Войдите в аккаунт Plasmic (или создайте бесплатный на https://studio.plasmic.app)
2. Создайте новый проект или выберите существующий
3. Plasmic автоматически настроит конфигурацию

### Шаг 2: Запуск dev-сервера

Убедитесь, что dev-сервер запущен:

```bash
npm run dev
```

Ваш сайт будет доступен на `http://localhost:5176`

### Шаг 3: Открыть Plasmic Studio

1. Откройте браузер и перейдите на: `http://localhost:5176/plasmic-studio`
2. Или откройте Plasmic Studio онлайн: https://studio.plasmic.app
3. Выберите ваш проект

## Как использовать

### Редактирование существующих страниц

1. В Plasmic Studio создайте новый компонент или импортируйте существующий
2. Редактируйте блоки визуально: перетаскивайте элементы, меняйте цвета, шрифты, отступы
3. Изменения автоматически синхронизируются с вашим кодом

### Регистрация ваших компонентов

Чтобы редактировать ваши компоненты (Btn, Header, Input) в Plasmic, нужно их зарегистрировать.

#### Вариант 1: Автоматическая регистрация (рекомендуется)

После выполнения `npx @plasmicapp/cli init` Plasmic попросит зарегистрировать компоненты автоматически.

#### Вариант 2: Ручная регистрация

Используйте Plasmic CLI:

```bash
npx @plasmicapp/cli register-component src/components/Btn/Btn.jsx --name Btn
npx @plasmicapp/cli register-component src/modules/Header/Header.jsx --name Header
npx @plasmicapp/cli register-component src/components/Input/Input.jsx --name Input
```

### Создание новых блоков

1. В Plasmic Studio нажмите "Create Component"
2. Добавьте элементы (текст, изображения, кнопки)
3. Настройте стили и анимации
4. Экспортируйте компонент в код командой: `npx @plasmicapp/cli sync`

## Полезные команды

```bash
# Синхронизация изменений из Plasmic в код
npx @plasmicapp/cli sync

# Предпросмотр компонентов Plasmic
npm run dev
# Откройте http://localhost:5176/plasmic-studio

# Обновление Plasmic CLI
npm install -g @plasmicapp/cli
```

## Регистрация существующих компонентов

Ваши текущие компоненты, которые можно использовать в Plasmic:

- **Btn** (`src/components/Btn/Btn.jsx`) - Кнопка с настраиваемыми размерами
- **Header** (`src/modules/Header/Header.jsx`) - Шапка сайта
- **Button** (`src/components/Button/Button.jsx`) - Альтернативная кнопка
- **Input** (`src/components/Input/Input.jsx`) - Поле ввода
- **ShadcnCarousel** (`src/components/ShadcnCarousel/ShadcnCarousel.jsx`) - Карусель примеров

## Структура файлов

```
src/
├── plasmic-init.js          # Инициализация Plasmic
├── pages/
│   └── plasmic/
│       └── PlasmicHost.jsx  # Страница для редактора
└── constants/
    └── routers.js           # Маршрут /plasmic-studio
```

## Решение проблем

### Plasmic Studio не открывается

1. Убедитесь, что dev-сервер запущен: `npm run dev`
2. Проверьте, что порт 5176 свободен
3. Очистите кэш браузера

### Компоненты не отображаются

1. Убедитесь, что компоненты зарегистрированы: `npx @plasmicapp/cli list-components`
2. Выполните синхронизацию: `npx @plasmicapp/cli sync`

### Изменения не применяются

1. Выполните синхронизацию: `npx @plasmicapp/cli sync`
2. Перезапустите dev-сервер

## Дополнительные ресурсы

- Документация Plasmic: https://docs.plasmic.app
- Plasmic Studio: https://studio.plasmic.app
- Примеры компонентов: https://docs.plasmic.app/learn/ui-components

## Альтернативы

Если Plasmic не подходит, рассмотрите:
- **Builder.io** - визуальный редактор с похожим функционалом
- **Contentful** - для управления контентом
- **Strapi** - headless CMS

---

**Следующие шаги:**
1. Выполните `npx @plasmicapp/cli init`
2. Откройте `http://localhost:5176/plasmic-studio`
3. Начните редактировать дизайн визуально!

