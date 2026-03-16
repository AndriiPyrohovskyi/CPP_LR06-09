# School Management System

Система управління навчальним процесом в школі.

## Структура проекту

- `school-management-api/` - NestJS backend API
- `school_management_flutter/` - Flutter frontend (Web, Desktop, Mobile)

## Швидкий старт

### Автоматичний запуск (рекомендовано)

```bash
./start-all.sh
```

Цей скрипт автоматично запустить API та Flutter додаток в окремих вкладках терміналу.

### Окремий запуск

#### Тільки Backend (API)

```bash
./start-api.sh
```

API буде доступний на `http://localhost:3000`

#### Тільки Frontend (Flutter)

```bash
./start-flutter.sh
```

Скрипт запропонує вибрати платформу (Web/Linux/Android/iOS)

### Ручний запуск

#### Backend (API)

```bash
cd school-management-api
npm install
createdb school_management
npm run start:dev
```

API буде доступний на `http://localhost:3000`

#### Frontend (Flutter)

```bash
cd school_management_flutter
export PATH="$HOME/Projects/flutter/bin:$PATH"
flutter pub get
flutter run -d chrome
```

## Технології

### Backend
- NestJS
- TypeORM
- PostgreSQL
- TypeScript

### Frontend
- Flutter
- Provider (state management)
- HTTP client
- Material Design 3

## Функціонал

- Реєстрація та управління учнями
- Управління вчителями
- Управління предметами
- Оновлення розкладу занять
- Пошук учнів за класом або предметом
- Генерація звітів про оцінки учнів
- Призначення вчителя до предмету
- Управління оцінками

## Платформи

Flutter додаток підтримує:
- Web (Chrome, Firefox, Safari)
- Linux Desktop
- Android
- iOS

## API Endpoints

Детальну документацію API дивіться в `school-management-api/README.md`
