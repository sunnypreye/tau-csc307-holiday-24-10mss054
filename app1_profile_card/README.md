# app1_profile_card — Student Digital ID & Profile Card

A responsive Student Digital ID and Profile Card for **Thomas Adewumi
University**, built for **TAU-CSC 307 — Mobile App Development with Flutter**.

| | |
| --- | --- |
| **Student** | Sunny Preye Sunny |
| **Matric number** | 24/10mss054 |
| **Department** | Software Engineering |
| **Institution** | Thomas Adewumi University |
| **Course** | TAU-CSC 307 — Mobile App Development with Flutter |
| **Application ID** | `ng.edu.tau.csc307.app1_profile_card` |
| **Flutter version** | 3.50.4 (stable) · Dart 3.14.4 |

## Overview

App 1 presents the student's digital identity in a polished, accessible
interface that follows TAU's blue-and-white visual identity. It opens directly
on the Student Digital ID screen, fills the viewport with a soft blue gradient
in both themes, and adapts its layout from small phones through tablets to
desktop screens. A pinned **Appearance** bar under the header holds a working
Light/Dark mode switch so the theme can be changed at any time.

All student-specific values come from one object, `Student.current`, in
`lib/models/student.dart`. Values that have not been supplied (academic level,
email, phone, GitHub) display the neutral placeholder **"Not provided"**
instead of invented details.

## Features

- **Branded app header** — TAU monogram, "Student Digital ID", institution name
  and a blue gradient accent strip.
- **Appearance bar with manual theme switch** — a real Material `Switch`
  flanked by sun and moon icons, with the active mode written out as text.
  Pinned beneath the header so it stays visible while the profile scrolls.
- **Student Identity Card** — blue gradient banner, circular initials avatar
  built with `CircleAvatar`, full name, matriculation number badge (with
  wrap-safe layout), department, institution, academic level and course.
  Academic details use a two-column grid when the card is wide enough and stack
  on narrow screens.
- **About** — short biography derived only from confirmed details.
- **Contact Information** — Email, phone and GitHub rows built with `ListTile`
  and reusable icon badges, separated by themed dividers.
- **Light and Dark themes** — every surface, text colour, icon, border, divider
  and the switch itself is driven by the active theme, including a full-height
  background gradient.
- **Responsive layout** — single scrollable column on phones; biography and
  contact cards sit beside the identity card at widths of 860 px and above.
  Content is capped at 1040 px and padding adapts at small widths.
- **Single source of truth** — updating `Student.current` updates the whole
  interface; placeholder detection is built into the model.
- **Accessibility** — the switch exposes a labelled semantic node with a tap
  action, and toggled state; icons and text keep strong contrast in both themes.
- **Automated tests** — 17 tests covering the model, theme configuration,
  controller, initial load, switch behaviour, repainting, semantics,
  supplied contact details and responsiveness in both themes.
- **Bundled Roboto fonts** — Regular, Medium, Bold and Black are bundled from
  the Flutter SDK under the Apache License 2.0, so the web build does not fetch
  fonts at runtime and typography is consistent everywhere.

## Light/Dark Mode toggle

| Aspect | Behaviour |
| --- | --- |
| **Location** | Pinned Appearance bar directly below the app header. Full-width on phones, right-aligned 320 px control on wide layouts. |
| **Control** | Flutter `Switch` with a sun icon on the left and a moon icon on the right, plus an "Appearance" caption and an active-mode label ("Light mode" / "Dark mode"). |
| **Off / On** | Off = Light Mode; On = Dark Mode. The switch always reflects the theme currently visible on screen. |
| **First launch** | Follows the device brightness (`ThemeMode.system`). |
| **After toggling** | Immediately applies `ThemeMode.light` or `ThemeMode.dark` across the entire app and stays on the user's choice for the session. No persist-after-restart package was added. |
| **Accessibility** | Exposes a "Dark mode switch" semantic label with toggled/enabled state and a tap action; screen readers can operate it without using the pointer. |
| **Implementation** | `ThemeController` (`ChangeNotifier`) and `ThemeControllerScope` in `lib/theme/theme_controller.dart`; UI in `lib/widgets/theme_switcher.dart`; wired up in `lib/main.dart`. |

## Screenshots

Genuine screenshots captured from the running application in Chrome
(`flutter run -d chrome`), not mockups or generated illustrations.

### Light Mode — 1280×900

![Student Digital ID in Light Mode](screenshots/student-id-light-mode.png)

### Dark Mode — 1280×900

![Student Digital ID in Dark Mode](screenshots/student-id-dark-mode.png)

### Mobile-sized captures — 375×812

| Light Mode | Dark Mode |
| --- | --- |
| ![Light Mode on a phone](screenshots/student-id-mobile-light-mode.png) | ![Dark Mode on a phone](screenshots/student-id-mobile-dark-mode.png) |

The desktop captures show the complete interface (header, theme switch,
identity card, About and Contact Information) in a single frame. The mobile
captures show the header, theme switch and identity card at a phone width,
with the remaining sections reached by scrolling. All images are 8-bit PNGs
stored in [`screenshots/`](screenshots).

## Project structure

```
app1_profile_card/
├── lib/
│   ├── main.dart                          # App entry, controller scope and MaterialApp
│   ├── models/student.dart                # Single source of student data
│   ├── screens/profile_screen.dart        # Responsive Student Digital ID screen
│   ├── theme/
│   │   ├── app_colors.dart                # Brand and surface palette
│   │   ├── app_theme.dart                 # Light and dark ThemeData
│   │   └── theme_controller.dart          # ThemeController + ThemeControllerScope
│   └── widgets/
│       ├── app_header.dart                # Branded top app bar
│       ├── contact_tile.dart              # ListTile-based contact row
│       ├── icon_badge.dart                # Tinted icon container
│       ├── section_card.dart              # Reusable titled card
│       ├── student_profile_card.dart      # Identity card (banner, avatar, details)
│       ├── tau_brand_mark.dart            # TAU monogram
│       └── theme_switcher.dart            # Appearance bar with Light/Dark Switch
├── assets/fonts/                          # Bundled Roboto family + licence
├── screenshots/                           # Genuine Light/Dark application captures
├── test/widget_test.dart                  # 17 model, theme, widget and responsiveness tests
├── android/  ios/  web/                   # Platform projects
└── pubspec.yaml
```

## Technology and dependencies

- **Framework / language:** Flutter 3.50.4 (stable channel), Dart 3.14.4.
- **UI library:** `material_ui` 1.14.0 (the Material library shipped with this
  Flutter release; imported as `package:material_ui/material_ui.dart`).
- **Packages:** only those created with a new Flutter project — `flutter`,
  `material_ui`, `cupertino_icons`, plus the dev dependencies `flutter_test`
  and `flutter_lints`. No third-party packages were added.
- **Fonts:** Roboto Regular/Medium/Bold/Black and its licence are bundled in
  `assets/fonts/` (Apache License 2.0, `roboto_license.txt`).
- **Widgets and concepts used:** `Scaffold`, `AppBar`, `SingleChildScrollView`,
  `Column`, `Row`, `Card`, `Container`, `CircleAvatar`, `ListTile`, `Switch`,
  `Divider`, `Icon`, `LayoutBuilder`, `ThemeData`, `ColorScheme`,
  `ChangeNotifier`, `InheritedNotifier`, `Semantics`, responsive breakpoints
  and automated widget tests.

## Getting started

Requirements: Flutter 3.50.4 (Dart 3.14.4) or newer.

```bash
flutter pub get
flutter analyze
flutter test
```

Run on an available device (with Chrome installed, `flutter run -d chrome` is
the verified target):

```bash
flutter run -d chrome
```

Or use `flutter run` from this folder to pick a connected Android device or
emulator once one is available. No Android SDK is installed on the author's
machine, so Android was not launched during development; the widget tests and
the browser build cover the responsive layouts.

## Updating the student's details

Open `lib/models/student.dart` and edit the values in `Student.current`, for
example:

```dart
static const Student current = Student(
  fullName: 'Sunny Preye Sunny',
  matricNumber: '24/10mss054',
  department: 'Software Engineering',
  institution: 'Thomas Adewumi University',
  course: 'TAU-CSC 307 — Mobile App Development with Flutter',
  level: 'Not provided',        // replace with e.g. '200 Level' when confirmed
  email: 'Not provided',        // replace with the real email address
  phone: 'Not provided',        // replace with the real phone number
  github: 'Not provided',       // replace with the GitHub username
  biography: '...',
);
```

Any field left as `Not provided` is automatically rendered as a muted
placeholder; real values are shown in normal emphasis.

## Verification summary

| Check | Result |
| --- | --- |
| `flutter pub get` | Dependencies resolved |
| `flutter analyze` | No issues found |
| `flutter test` | 17/17 tests passed |
| Live run (`flutter run -d chrome`) | Launched and inspected in Light and Dark modes |
| Responsive sizes tested | 320×568, 375×812, 412×915, 834×1112, 1280×900 |

The test suite covers the confirmed student details, placeholder logic,
initial and last-name initials, light/dark theme construction, the theme
controller, initial interface load, switching Light → Dark → Light, starting
from a dark device setting, supplied contact details in both themes, the
accessible tap action on the switch, both themes at all five viewport sizes,
stacked vs. two-column layout and scrolling to the contact section on a small
phone while the theme switch stays usable.

## Notes and limitations

- Academic level, email, phone and GitHub show **"Not provided"** until the
  student supplies real values in `Student.current`.
- No student photograph was supplied; the circular initials avatar ("SS") is
  the intended placeholder.
- The manual theme choice lasts for the app session; on a fresh launch the app
  follows the device brightness again until the switch is used.
- Android was not launched because no Android SDK, emulator or device is
  available on the author's machine. Chrome (web) is the verified run target.

## Session roadmap

| Session | Scope | Status |
| --- | --- | --- |
| 1 | Project setup, theme, student model, foundation screen | Complete |
| 2 | Complete Student Digital ID profile interface | Complete |
| 3 | Manual Light/Dark mode switch, verification, screenshots, documentation | Complete |
