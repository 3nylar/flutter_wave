# Tado

<strong>Get it out of your head. Get it into Tado.</strong>

A simple, focused To-Do application built with Flutter and Dart.

---

## About

**Tado** is a lightweight To-Do application built with the **Flutter framework** and **Dart**.

The idea is simple: capture tasks, keep track of what needs to be done, and mark things complete without turning a basic task list into an overwhelming productivity system.

> **Create → Do → Complete.**

---

## Features

- Create tasks
- Mark tasks as complete
- Remove tasks
- View your task list
- Mobile-first interface
- Lightweight Flutter application

---

## Design Philosophy

Tado is intentionally simple.

The experience is focused around:

```text
CREATE
  │
  ▼
 TASK
  │
  ▼
 DO
  │
  ▼
COMPLETE
```

---

## Built With

- **Flutter** — cross-platform UI framework
- **Dart** — application programming language

---

## Project Structure

```text
Tado/
├── android/
├── ios/
├── lib/
├── test/
├── assets/
├── pubspec.yaml
└── README.md
```

---

## Getting Started

### Prerequisites

You'll need:

- [Flutter](https://docs.flutter.dev/get-started/install)
- Dart SDK (included with Flutter)
- An Android emulator, iOS simulator, or physical device

Check your Flutter installation:

```bash
flutter doctor
```

### 1. Clone the repository

```bash
git clone https://github.com/3nylar/Tado.git
cd Tado
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Run the application

```bash
flutter run
```

---

## Testing

Run the Flutter test suite:

```bash
flutter test
```

Run static analysis:

```bash
flutter analyze
```

---

## Screenshots

- Home / task list
- Creating a task
- Completed task
- Empty task state

Example:

```markdown
![Tado Home Screen](assets/screenshots/home.png)
```

---

## Building

### Android

```bash
flutter build apk --release
```

Or:

```bash
flutter build appbundle --release
```

### iOS

On macOS with Xcode configured:

```bash
flutter build ios --release
```

---

## What This Project Demonstrates

Tado provides hands-on experience with:

- Building mobile interfaces with Flutter
- Writing application logic with Dart
- Managing interactive UI state
- Handling user input
- Creating reusable Flutter widgets
- Structuring a cross-platform mobile project
- Testing Flutter applications
- Building and running mobile applications

---

## Future Improvements

- [ ] Persistent local storage
- [ ] Task categories
- [ ] Due dates
- [ ] Priority levels
- [ ] Search and filtering
- [ ] Dark mode
- [ ] Task editing
- [ ] Notifications and reminders
- [ ] Animations and transitions
- [ ] Cloud synchronization
- [ ] User accounts
- [ ] Recurring tasks

These are future ideas, not claims about currently implemented functionality.

---

## Contributing

Contributions and suggestions are welcome.

1. Fork the repository.
2. Create a feature branch.
3. Make your changes.
4. Run `flutter analyze`.
5. Run `flutter test`.
6. Open a pull request describing your changes.

---

## Author

**3nylar**

Tado was built as a hands-on exploration of Flutter, Dart, and cross-platform mobile application development.

---

<p align="center">
  <strong>Tado — Create. Do. Complete.</strong>
</p>
