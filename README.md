# TAU-CSC 307 — Mobile App Development with Flutter

**Holiday Assignment — Final Submission (App 1)**

| | |
| --- | --- |
| **Student** | Sunny Preye Sunny |
| **Matric number** | 24/10mss054 |
| **Department** | Software Engineering |
| **Institution** | Thomas Adewumi University |
| **Course** | TAU-CSC 307 — Mobile App Development with Flutter |
| **Flutter version** | 3.50.4 (stable) · Dart 3.14.4 |
| **Repository** | `tau-csc307-holiday-24-10mss054` |

## Selected applications

Two Flutter applications were selected for this assignment, each in its own
folder in this repository:

| Folder | Application | Status in this repository |
| --- | --- | --- |
| `app1_profile_card/` | **App 1 — Student Digital ID & Profile Card** | **Complete** (Sessions 1–3): responsive profile interface, manual Light/Dark theme switch, tests, documentation and genuine screenshots. |
| `app2_unit_converter/` | **App 2 — Smart Unit & CGPA Calculator** | Second selected application, maintained separately. It is **not** part of the App 1 final submission and its completion is not claimed or assessed here. |

## App 1 — Student Digital ID & Profile Card

A responsive Flutter application that presents a professional digital student
ID for **Sunny Preye Sunny** (Matric No. `24/10mss054`), Software Engineering,
Thomas Adewumi University, in TAU's blue-and-white identity. It includes a
working Light/Dark mode switch, adapts from small phones to desktop widths and
keeps all student details in a single model.

### Features

- **Branded header** with the TAU monogram, "Student Digital ID" and institution.
- **Appearance bar with a real Light/Dark `Switch`** pinned below the header:
  sun and moon icons, active mode label and immediate whole-app theme change.
- **Student Identity Card** with a blue gradient banner, circular initials
  avatar, full name, matriculation badge, department, institution, academic
  level and course.
- **About** biography and **Contact Information** (Email, Phone, GitHub) built
  from reusable widgets with icons and clear section separation.
- **Light and dark themes** covering backgrounds, cards, typography, icons,
  borders, dividers and the switch itself.
- **Responsive layout** verified at 320×568, 375×812, 412×915, 834×1112 and
  1280×900 with no overflow, clipping or overlap.
- **Single source of truth**: all student values come from `Student.current`
  in `app1_profile_card/lib/models/student.dart`, including the confirmed
  phone, email and 300 Level. Unconfirmed values (currently GitHub) display
  the neutral placeholder "Not provided".
- **Automated tests**: 17 model, theme, widget, accessibility, theme-toggle and
  responsiveness tests.
- **Bundled Roboto fonts** so the web build does not depend on runtime font
  downloads and looks the same on every device.

### Genuine screenshots

Captured from the actual application running in Chrome (`flutter run -d chrome`).

**Light Mode — 1280×900**

![Student Digital ID in Light Mode](app1_profile_card/screenshots/student-id-light-mode.png)

**Dark Mode — 1280×900**

![Student Digital ID in Dark Mode](app1_profile_card/screenshots/student-id-dark-mode.png)

Additional mobile-sized captures (375×812) are in
[`app1_profile_card/screenshots/`](app1_profile_card/screenshots):
`student-id-mobile-light-mode.png` and `student-id-mobile-dark-mode.png`.

### Running App 1

Requirements: Flutter 3.50.4 (Dart 3.14.4) or newer, and Google Chrome for the
web target.

```powershell
cd "app1_profile_card"
flutter pub get
flutter run -d chrome
```

To run on an Android device or emulator once one is available, use
`flutter run` from the same folder.

### Verification

```powershell
cd "app1_profile_card"
flutter pub get
flutter analyze   # No issues found!
flutter test      # 17 tests passed
```

### Technology

Flutter 3.50.4 · Dart 3.14.4 · Material library (`material_ui` 1.14.0) ·
`cupertino_icons` · `flutter_test` · `flutter_lints`. No third-party packages
were added. See [`app1_profile_card/README.md`](app1_profile_card/README.md)
for the full feature list, theme-switch behaviour, project structure and notes.

## App 2 — Smart Unit & CGPA Calculator

App 2 lives in [`app2_unit_converter/`](app2_unit_converter). It is the second
selected application for the course but is separate from App 1; do not treat
anything in this README or the App 1 report as a statement about App 2's
completion.
