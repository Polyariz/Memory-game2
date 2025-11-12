# 🧩 Memory Game - Flutter версия

## 📖 О проекте

Memory Game - это классическая игра на память, портированная с JavaScript/HTML/CSS на Flutter/Dart. Игра представляет собой карточную игру, где нужно найти все пары одинаковых эмодзи, переворачивая карточки.

## ✨ Особенности

- 🎮 **Три уровня сложности**:
  - **Легкий**: 2x5 сетка, 5 пар, 1 минута
  - **Средний**: 3x6 сетка, 9 пар, 2 минуты
  - **Сложный**: 4x8 сетка, 16 пар, 3 минуты

- ⏱️ **Таймер обратного отсчета** - успейте найти все пары до истечения времени
- 🔢 **Счетчик ходов** - отслеживание количества попыток
- 🎨 **Красивая анимация** - плавные переходы при переворачивании карточек
- 📱 **Адаптивный дизайн** - работает на всех устройствах
- 🏆 **Экран победы/поражения** - с детальной статистикой игры

## 🚀 Установка и запуск

### Предварительные требования

1. **Flutter SDK** (версия 3.0.0 или выше)
   - Скачайте с официального сайта: https://flutter.dev/docs/get-started/install
   - Следуйте инструкциям для вашей операционной системы

2. **Visual Studio Code** (рекомендуется)
   - Скачайте с: https://code.visualstudio.com/
   - Установите расширения:
     - Flutter (от Dart Code)
     - Dart (от Dart Code)

### Установка Flutter (кратко)

#### Windows:
```bash
# Скачайте Flutter SDK с flutter.dev
# Распакуйте в C:\src\flutter
# Добавьте в PATH: C:\src\flutter\bin

flutter doctor
```

#### macOS:
```bash
# Установите через Homebrew
brew install --cask flutter

# Или скачайте напрямую
# https://docs.flutter.dev/get-started/install/macos

flutter doctor
```

#### Linux:
```bash
# Скачайте и распакуйте Flutter
cd ~/development
tar xf ~/Downloads/flutter_linux_*.tar.xz

# Добавьте в PATH
export PATH="$PATH:`pwd`/flutter/bin"

flutter doctor
```

### Запуск проекта

1. **Откройте проект в VS Code**:
```bash
cd flutter_app
code .
```

2. **Установите зависимости**:
```bash
flutter pub get
```

3. **Проверьте подключенные устройства**:
```bash
flutter devices
```

4. **Запустите приложение**:

   **Для Android:**
   ```bash
   flutter run
   ```

   **Для iOS (только на macOS):**
   ```bash
   flutter run
   ```

   **Для Web:**
   ```bash
   flutter run -d chrome
   ```

   **Для Windows:**
   ```bash
   flutter run -d windows
   ```

## 📁 Структура проекта

```
flutter_app/
├── lib/
│   ├── main.dart                           # Точка входа приложения
│   ├── models/                             # Модели данных
│   │   ├── game_card.dart                  # Модель игровой карточки
│   │   ├── game_difficulty.dart            # Модель уровня сложности
│   │   └── game_constants.dart             # Константы игры
│   ├── providers/                          # Управление состоянием
│   │   └── game_provider.dart              # Провайдер игровой логики
│   ├── screens/                            # Экраны приложения
│   │   └── game_screen.dart                # Главный экран игры
│   └── widgets/                            # UI компоненты
│       ├── memory_card_widget.dart         # Виджет карточки
│       ├── game_board_widget.dart          # Виджет игровой доски
│       ├── game_header_widget.dart         # Виджет заголовка
│       ├── game_completed_dialog.dart      # Диалог завершения
│       └── difficulty_selector_widget.dart # Виджет выбора сложности
├── pubspec.yaml                            # Зависимости проекта
├── analysis_options.yaml                   # Настройки линтера
└── README_RU.md                            # Эта инструкция
```

## 🎮 Как играть

1. **Запустите игру** - нажмите кнопку "Start"
2. **Переворачивайте карточки** - кликайте по карточкам, чтобы открыть эмодзи
3. **Находите пары** - запоминайте расположение эмодзи и ищите совпадения
4. **Выигрывайте** - найдите все пары до истечения времени!

### Правила:
- За один ход можно открыть только 2 карточки
- Если карточки совпали, они остаются открытыми
- Если не совпали, они переворачиваются обратно через 0.5 секунды
- Побеждает тот, кто найдет все пары до истечения времени

### Настройки:
- Нажмите на иконку ⚙️ в правом верхнем углу
- Выберите уровень сложности
- Игра автоматически перезапустится с новыми настройками

## 🛠️ Технические детали

### Использованные технологии:
- **Flutter 3.0+** - UI фреймворк
- **Dart 3.0+** - язык программирования
- **Provider** - управление состоянием
- **Material Design 3** - дизайн система

### Архитектура:
- **MVVM** паттерн (Model-View-ViewModel)
- **Provider** для state management
- **Модульная структура** для легкой поддержки

### Основные компоненты:

#### GameProvider (providers/game_provider.dart)
Центральный провайдер, управляющий всей логикой игры:
- ✅ Инициализация игровой доски
- ✅ Генерация случайных эмодзи
- ✅ Обработка кликов по карточкам
- ✅ Проверка совпадений
- ✅ Управление таймером
- ✅ Подсчет ходов
- ✅ Определение победы/поражения

#### Models (models/)
- **GameCard**: модель карточки с id, emoji, состоянием
- **GameDifficulty**: настройки уровней сложности
- **GameConstants**: константы (цвета, эмодзи, задержки)

#### Widgets (widgets/)
- **MemoryCardWidget**: отдельная карточка с анимацией
- **GameBoardWidget**: сетка карточек
- **GameHeaderWidget**: таймер, кнопки, счетчик
- **GameCompletedDialog**: диалог результата игры
- **DifficultySelectorWidget**: выбор сложности

## 📝 Сравнение с оригинальной версией

| Функционал | JavaScript | Flutter/Dart |
|------------|------------|--------------|
| Список эмодзи | `emojiList[]` | `GameConstants.emojiList` |
| Уровни сложности | `levels{}` | `GameDifficulty` класс |
| Таймер | `setInterval()` | `Timer.periodic()` |
| Состояние игры | Глобальные переменные | `GameProvider` (Provider) |
| UI компоненты | HTML/CSS | Flutter Widgets |
| Анимации | CSS transitions | `AnimatedContainer`, `AnimatedSwitcher` |
| Событие клика | `onclick="handleCardClick()"` | `GestureDetector(onTap:)` |
| Управление DOM | `document.getElementById()` | Реактивные виджеты |

### Все функции портированы полностью:
✅ Генерация случайных эмодзи
✅ Дублирование и перемешивание карточек (Fisher-Yates алгоритм)
✅ Таймер обратного отсчета
✅ Счетчик ходов
✅ Проверка совпадений
✅ Задержка перед переворотом несовпавших карточек (500мс)
✅ Три уровня сложности
✅ Диалог завершения игры
✅ Кнопка "Играть снова"
✅ Все анимации и эффекты

## 🐛 Отладка

### Если приложение не запускается:

1. **Проверьте установку Flutter**:
```bash
flutter doctor -v
```

2. **Очистите кэш**:
```bash
flutter clean
flutter pub get
```

3. **Проверьте зависимости**:
```bash
flutter pub outdated
```

### Если есть проблемы с Provider:
```bash
# Убедитесь, что provider установлен
flutter pub add provider
```

## 🔧 Сборка для продакшена

### Android APK:
```bash
flutter build apk --release
# Файл будет в: build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle (для Google Play):
```bash
flutter build appbundle --release
# Файл будет в: build/app/outputs/bundle/release/app-release.aab
```

### iOS (требуется macOS и Xcode):
```bash
flutter build ios --release
# Откройте Xcode для финальной сборки
```

### Web:
```bash
flutter build web --release
# Файлы будут в: build/web/
```

### Windows:
```bash
flutter build windows --release
# Файлы будут в: build/windows/runner/Release/
```

## 📱 Тестирование на устройствах

### Android:
1. Включите режим разработчика на телефоне
2. Включите отладку по USB
3. Подключите телефон к компьютеру
4. Запустите: `flutter run`

### iOS (только macOS):
1. Подключите iPhone к Mac
2. Доверьтесь компьютеру на iPhone
3. Откройте Xcode и настройте подпись
4. Запустите: `flutter run`

### Web:
```bash
flutter run -d chrome
# или
flutter run -d edge
# или
flutter run -d web-server --web-port=8080
```

## 🎯 Дополнительные возможности

Вы можете расширить игру:
- 🔊 Добавить звуковые эффекты
- 💾 Сохранять лучшие результаты
- 🏅 Добавить таблицу лидеров
- 🌍 Мультиязычность
- 🎨 Темы оформления
- 📊 Статистику игр

## ❓ Частые вопросы

**Q: Можно ли запустить на старых версиях Android?**
A: Минимальная версия Android - 5.0 (API 21). Можно изменить в android/app/build.gradle

**Q: Работает ли офлайн?**
A: Да, игра полностью работает без интернета

**Q: Можно ли изменить список эмодзи?**
A: Да, отредактируйте `GameConstants.emojiList` в lib/models/game_constants.dart

**Q: Как добавить свой уровень сложности?**
A: Добавьте новую константу в `GameDifficulty` класс (lib/models/game_difficulty.dart)

## 📄 Лицензия

Этот проект портирован из оригинальной JavaScript версии: https://github.com/crisgon/Memory-game

## 👨‍💻 Автор порта

Портировано на Flutter/Dart из оригинальной JavaScript версии.

## 🤝 Вклад в проект

Приветствуются любые улучшения! Создавайте Pull Requests.

---

**Приятной игры! 🎮**
