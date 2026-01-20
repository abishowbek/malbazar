# MalBazar (Flutter)

Маркетплейс для покупки и продажи скота в Кыргызстане. Проект построен на Flutter + Firebase с Riverpod, feature-based архитектурой и локальным кэшем ленты.

## Структура проекта

```
lib/
  app.dart
  main.dart
  core/
    constants/regions.dart
    data/cache/listings_cache.dart
    locale_provider.dart
    providers.dart
    router/app_router.dart
    theme/
    utils/validators.dart
    widgets/
  features/
    auth/
    favorites/
    listings/
    onboarding/
    profile/
    report/
    search/
  l10n/
    app_localizations.dart
    arb/
```

## Запуск

1. Установите Flutter SDK (>=3.3).
2. Скачайте зависимости:
   ```bash
   flutter pub get
   ```
3. Настройте Firebase:
   - Создайте проект Firebase.
   - Добавьте Android-приложение (и iOS при необходимости).
   - Скачайте `google-services.json` в `android/app`.
   - Для iOS — `GoogleService-Info.plist` в `ios/Runner`.
4. Запустите:
   ```bash
   flutter run
   ```

## Firebase Auth (SMS)

Включите Phone Auth в Firebase Console → Authentication → Sign-in method.

## Firestore структуры

Коллекции:

```
listings/{listingId}
users/{userId}
users/{userId}/favorites/{listingId}
```

## Минимальные правила безопасности Firestore

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /listings/{listingId} {
      allow read: if true;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null
        && request.auth.uid == resource.data.sellerId;
    }

    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;

      match /favorites/{favoriteId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }
  }
}
```

## Заметки

- Гости могут смотреть ленту, карточки, фото и описание.
- Контакты, добавление и редактирование доступны только после входа (bottom sheet).
- Лента сохраняется локально через `SharedPreferences` и отображается при плохом интернете.
