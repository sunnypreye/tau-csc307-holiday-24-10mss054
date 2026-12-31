# TAU-CSC 307 — Mobile App Development with Flutter

**Holiday Assignment — Final Integrated Submission**

| | |
| --- | --- |
| **Student** | Sunny Preye Sunny |
| **Matric number** | 24/10mss054 |
| **Department** | Software Engineering |
| **Level** | 300 Level |
| **Institution** | Thomas Adewumi University |
| **Course** | TAU-CSC 307 — Mobile App Development with Flutter |
| **Framework / language** | Flutter 3.50.4 (stable) · Dart 3.14.4 |
| **Repository** | `tau-csc307-holiday-24-10mss054` |

## Assignment overview

This repository contains the two Flutter applications completed for the
TAU-CSC 307 Holiday Assignment. Each application lives in its own top-level
folder and is a complete, independently documented project:

| Folder | Application | Purpose |
| --- | --- | --- |
| [`app1_profile_card/`](app1_profile_card) | **App 1 — Student Digital ID & Profile Card** | A responsive digital student ID that presents the student's identity, academic details and contact information, with a working Light/Dark mode switch. |
| [`app2_unit_converter/`](app2_unit_converter) | **App 2 — Smart Unit & CGPA Calculator** | A two-tab utility app combining a temperature, length and weight unit converter with a Quick CGPA Calculator. |

Both applications were built with **Flutter 3.50.4 (stable)** and **Dart
3.14.4**, use the Material 3 `material_ui` library, and were verified with
automated tests, static analysis and runtime checks in Chrome (Flutter web).

## App 1 — Student Digital ID & Profile Card

**Folder:** [`app1_profile_card/`](app1_profile_card)  
**Full documentation:** [`app1_profile_card/README.md`](app1_profile_card/README.md)

### Purpose

App 1 presents a professional digital student ID for **Sunny Preye Sunny**
(Matric No. `24/10mss054`), Software Engineering, Thomas Adewumi University,
in TAU's blue-and-white identity. It opens directly on the Student Digital ID
screen, adapts from small phones to desktop widths and keeps every student
detail in a single model (`Student.current`).

### Main features

- **Branded header** with the TAU monogram, "Student Digital ID" and the
  institution name.
- **Appearance bar with a real Light/Dark `Switch`** pinned below the header:
  sun and moon icons, an active-mode label and an immediate whole-app theme
  change.
- **Student Identity Card** with a blue gradient banner, circular initials
  avatar ("SS"), full name, matriculation badge, department, institution,
  **300 Level** and course.
- **About** biography and **Contact Information** (email, phone and GitHub)
  built from reusable widgets with icons and clear section separation.
- **Full Light and Dark themes** covering backgrounds, cards, typography,
  icons, borders, dividers and the switch itself.
- **Responsive layout** verified at 320×568, 375×812, 412×915, 834×1112 and
  1280×900 with no overflow, clipping or overlap.
- **Accessibility support**: the switch exposes a labelled semantic node with
  a toggled state and tap action.
- **Bundled Roboto fonts** so the web build does not depend on runtime font
  downloads.

### Screenshots (App 1)

Genuine captures from the running application in Chrome.

**Light Mode — 1280×900**

![Student Digital ID in Light Mode](app1_profile_card/screenshots/student-id-light-mode.png)

**Dark Mode — 1280×900**

![Student Digital ID in Dark Mode](app1_profile_card/screenshots/student-id-dark-mode.png)

**Mobile layout — 375×812**

| Light Mode | Dark Mode |
| --- | --- |
| ![Student Digital ID mobile Light Mode](app1_profile_card/screenshots/student-id-mobile-light-mode.png) | ![Student Digital ID mobile Dark Mode](app1_profile_card/screenshots/student-id-mobile-dark-mode.png) |

All four images are stored in
[`app1_profile_card/screenshots/`](app1_profile_card/screenshots).

## App 2 — Smart Unit & CGPA Calculator

**Folder:** [`app2_unit_converter/`](app2_unit_converter)  
**Full documentation:** [`app2_unit_converter/README.md`](app2_unit_converter/README.md)

### Purpose

App 2 is a two-tab Material 3 utility application. The first tab converts
measurements across temperature, length and weight; the second tab is a Quick
CGPA Calculator that lets users add courses and automatically computes their
GPA on the Nigerian five-point scale.

### Main features

#### Tab 1 — Unit Converter

- **Three conversion categories:** Temperature, Length and Weight, selected
  with a responsive `SegmentedButton`.
- **Temperature:** Celsius ↔ Fahrenheit (`°C → °F = (°C × 9/5) + 32`;
  `°F → °C = (°F − 32) × 5/9`), including negative temperatures such as
  `-40 °C = -40 °F`.
- **Length:** metres ↔ feet, centimetres ↔ metres (100 cm = 1 m) and
  centimetres ↔ feet derived from the same factors.
- **Weight:** kilograms ↔ pounds (`1 kg = 2.20462 lb`;
  `1 lb = 0.453592 kg`).
- **From / To unit selectors**, a one-tap **Swap units** action and a **Clear**
  action, plus a prominent result card showing Result, Input, From and To.
- **Input validation** for empty, non-numeric, non-finite or overflowing
  values and for negative length or weight.

#### Tab 2 — Quick CGPA Calculator

- **Course entry form** with course code or name, credit unit and Grade
  (A–F only), plus a grade-point legend.
- **Course management:** add courses to a list that shows each course's name,
  credit unit, grade, grade point and quality points, with a remove action per
  course.
- **Automatic GPA recalculation:** adding or removing a course immediately
  updates the course count, total credit units, total quality points and GPA.
- **GPA summary card** showing a prominent GPA on the 5.00 scale with an
  explicit "No GPA calculated yet" empty state instead of a misleading `0.00`.
- **Nigerian 5-point grading system:**

  | Grade | A | B | C | D | E | F |
  | --- | --- | --- | --- | --- | --- | --- |
  | **Grade point** | 5 | 4 | 3 | 2 | 1 | 0 |

- **Formulas:**
  - `Quality Points = Credit Unit × Grade Point`
  - `Total Quality Points = Σ course quality points`
  - `Total Credit Units = Σ course credit units`
  - `GPA = Total Quality Points ÷ Total Credit Units`
- **Worked example:** `CSC301` (3 units, grade A) gives `3 × 5 = 15` quality
  points and `MTH302` (2 units, grade B) gives `2 × 4 = 8` quality points, so
  the calculator displays **2 courses**, **5 credit units**, **23 quality
  points** and **GPA 4.60 / 5.00**.
- **Validation feedback** for empty or invalid course names, credit units and
  missing grades; failed submissions never alter existing courses or the GPA.

### Screenshots (App 2)

Genuine captures from the final Flutter web build of the running application
in Chrome 159. No mock-ups or reconstructed images were used.

**Unit Converter — 25 °C to 77 °F (430×1040)**

![Unit Converter showing 25 degrees Celsius converted to 77 degrees Fahrenheit](app2_unit_converter/screenshots/01_unit_converter.png)

**Quick CGPA Calculator — CSC301 and MTH302, GPA 4.60 (430×1650)**

![Quick CGPA Calculator showing CSC301 grade A and MTH302 grade B with GPA 4.60](app2_unit_converter/screenshots/02_cgpa_calculator.png)

**Wide layout — 900×1000**

![Wide Unit Converter layout with side-by-side unit selectors](app2_unit_converter/screenshots/03_wide_layout.png)

**Small-phone layout — 320×568**

![Small-phone CGPA layout with stacked fields](app2_unit_converter/screenshots/04_small_phone.png)

All four images are stored in
[`app2_unit_converter/screenshots/`](app2_unit_converter/screenshots).

## Repository structure

```text
tau-csc307-holiday-24-10mss054/
├── README.md                              # This integrated assignment README
├── .gitignore
├── app1_profile_card/                     # App 1 — Student Digital ID & Profile Card
│   ├── lib/
│   │   ├── main.dart                      # Entry point, theme controller scope
│   │   ├── models/student.dart            # Single source of student data
│   │   ├── screens/profile_screen.dart    # Responsive Student Digital ID screen
│   │   ├── theme/                         # Colours, light/dark themes, ThemeController
│   │   └── widgets/                       # Header, identity card, contact tiles, theme switch
│   ├── assets/fonts/                      # Bundled Roboto family + licence
│   ├── test/widget_test.dart              # 17 model, theme, widget and responsiveness tests
│   ├── screenshots/                       # 4 genuine Chrome captures
│   ├── README.md                          # App 1 full documentation
│   ├── pubspec.yaml
│   └── android/  ios/  web/  linux/  macos/  windows/
└── app2_unit_converter/                   # App 2 — Smart Unit & CGPA Calculator
    ├── lib/
    │   ├── main.dart                      # Entry point
    │   ├── app.dart                       # MaterialApp and theme wiring
    │   ├── models/                        # Units, categories, conversion result, Course + Grade
    │   ├── utils/                         # Conversion, formatting and GPA logic
    │   ├── theme/                         # Colours and Material 3 theme
    │   ├── screens/                       # Home (two tabs), Unit Converter, Quick CGPA Calculator
    │   └── widgets/                       # Cards, selectors, result card, course form/list, GPA summary
    ├── test/                              # 93 tests: widget, logic and formatter suites
    ├── screenshots/                       # 4 genuine Chrome captures of the final build
    ├── README.md                          # App 2 full documentation
    ├── pubspec.yaml
    └── android/  ios/  web/
```

## Setup and execution

**Requirements:** Flutter 3.50.4 (stable) with Dart 3.14.4, and Google Chrome
for the web target. Each application is an independent Flutter project and is
set up and run separately from its own folder.

### Running App 1 — Student Digital ID & Profile Card

```powershell
cd app1_profile_card
flutter pub get
flutter run -d chrome
```

### Running App 2 — Smart Unit & CGPA Calculator

```powershell
cd app2_unit_converter
flutter pub get
flutter run -d chrome
```

Once a running instance is open in Chrome, the app can also be run on a
connected device with `flutter run` from the same folder.

## Testing and verification

The results below are the previously recorded verification results from each
application's final development session, as documented in its individual
README:

| Check | App 1 — Student Digital ID & Profile Card | App 2 — Smart Unit & CGPA Calculator |
| --- | --- | --- |
| `flutter analyze` | **Clean** — `No issues found!` | **Clean** — `No issues found!` |
| `flutter test` | **17 / 17 tests passed** | **93 / 93 tests passed** |
| Formatting check | — | `dart format --output=none --set-exit-if-changed lib test`: 30 files, 0 changed |
| Chrome / web runtime verification | **Completed** — launched and inspected in Light and Dark modes in Chrome | **Completed** — final debug web build driven end-to-end in Chrome 159 at mobile and wide layouts |

### Test coverage summary

- **App 1 (17 tests, `test/widget_test.dart`):** confirmed student details,
  placeholder logic, initials, light/dark theme construction, the theme
  controller, initial interface load, switching Light → Dark → Light, starting
  from a dark device setting, contact details in both themes, accessible switch
  semantics, and responsive layouts at 320×568, 375×812, 412×915, 834×1112 and
  1280×900.
- **App 2 (93 tests across six files):** Unit Converter widgets and
  interactions (17), Unit Converter logic and validation (25), number
  formatting edge cases (6), GPA engine, summaries and validators (23), CGPA
  widgets, validation and layouts (17), and the shared app shell, tab state and
  responsive layouts (5).

**Platform note:** runtime verification was performed on the Flutter web
target in Google Chrome. Android and Windows desktop runtime verification were
**not** performed and are not claimed.

## Known limitations

- **App 1 — GitHub information:** the GitHub row displays **"Not provided"**
  because no GitHub username has been supplied; the value is shown as a neutral
  placeholder rather than an invented detail.
- **App 1 — theme persistence:** the manual Light/Dark theme preference is kept
  for the current app session only and is **not persisted after restarting**.
  On a fresh launch the app follows the device brightness again until the
  switch is used.
- **App 1 — profile photo:** no student photograph was supplied, so the
  circular initials avatar ("SS") is the intended placeholder.
- **App 2 — GPA scope:** the CGPA tab calculates the GPA from the courses
  entered in the current calculator session. It does **not** calculate a
  historical cumulative GPA across previous semesters.
- **Android runtime testing:** not completed for either application because no
  Android SDK, emulator or device was available on the author's machine. The
  `android/` project folders are the generated Flutter runners and were not
  runtime-tested.
- **Windows desktop:** no Windows desktop runtime verification was performed.

## Author

**Sunny Preye Sunny** — 24/10mss054 — Software Engineering — 300 Level  
Thomas Adewumi University  
TAU-CSC 307 — Mobile App Development with Flutter
