# app1_profile_card — Student Digital ID

Student Digital ID and Profile Card for **Thomas Adewumi University**,
built for **TAU-CSC 307 — Mobile App Development with Flutter**.

| | |
| --- | --- |
| **Student** | Sunny Preye Sunny |
| **Matric number** | 24/10mss054 |
| **Department** | Software Engineering |
| **Institution** | Thomas Adewumi University |
| **Application ID** | `ng.edu.tau.csc307.app1_profile_card` |

## Session 1 — Foundation

This stage sets up the project structure and the pieces shared by every later
screen. It is intentionally **not** the finished profile card.

- Blue-and-white Material 3 theme with matching **light and dark** `ThemeData`
  (the app currently follows the device setting).
- Immutable `Student` model carrying the registered student details.
- Temporary **Foundation** landing screen that proves theming, the model and
  the `TAU` brand mark render correctly.

## Project structure

```
app1_profile_card/
├── lib/
│   ├── main.dart                  # App entry point, MaterialApp and theme mode
│   ├── models/student.dart        # Student data model
│   ├── screens/foundation_screen.dart
│   ├── theme/app_colors.dart      # Brand palette
│   ├── theme/app_theme.dart       # Light and dark ThemeData
│   └── widgets/tau_brand_mark.dart
├── test/widget_test.dart          # Model, theme and widget tests
├── android/  ios/  web/           # Platform projects
└── pubspec.yaml
```

## Dependencies

Only the packages that ship with a new Flutter project are used:
`flutter`, `material_ui` (Flutter 3.50's Material library), `cupertino_icons`,
plus the dev dependencies `flutter_test` and `flutter_lints`. No third-party
packages have been added.

## Getting started

Requires Flutter 3.50.4 (Dart 3.14.4) or newer.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Roadmap

| Session | Scope |
| --- | --- |
| 1 | Project setup, theme, student model, foundation screen |
| 2 | Complete Student Digital ID profile card interface |
| 3 | User-controlled dark-mode switch |
