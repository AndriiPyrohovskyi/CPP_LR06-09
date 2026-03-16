# Лабораторна робота № 7

**Тема:** Створення клієнта до RESTful API на Flutter

**Мета:** Розробити веб-клієнт для системи управління навчальним процесом у школі з використанням фреймворку Flutter та пакету `http` для взаємодії з раніше розробленим RESTful API.

---

## 1. Завдання

Реалізувати Flutter-клієнт, що забезпечує:

- відображення, додавання, редагування та видалення учнів, вчителів, предметів, розкладу та оцінок;
- взаємодію з RESTful API за допомогою HTTP-запитів;
- управління станом застосунку з використанням пакету `provider`;
- відображення звітів про успішність учнів.

---

## 2. Теоретичні відомості

**Flutter** -- UI-фреймворк від Google для створення крос-платформних застосунків з єдиної кодової бази. Застосунки Flutter компілюються у нативний код та підтримують платформи Web, Android, iOS, Linux, Windows та macOS.

**HTTP-клієнт** -- пакет `http` для Dart, що надає зручний інтерфейс для виконання HTTP-запитів (`GET`, `POST`, `PUT`, `DELETE`). Використовується для взаємодії з RESTful API.

**Provider** -- бібліотека для управління станом у Flutter, що реалізує патерн Observer. `ChangeNotifier` дозволяє публікувати зміни стану, а `Consumer` та `context.read()` -- підписуватися на них у віджетах.

**Material Design 3** -- остання версія дизайн-системи від Google, реалізована у Flutter через `ThemeData` з параметром `useMaterial3: true`.

---

## 3. Опис реалізації

### 3.1 Структура проекту

```
school_management_flutter/
  lib/
    main.dart                  -- точка входу, навігація
    models/
      models.dart              -- моделі даних (Student, Teacher, Subject, Schedule, Grade, GradeReport)
    services/
      api_service.dart         -- HTTP-клієнт для взаємодії з API
    providers/
      app_provider.dart        -- управління станом (ChangeNotifier)
    screens/
      students_screen.dart     -- екран управління учнями
      teachers_screen.dart     -- екран управління вчителями
      subjects_screen.dart     -- екран управління предметами
      schedule_screen.dart     -- екран розкладу занять
      grades_screen.dart       -- екран оцінок
      reports_screen.dart      -- екран звітів
  pubspec.yaml
```

### 3.2 Моделі даних

Моделі оголошені у файлі `models/models.dart`. Кожна модель містить конструктор, фабричний метод `fromJson()` для десеріалізації відповіді API та метод `toJson()` для серіалізації запиту.

Перелік моделей:
- `Student` -- учень (id, name, birthDate, classNumber, grades);
- `Teacher` -- вчитель (id, name);
- `Subject` -- предмет (id, name, hoursPerWeek, teacherId, teacher);
- `Schedule` -- запис розкладу (id, dayOfWeek, time, classNumber, subjectId, teacherId, subject, teacher);
- `Grade` -- оцінка (id, score, date, studentId, subjectId, subject);
- `GradeReport` -- звіт про успішність (student, subjects);
- `SubjectGrade` -- успішність по предмету (subject, grades, average).

### 3.3 Сервіс API (`api_service.dart`)

Клас `ApiService` інкапсулює всі HTTP-запити до API. Базова URL-адреса: `http://localhost:3000`.

Реалізовані методи:

| Метод                                    | HTTP   | Опис                                   |
|------------------------------------------|--------|----------------------------------------|
| `getStudents({classNumber, subjectId})`  | GET    | Отримати список учнів (з фільтрацією)  |
| `getStudent(id)`                         | GET    | Отримати учня за ID                    |
| `createStudent(student)`                 | POST   | Створити учня                          |
| `updateStudent(id, student)`             | PUT    | Оновити учня                           |
| `deleteStudent(id)`                      | DELETE | Видалити учня                          |
| `getStudentReport(id)`                   | GET    | Отримати звіт про успішність учня      |
| `getTeachers()`                          | GET    | Отримати список вчителів               |
| `createTeacher(teacher)`                 | POST   | Створити вчителя                       |
| `deleteTeacher(id)`                      | DELETE | Видалити вчителя                       |
| `getSubjects()`                          | GET    | Отримати список предметів              |
| `createSubject(subject)`                 | POST   | Створити предмет                       |
| `assignTeacher(subjectId, teacherId)`    | PUT    | Призначити вчителя до предмету         |
| `deleteSubject(id)`                      | DELETE | Видалити предмет                       |
| `getSchedules({classNumber, day})`       | GET    | Отримати розклад (з фільтрацією)       |
| `createSchedule(schedule)`              | POST   | Створити запис розкладу               |
| `updateSchedule(id, schedule)`          | PUT    | Оновити запис розкладу                |
| `deleteSchedule(id)`                    | DELETE | Видалити запис розкладу               |
| `getGrades()`                            | GET    | Отримати список оцінок                 |
| `createGrade(grade)`                    | POST   | Додати оцінку                          |
| `deleteGrade(id)`                       | DELETE | Видалити оцінку                        |

Кожен метод перевіряє HTTP-статус відповіді та у разі помилки генерує виняток типу `Exception`.

### 3.4 Управління станом (`app_provider.dart`)

Клас `AppProvider` розширює `ChangeNotifier` і є єдиним джерелом стану для всього застосунку. Зберігає:
- списки: `students`, `teachers`, `subjects`, `schedules`, `grades`;
- прапорець завантаження: `loading`;
- повідомлення про помилку: `error`.

При виконанні операції встановлюється `loading = true` та викликається `notifyListeners()`, що оновлює всі підписані віджети. Після завершення операції дані оновлюються повторним запитом до API.

`AppProvider` реєструється у кореневому віджеті застосунку через `ChangeNotifierProvider`.

### 3.5 Навігація (`main.dart`)

Застосунок використовує `NavigationBar` (Material 3) з шістьма вкладками:

| Вкладка  | Іконка                | Екран               |
|----------|-----------------------|---------------------|
| Учні     | Icons.people          | StudentsScreen      |
| Вчителі  | Icons.person          | TeachersScreen      |
| Предмети | Icons.book            | SubjectsScreen      |
| Розклад  | Icons.schedule        | ScheduleScreen      |
| Оцінки   | Icons.grade           | GradesScreen        |
| Звіти    | Icons.analytics       | ReportsScreen       |

При виборі вкладки індекс зберігається у стані `_HomePageState`, а відповідний екран відображається у тілі `Scaffold`.

### 3.6 Екрани

Кожен екран реалізований як `StatefulWidget`. При ініціалізації (в `initState`) через `WidgetsBinding.instance.addPostFrameCallback` викликається метод завантаження даних з `AppProvider`. Відображення даних виконується через `Consumer<AppProvider>`, який автоматично перебудовує дерево віджетів при зміні стану.

Спільні елементи всіх екранів:
- індикатор завантаження (`CircularProgressIndicator`) під час запиту;
- відображення повідомлення про помилку при невдалому запиті;
- список записів у вигляді `ListView` з картками (`Card`);
- кнопка `FloatingActionButton` для додавання нового запису;
- діалогові вікна `AlertDialog` для створення, редагування та підтвердження видалення.

**Екран учнів** додатково підтримує фільтрацію за класом та відображення звіту про успішність окремого учня в діалоговому вікні.

**Екран звітів** дозволяє обирати клас зі списку та формувати зведений звіт по всьому класу з можливістю перегляду детального звіту по кожному учню.

### 3.7 Залежності

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  http: ^1.6.0
  provider: ^6.1.5+1
  intl: ^0.20.2
```

### 3.8 Запуск

```bash
cd school_management_flutter
flutter pub get
flutter run -d chrome
```

---

## 4. Висновки

В ході виконання лабораторної роботи було розроблено Flutter-клієнт для системи управління школою, який взаємодіє з RESTful API через HTTP-запити. Реалізовано шість екранів з повним CRUD-функціоналом для кожного з ресурсів. Для управління станом застосунку застосовано патерн Provider, який забезпечує реактивне оновлення інтерфейсу при зміні даних. Застосунок розроблено з дотриманням рекомендацій Material Design 3 і підтримує запуск у браузері як веб-застосунок.
