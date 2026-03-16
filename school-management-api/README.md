# School Management API

NestJS API для управління навчальним процесом в школі.

## Встановлення

```bash
npm install
```

## Налаштування

Створіть PostgreSQL базу даних:

```bash
createdb school_management
```

Налаштуйте `.env` файл з параметрами підключення до БД.

## Запуск

```bash
npm run start:dev
```

API буде доступний на `http://localhost:3000`

## Endpoints

### Students
- POST /students - Створити учня
- GET /students - Отримати всіх учнів
- GET /students?class=5A - Фільтр по класу
- GET /students?subject=uuid - Фільтр по предмету
- GET /students/:id - Отримати учня
- GET /students/:id/report - Звіт по оцінках
- GET /students/class/:classNumber/report - Звіт по класу
- PUT /students/:id - Оновити учня
- DELETE /students/:id - Видалити учня

### Teachers
- POST /teachers - Створити вчителя
- GET /teachers - Отримати всіх вчителів
- GET /teachers/:id - Отримати вчителя
- PUT /teachers/:id - Оновити вчителя
- DELETE /teachers/:id - Видалити вчителя

### Subjects
- POST /subjects - Створити предмет
- GET /subjects - Отримати всі предмети
- GET /subjects/:id - Отримати предмет
- PUT /subjects/:id - Оновити предмет
- PUT /subjects/:id/assign-teacher - Призначити вчителя
- DELETE /subjects/:id - Видалити предмет

### Schedules
- POST /schedules - Створити розклад
- GET /schedules - Отримати весь розклад
- GET /schedules?class=5A - Фільтр по класу
- GET /schedules?day=Monday - Фільтр по дню
- GET /schedules/:id - Отримати запис розкладу
- PUT /schedules/:id - Оновити розклад
- DELETE /schedules/:id - Видалити запис

### Grades
- POST /grades - Створити оцінку
- GET /grades - Отримати всі оцінки
- GET /grades/:id - Отримати оцінку
- DELETE /grades/:id - Видалити оцінку
