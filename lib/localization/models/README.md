# Localization Models - Enum-Dispatcher Pattern

Эта папка содержит модели локализации для различных типов данных в приложении Резюме. Все модели следуют паттерну **Enum-as-a-Dispatcher**, где enum выступает маршрутизатором для извлечения данных из внешних источников.

## Архитектура Enum-Dispatcher

Каждая модель содержит:
- **Enum** как реестр ключей доступа к данным
- **Метод `resolve(source)`** - диспетчер, который извлекает данные из источника
- **Метод `call(source)`** - сокращенный вызов для удобства использования
- **Статический `_extractValue()`** - утилита для работы с разными типами источников

## Принцип работы

Enum не хранит константы строк, а знает **КАК** извлечь нужные данные из внешнего источника:

```dart
enum Contact {
  cell,
  email,
  location;

  String resolve(dynamic source) => switch (this) {
    Contact.cell => _extractValue(source, 'cell', 'Cell'),
    Contact.email => _extractValue(source, 'email', 'Email'),
    Contact.location => _extractValue(source, 'location', 'Location'),
  };
}
```

## Доступные модели

### 1. `strings.dart` - Базовые строки (традиционный подход)
Универсальные строки интерфейса: приветствия, ошибки, названия кнопок.

```dart
Text(Strings.welcome()) // "Welcome" или "Добро пожаловать"
```

### 2. `contact.dart` - Контактные данные
```dart
// С источником данных (Map)
final contactData = {'cell': '+1234567890', 'email': 'user@example.com'};
Text(Contact.cell(contactData)) // "+1234567890"

// С функцией перевода
Text(Contact.cell(_translateFunction)) // "Телефон" или "Cell"
```

### 3. `personal.dart` - Персональные данные
```dart
final personalData = {'born': '1990', 'marital': 'Single'};
Text(Personal.born(personalData)) // "1990"
Text(Personal.marital(_translateFunction)) // "Семейное положение"
```

### 4. `job.dart` - Опыт работы
```dart
final jobData = {
  'position': 'Senior Developer',
  'company': 'Tech Corp',
  'date': '2020-Present'
};
Text(Job.position(jobData)) // "Senior Developer"
Text(Job.present(_translateFunction)) // "Настоящее время"
```

### 5. `certificate.dart` - Сертификаты
```dart
final certData = {'name': 'Flutter Certified', 'issuer': 'Google'};
Text(Certificate.name(certData)) // "Flutter Certified"
Text(Certificate.verify(_translateFunction)) // "Проверить сертификат"
```

### 6. `section.dart` - Секции резюме
```dart
final sectionData = {'title': 'Skills', 'items': ['Dart', 'Flutter']};
Text(Section.title(sectionData)) // "Skills"
Text(Section.skills(_translateFunction)) // "Навыки"
```

### 7. `profile.dart` - Профиль
```dart
final profileData = {
  'name': 'John Doe',
  'position': 'Flutter Developer'
};
Text(Profile.name(profileData)) // "John Doe"
Text(Profile.professionalSummary(_translateFunction)) // "Профессиональное резюме"
```

## Поддерживаемые источники данных

Модели работают с различными типами источников:

### 1. Map<String, dynamic> - JSON-подобные данные
```dart
final data = {'cell': '+1234567890'};
Text(Contact.cell(data)) // "+1234567890"
```

### 2. Map<String, String> - простые строки
```dart
final translations = {'cell': 'Телефон'};
Text(Contact.cell(translations)) // "Телефон"
```

### 3. Function - функции перевода
```dart
String? translate(Contact key, {num? count}) => switch (key) {
  Contact.cell => 'Телефон',
  Contact.email => 'Email',
  _ => null,
};
Text(Contact.cell(translate)) // "Телефон"
```

## Exhaustiveness Checking

Паттерн обеспечивает **полноту покрытия** - компилятор заставляет обработать каждое значение enum:

```dart
String resolve(dynamic source) => switch (this) {
  Contact.cell => _extractValue(source, 'cell', 'Cell'),
  Contact.email => _extractValue(source, 'email', 'Email'),
  Contact.location => _extractValue(source, 'location', 'Location'),
  // Если добавить новое значение в enum, компилятор потребует обработать его здесь
};
```

## Преимущества Enum-Dispatcher Pattern

- **Type Safety**: Компилятор проверяет полноту обработки всех случаев
- **Zero Dependencies**: Enum не зависит от конкретных данных
- **Flexible Sources**: Работает с Map, Function, JSON, API ответами
- **Testability**: Легко мокать источники данных для тестов
- **Maintainability**: Добавление новых полей требует явной обработки
- **Performance**: Прямой доступ к данным без лишних абстракций

## Интеграция с Resume Models

```dart
// Вместо прямого доступа к данным
Text(_resume.profile.contact.cell)

// Используем Enum-Dispatcher для локализации
Text(Contact.cell(_resume.profile.contact.toJson()))
Text(Contact.cell(_translateFunction))
```

## Добавление новых языков

1. Создайте функцию перевода:
```dart
String? _translateToFr(Contact key, {num? count}) => switch (key) {
  Contact.cell => 'Téléphone',
  Contact.email => 'Email',
  Contact.location => 'Localisation',
  _ => null,
};
```

2. Используйте с моделями:
```dart
Text(Contact.cell(_translateToFr)) // "Téléphone"
```

Этот паттерн обеспечивает чистую архитектуру где enum - это **реестр знаний о структуре данных**, а не хранилище конкретных значений.
