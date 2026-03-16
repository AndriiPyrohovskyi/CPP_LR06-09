# School Management Flutter App

Flutter додаток для управління навчальним процесом в школі.

Підтримує: Web, Linux, Android, iOS

## Встановлення

```bash
export PATH="$HOME/Projects/flutter/bin:$PATH"
flutter pub get
```

## Налаштування

Переконайтесь що API запущено на `http://localhost:3000`

Якщо потрібно змінити адресу API, відредагуйте `lib/services/api_service.dart`

## Запуск

### Web
```bash
flutter run -d chrome
```

### Linux Desktop
```bash
flutter run -d linux
```

### Android
```bash
flutter run -d android
```

### iOS (потрібен macOS)
```bash
flutter run -d ios
```

## Функції

- Управління учнями (додавання, редагування, видалення)
- Управління вчителями
- Управління предметами
- Управління розкладом занять
- Управління оцінками
- Генерація звітів по оцінках учнів
- Фільтрація учнів по класу та предмету
- Фільтрація розкладу по класу та дню тижня
- Призначення вчителів до предметів
