//
//  README.md
//  Shop
//
//  Created by Тарас Шапаренко on 06.09.2025.
//
# 📱 Shop iOS App

Демонстрационное iOS-приложение с авторизацией через **Firebase Auth** (Google / Apple) и базовой навигацией через **TabBar**.
1.🚀 Инструкция по запуску
Клонируем репозиторий
git clone https://github.com/shaparenkojr/Shop.git
cd Shop
Открываем проект в Xcode
Открой Shop.xcodeproj или Shop.xcworkspace (если используешь CocoaPods).
Устанавливаем зависимости
Xcode 15+
Swift 5.9+
Firebase через Swift Package Manager:
В Xcode → File → Add Packages...
Вставить ссылку:
https://github.com/firebase/firebase-ios-sdk.git
Выбрать нужные модули (Auth, Core и т.д.) (Targets -> Shop -> Capibitiy)
 Настраиваем Firebase
Создать проект в Firebase Console.
Включить Authentication → Google и Apple.
Скачать GoogleService-Info.plist и добавить его в папку проекта Shop/.
Добавить REVERSED_CLIENT_ID из plist в URL Types:
Targets → Info → URL Types → + → вставить REVERSED_CLIENT_ID
Включить Capabilities:
Sign in with Apple
Sign in with Google
Mock GoogleService-Info.plist (без реальных ключей)
<plist version="1.0">
<dict>
    <key>API_KEY</key>
    <string>YOUR_API_KEY</string>
    <key>CLIENT_ID</key>
    <string>YOUR_CLIENT_ID</string>
    <key>REVERSED_CLIENT_ID</key>
    <string>com.googleusercontent.apps.YOUR_ID</string>
    <key>PROJECT_ID</key>
    <string>shop-app</string>
</dict>
</plist>
Это позволит проекту компилироваться без настоящих ключей. Для полноценного теста Google/Apple Sign-In нужно использовать реальный plist.
Запуск приложения
Выбрать симулятор или реальное устройство.
Нажать Run (Cmd + R) в Xcode.
После успешного запуска появится экран авторизации.
Тестирование логина
Нажать на кнопки Google / Apple.
Если пользователь уже залогинен — сразу откроется Главный экран.
2.🔹 Firebase Setup (без ключей)
Создать проект в Firebase Console.
Включить Authentication → Google и Apple.
Скачать GoogleService-Info.plist и добавить его в проект Xcode (Shop/).
Для демонстрационных целей можно использовать mock-файл:
<plist version="1.0">
<dict>
    <key>API_KEY</key>
    <string>YOUR_API_KEY</string>
    <key>CLIENT_ID</key>
    <string>YOUR_CLIENT_ID</string>
    <key>REVERSED_CLIENT_ID</key>
    <string>com.googleusercontent.apps.YOUR_ID</string>
    <key>PROJECT_ID</key>
    <string>shop-app</string>
</dict>
</plist>
В Xcode → Targets → Info → URL Types → добавить REVERSED_CLIENT_ID из plist.
Включить Capabilities:
Sign in with Apple
Sign in with Google
После этого проект может компилироваться и запускаться локально, даже если настоящие ключи отсутствуют (логин будет работать только при наличии реальных plist и настройки в Firebase).




3.## 🏗 Архитектура проекта

Приложение построено на **MVVM** с использованием **SwiftUI** и **Firebase**.
Выбор MVVM обусловлен удобным разделением ответственности и нативной интеграцией с декларативным UI.

### Основные слои

- **Model**
  Хранит данные пользователя и бизнес-объекты.

- **ViewModel**
  Содержит бизнес-логику и управляет состоянием, которое отображается во `View`.
  Работает с Firebase/Auth и подготавливает данные для отображения.
  Примеры:
  - `AuthViewModel` — авторизация через Google/Apple.
  - `MainScreenViewModel` — управление состоянием главной страницы.

- **View**
  SwiftUI-экраны, подписанные на `@StateObject` или `@ObservedObject` для работы с ViewModel.

### Firebase-интеграция

- Используется **FirebaseAuth** для входа через Google и Apple.
- Конфиг загружается из `GoogleService-Info.plist`.
- Данные о пользователе передаются в `AuthViewModel`, откуда `View` подписывается на состояние (`isSignedIn`, `user`).

### Почему MVVM?

- SwiftUI удобно работает с **ObservableObject** и `@Published` свойствами.
- Легко писать **Unit-тесты** для ViewModel, не затрагивая UI.
- Упрощается расширение проекта: можно добавлять новые экраны без изменения логики существующих.



4.## ✨ Что улучшить для production


Текущая версия проекта демонстрационная: авторизация через Firebase, базовый UI и навигация.
Для продакшн-версии потребуется доработка по нескольким направлениям:

### 🔒 Безопасность
- Использовать **Keychain** для хранения токенов авторизации вместо UserDefaults.
- Включить **App Transport Security (ATS)** для безопасных сетевых соединений (HTTPS).
- Настроить **обфускацию кода** и **защиту от взлома** (например, через Firebase App Check).
- Добавить защиту от повторного входа и контроль времени жизни токена.

### 📲 Пользовательский опыт
- Добавить **Splash Screen** с анимацией или прогрессом инициализации Firebase.
- Реализовать **автоматический вход** (silent sign-in), чтобы пользователь не вводил данные при каждом запуске.
- Сделать **экран ошибок** (например, «Нет соединения», «Ошибка авторизации») с возможностью повторить действие.
- Улучшить TabBar — кастомный дизайн, поддержка адаптивной иконографии (SF Symbols / свои иконки).

### 🧩 Архитектура и код
- Вынести сетевой слой на **Combine** или `async/await` с отдельным `NetworkService`.
- Использовать **Dependency Injection** для ViewModel, чтобы улучшить тестируемость.
- Ввести единый **Router/Coordinator** для навигации, чтобы убрать логику переходов из View.
- Настроить **модульность**: отделить Auth, Main, Profile в отдельные SwiftPM-модули.

### ✅ Тестирование
- Unit-тесты для `AuthViewModel` (валидация, авторизация, ошибки).
- UI-тесты для навигации и корректного отображения TabBar.
- Snapshot-тесты для стабильности интерфейса при изменениях.

### 🌐 Локализация и масштабируемость
- Добавить поддержку **многоязычности** (Localizable.strings).
- Вынести все константы (цвета, строки, размеры) в отдельные файлы (например, `AppTheme`).
- Поддержка **Dynamic Type** (адаптация к размеру шрифта пользователя).
- Поддержка **Dark Mode**.

### 📡 Инфраструктура
- Настроить **CI/CD** (GitHub Actions или Bitrise) для автоматических сборок и тестов.
- Добавить **Crashlytics / Analytics** (Firebase или аналог) для мониторинга в продакшне.
- Включить **App Distribution** (TestFlight) для тестирования командой.

---

Хочу к вам в команду)
