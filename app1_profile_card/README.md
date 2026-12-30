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

## Session 2 — Complete profile interface

The temporary Session 1 foundation screen has been replaced by the full
Student Digital ID interface:

- **Branded header** with the TAU monogram, app name and institution.
- **Student Identity Card** with a blue gradient banner, circular initials
  avatar, full name, matriculation number, department, institution, academic
  level and course.
- **Biography section** and a **Contact Information** section (email, phone,
  GitHub) built from reusable widgets.
- **Responsive layout**: single scrollable column on phones, with the
  biography and contact cards moving beside the identity card on wide screens;
  academic details switch to a two-column grid when space allows.
- **Light and dark themes** from Session 1 are both used (the app currently
  follows the device setting; the manual toggle is planned for Session 3).

Unconfirmed fields (level, email, phone, GitHub) display a neutral
"Not provided" placeholder. All student data lives in the single
`Student.current` model, so updating those values there updates every part of
the UI.

## Project structure

```
app1_profile_card/
├── lib/
│   ├── main.dart                          # App entry point, MaterialApp and theme mode
│   ├── models/student.dart                # Single source of student data
│   ├── screens/profile_screen.dart        # Responsive Student Digital ID screen
│   ├── theme/app_colors.dart              # Brand palette
│   ├── theme/app_theme.dart               # Light and dark ThemeData
│   └── widgets/
│       ├── app_header.dart                # Branded top app bar
│       ├── contact_tile.dart              # ListTile-based contact row
│       ├── icon_badge.dart                # Tinted icon container
│       ├── section_card.dart              # Reusable titled card
│       ├── student_profile_card.dart      # Identity card (banner, avatar, details)
│       └── tau_brand_mark.dart            # TAU monogram
├── test/widget_test.dart                  # Model, theme, widget and responsiveness tests
├── assets/fonts/                          # Bundled Roboto family + licence
├── android/  ios/  web/                   # Platform projects
└── pubspec.yaml
```

## Dependencies

Only the packages that ship with a new Flutter project are used:
`flutter`, `material_ui` (Flutter 3.50's Material library), `cupertino_icons`,
plus the dev dependencies `flutter_test` and `flutter_lints`. No third-party
packages have been added.

Roboto (Regular, Medium, Bold, Black) is bundled from the Flutter SDK under
the Apache License 2.0 (`assets/fonts/roboto_license.txt`) so typography is
identical on devices and in the web build without downloading fonts at
runtime.

## Getting started

Requires Flutter 3.50.4 (Dart 3.14.4) or newer.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

To run in a browser instead:

```bash
flutter run -d chrome
```

## Roadmap

| Session | Scope | Status |
| --- | --- | --- |
| 1 | Project setup, theme, student model, foundation screen | Complete |
| 2 | Complete Student Digital ID profile interface | Complete |
| 3 | User-controlled light/dark mode toggle | Planned |
