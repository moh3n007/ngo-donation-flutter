# NGO Donation — donor mobile app

Android-first Flutter application for **donor-only** users: authentication, donor profile, aid requests, inventory, donations, and in-app notifications. Product rules and scope live in [`AGENTS.md`](AGENTS.md); the build plan is [`docs/roadmap.md`](docs/roadmap.md).

## Prerequisites

- [Flutter](https://docs.flutter.dev/get-started/install) (stable channel). This repo was bootstrapped with Flutter 3.x / Dart 3.x.
- For Android: Android Studio (or SDK + command-line tools), accepted SDK licenses (`flutter doctor --android-licenses`), and a device or emulator.

## Quick start

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Use `flutter devices` to pick a target. If no Android device/emulator is available, you can run on **macOS** or **Chrome** for smoke tests (`flutter run -d macos` or `flutter run -d chrome`).

## Project layout

- `lib/` — application code (`main.dart`, plus `app/`, `core/`, `features/`, `generated/` per [`docs/folder-structure.md`](docs/folder-structure.md))
- `docs/` — architecture, API, UI, and workflow documentation
- `test/` — unit and widget tests

## Git workflow

See [`docs/git-workflow.md`](docs/git-workflow.md) for branches, commits, and how generated API clients are handled.

## License

Private / as specified by the repository owner.
