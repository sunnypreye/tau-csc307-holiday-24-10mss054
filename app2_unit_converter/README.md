# Smart Unit & CGPA Calculator — App 2

| Field | Detail |
| --- | --- |
| Course | TAU-CSC 307 — Mobile App Development with Flutter |
| Assignment | Holiday Assignment — App 2 |
| Student | Sunny Preye Sunny |
| Matriculation number | 24/10mss054 |
| Programme | Software Engineering |
| Framework / language | Flutter 3.50.4 (stable) / Dart 3.14.4 |
| Status | Sessions 1–3 complete — Unit Converter and Quick CGPA Calculator, verified and documented |

A Flutter application with a clean blue-and-white Material 3 interface. The app
has two fully functional tabs: **Unit Converter** and **Quick CGPA Calculator**.

> **GPA scope:** The CGPA tab calculates the GPA of the courses entered on that
> screen. It does not invent previous semester records and does not claim to be
> a historical cumulative CGPA.

## Overview

Smart Unit & CGPA Calculator was built incrementally over three sessions:

- **Session 1** created the project shell, the Material 3 theme and the Unit
  Converter (temperature, length and weight).
- **Session 2** added the Quick CGPA Calculator with course entry, course
  management and automatic GPA calculation.
- **Session 3** performed a final inspection and usability polish, verified both
  tabs in a real browser on the Flutter web build, strengthened the automated
  test suite, recaptured genuine screenshots and finalised this documentation.

## Features

### Shared app shell

- Two-tab navigation built with `TabBar` and `TabBarView`.
- The CGPA tab keeps its courses, summary and scroll position when switching
  tabs (`AutomaticKeepAliveClientMixin`).
- Professional blue/white Material 3 theme with rounded cards, consistent
  spacing, modern typography and icons.
- Responsive layouts: single-column cards on phones, stacked unit selectors and
  credit/grade fields on narrow screens, side-by-side selectors and fields on
  wider screens, and a capped content width centred on large windows.
- Every screen scrolls smoothly on short displays.

### Tab 1 — Unit Converter (Session 1)

- Three categories: **Temperature**, **Length** and **Weight**, chosen with a
  responsive `SegmentedButton`; units and helper text update automatically when
  the category changes.
- Numeric input built with a Material `TextField` wrapped in a `FormField` for
  `Form` validation.
- `DropdownButtonFormField` selectors for **From** and **To** units, allowing
  conversions in either direction within a category.
- One-tap **Swap units** action that exchanges the units and clears any result
  that no longer matches the selected pair.
- **Convert** action displaying a prominent result card with **Result**,
  **Input**, **From** and **To**; an honest "Ready to convert" placeholder is
  shown before the first conversion.
- **Clear** action that resets the input, result and validation state.

### Tab 2 — Quick CGPA Calculator (Session 2, polished in Session 3)

- Course entry form with **Course code or name**, **Credit unit** and **Grade
  (A–F only)** fields plus a grade-point legend.
- **Add Course** validates the form, creates a `Course`, updates the course
  list, summary and GPA immediately, then resets the form to a genuinely fresh
  state for the next entry.
- Validation feedback is quiet until needed: untouched fields are not flagged
  while the user is still typing, errors appear after an Add Course attempt and
  then clear live as each field is corrected.
- Course list card with a course-count badge showing each course's name, credit
  unit, grade, grade point and quality points, a remove action per course, and
  a clear empty state when no courses have been added.
- Removing a course recalculates all totals and the GPA immediately.
- GPA summary card with a prominent GPA on the 5.00 scale plus **Total
  Courses**, **Total Credit Units** and **Total Quality Points**. An explicit
  "No GPA calculated yet" empty state is shown instead of a misleading `0.00`.
- Informational note stating that the result is the GPA for the courses entered
  on the screen, not a historical CGPA.

## Formulas and Grading

### Unit conversion

| Category | Conversion | Formula / factor |
| --- | --- | --- |
| Temperature | Celsius → Fahrenheit | `°F = (°C × 9/5) + 32` |
| Temperature | Fahrenheit → Celsius | `°C = (°F − 32) × 5/9` |
| Length | Metres → Feet | `ft = m × 3.28084` |
| Length | Feet → Metres | `m = ft × 0.3048` |
| Length | Centimetres → Metres | `m = cm ÷ 100` (100 cm = 1 m) |
| Length | Metres → Centimetres | `cm = m × 100` (1 m = 100 cm) |
| Weight | Kilograms → Pounds | `lb = kg × 2.20462` |
| Weight | Pounds → Kilograms | `kg = lb × 0.453592` |

The remaining length pairs (centimetres ↔ feet) are derived consistently from
the same factors. Same-unit conversions return the input value. Results are
formatted to at most six decimal places with trailing zeros removed (for
example `77.0` → `77`, `10 m` → `32.8084 ft`, `70 kg` → `154.3234 lb`), very
large results use compact scientific notation, and `-0`, `NaN` and `Infinity`
are never displayed.

### CGPA grading scale and calculation

Nigerian five-point grading scale used by the assignment:

| Grade | Grade point |
| --- | --- |
| A | 5 |
| B | 4 |
| C | 3 |
| D | 2 |
| E | 1 |
| F | 0 |

Formulas:

- `Quality Points = Credit Unit × Grade Point`
- `Total Quality Points = Σ course quality points`
- `Total Credit Units = Σ course credit units`
- `GPA = Total Quality Points ÷ Total Credit Units`

Worked example: `CSC301` (3 units, grade A) gives `3 × 5 = 15` quality points
and `MTH302` (2 units, grade B) gives `2 × 4 = 8` quality points. Totals:
**5 credit units**, **23 quality points**, `GPA = 23 ÷ 5 =` **4.60 / 5.00**.
A 3-unit F course gives 0 quality points and a **0.00** GPA. With no courses,
no GPA is calculated and the empty state is shown. The displayed GPA is
formatted to two decimal places.

## Validation and Safety

### Unit Converter

- Empty or whitespace-only input → `Enter a value to convert.`
- Non-numeric input → `Enter a valid number (e.g. 25 or -4.5).`
- `NaN`, `Infinity`, `-Infinity` and overflowing values → `Enter a finite number.`
- Negative length/weight values → rejected with a category-specific message.
- Negative temperatures → allowed (for example `-40 °C = -40 °F`).
- The conversion engine independently rejects cross-category conversions,
  non-finite values and results that overflow.
- `NaN` and `Infinity` are never shown as valid results.

### Quick CGPA Calculator

- Empty or whitespace-only course name → `Enter a course code or course name.`
- Empty credit unit → `Enter a credit unit.`
- Non-numeric credit unit → `Enter a valid number for the credit unit.`
- Zero credit unit → `Credit unit must be greater than zero.`
- Negative credit unit → `Credit unit cannot be negative.`
- `NaN`, `Infinity`, `-Infinity` or overflowing values → `Enter a finite credit unit.`
- Unusually large credit units (above the safety limit of 100 per course) →
  `Credit unit is too large (maximum 100).`
- Missing grade → `Select a grade.`; the dropdown offers A–F only and the
  `Grade` parser rejects any other value.
- Failed validation never adds a course, never changes existing courses or the
  GPA, and never crashes the app.
- The calculation engine defensively rejects invalid courses (empty names,
  zero/negative/non-finite/oversized credit units) instead of producing
  unreliable results.

## Technologies and Key Widgets

- **Flutter 3.50.4 (stable)** with **Dart 3.14.4** and Material 3.
- **`material_ui ^1.1.0`** — the Material Design package for this Flutter
  version (`package:flutter/material.dart` is deprecated in this SDK). It is
  the only runtime dependency; no third-party state-management, math or UI
  packages are used.
- **`flutter_lints ^6.0.0`** for static analysis.
- Pure logic (conversion maths, formatting, GPA engine and validators) is kept
  in `lib/models` and `lib/utils`, separate from widgets, so it can be tested
  without a UI.
- Key Flutter widgets: `MaterialApp`, `ThemeData`, `Scaffold`,
  `TabBar`/`TabBarView`, `SegmentedButton`, `DropdownButtonFormField`,
  `Form`/`FormField`, `TextFormField`/`TextField`, `TextEditingController`,
  `ListView`, `ElevatedButton`/`OutlinedButton`/`TextButton`, `FittedBox`,
  `SnackBar` and custom cards/containers.
- Custom widgets: `AppCard`, `CategorySelector`, `UnitDropdownField`,
  `ValueInputField`, `ConversionResultCard`, `InfoNote`, `CourseInputForm`,
  `CourseListItem` and `CgpaSummaryCard`.
- Automated tests use `flutter_test` and a shared `pumpApp` helper that renders
  the complete app at fixed logical screen sizes.

## Project Structure

```text
app2_unit_converter/
├── lib/
│   ├── main.dart                        # Entry point
│   ├── app.dart                         # MaterialApp and theme wiring
│   ├── models/
│   │   ├── unit_category.dart           # Temperature, Length, Weight
│   │   ├── measurement_unit.dart        # Units, symbols and category mapping
│   │   ├── conversion_result.dart       # Immutable conversion snapshot
│   │   └── course.dart                  # Grade enum and Course model
│   ├── utils/
│   │   ├── unit_conversion.dart         # Pure conversion + validation logic
│   │   ├── number_formatter.dart        # Result formatting
│   │   └── gpa_calculator.dart          # Pure GPA engine, GpaSummary, validators
│   ├── theme/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   ├── screens/
│   │   ├── home_screen.dart             # Two-tab scaffold
│   │   ├── unit_converter_screen.dart   # Unit Converter tab
│   │   └── cgpa_calculator_screen.dart  # Quick CGPA Calculator tab
│   └── widgets/
│       ├── app_card.dart
│       ├── category_selector.dart
│       ├── unit_dropdown_field.dart
│       ├── value_input_field.dart
│       ├── conversion_result_card.dart
│       ├── info_note.dart
│       ├── course_input_form.dart       # Course entry form + validation
│       ├── course_list_item.dart        # Course row with remove action
│       └── cgpa_summary_card.dart       # Totals and prominent GPA
├── test/
│   ├── widget_test.dart                 # App shell, tabs and responsive layouts
│   ├── unit_converter_screen_test.dart  # Converter widgets and interactions
│   ├── cgpa_calculator_screen_test.dart # CGPA widgets, validation and layouts
│   ├── helpers/pump_app.dart
│   └── utils/
│       ├── unit_conversion_test.dart    # Conversion maths and validation
│       ├── number_formatter_test.dart   # Formatting edge cases
│       └── gpa_calculator_test.dart     # GPA maths, summaries and validators
├── screenshots/                         # Genuine captures of the running app
├── android/  ios/  web/                 # Generated platform runners
├── pubspec.yaml
└── README.md
```

## Getting Started

Requirements: Flutter 3.50.4 (stable) with Dart 3.14.4, as pinned by
`environment: sdk: ^3.14.4` in `pubspec.yaml`.

```bash
cd app2_unit_converter
flutter pub get
flutter run
```

To run in Chrome instead of on a mobile device or emulator:

```bash
flutter run -d chrome
```

Quality checks used for this project:

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

## Screenshots

All screenshots below are genuine captures of the real running Flutter
application. They were captured from a **debug Flutter web build** of the final
code, served locally on `127.0.0.1`, rendered in **Chrome 159.0.8154.113 on
Windows** and captured through the Chrome DevTools Protocol at a device pixel
ratio of 1. No image generation, mock-ups or widget reconstructions were used.

| File | Viewport | What it shows |
| --- | --- | --- |
| `01_unit_converter.png` | 430 × 1040 | Unit Converter with `25 °C → 77 °F` and the full result card |
| `02_cgpa_calculator.png` | 430 × 1650 | Quick CGPA Calculator with `CSC301` (3 units, A) and `MTH302` (2 units, B): GPA **4.60 / 5.00**, 5 credit units, 23 quality points |
| `03_wide_layout.png` | 900 × 1000 | Wide layout with side-by-side unit selectors and swap button between them |
| `04_small_phone.png` | 320 × 568 | Small-phone layout with the CGPA fields stacked and no overflow |

### Unit Converter — 25 °C to 77 °F

![Unit Converter showing 25 degrees Celsius converted to 77 degrees Fahrenheit](screenshots/01_unit_converter.png)

### Quick CGPA Calculator — CSC301 and MTH302, GPA 4.60

![Quick CGPA Calculator showing CSC301 grade A and MTH302 grade B with GPA 4.60 out of 5.00](screenshots/02_cgpa_calculator.png)

### Wide layout (900 × 1000)

![Wide Unit Converter layout with side-by-side unit selectors](screenshots/03_wide_layout.png)

### Small phone layout (320 × 568)

![Small phone CGPA layout with stacked fields](screenshots/04_small_phone.png)

## Testing and Quality Checks

All results below were produced on the final code inside `app2_unit_converter/`:

| Command | Result |
| --- | --- |
| `flutter pub get` | Dependencies resolved successfully (`Got dependencies!`, exit code 0) |
| `dart format --output=none --set-exit-if-changed lib test` | `Formatted 30 files (0 changed)` — exit code 0 |
| `flutter analyze` | `No issues found!` — exit code 0, no warnings suppressed |
| `flutter test` | **93 / 93 tests passed** — exit code 0 |

### Test suite breakdown (93 tests)

| Test file | Tests | Coverage highlights |
| --- | --- | --- |
| `test/widget_test.dart` | 5 | App shell, tab labels and switching, CGPA state kept across tab switches, Unit Converter still working, no overflow at 320 × 568 and 900 × 1000 |
| `test/unit_converter_screen_test.dart` | 17 | Category switching, unit updates, conversions, swap, clear, validation messages, result card contents, empty state |
| `test/cgpa_calculator_screen_test.dart` | 17 | Empty states, adding and displaying every course field, live summary/GPA, all six grades A–F selected end-to-end, decimal credits, removing courses, form reset, all validation messages, untouched-field validation timing, rejected submission preserving existing courses, 320 × 568 and 900 × 1000 layouts, long scrollable list |
| `test/utils/unit_conversion_test.dart` | 25 | All temperature, length and weight conversions, `-40` equivalence, same-unit conversions, overflow, cross-category rejection, input validation |
| `test/utils/number_formatter_test.dart` | 6 | Rounding, trailing-zero trimming, negative zero, scientific notation, non-finite rejection |
| `test/utils/gpa_calculator_test.dart` | 23 | Grade points A–F, quality points, combined totals, 3-unit F, empty list, decimal credits, add/remove recalculation, invalid course/credit/grade/name rejection |
| **Total** | **93** | **All passed** |

Session 3 added two CGPA widget tests: one selects every supported grade A–F
and verifies the computed totals (6 courses, 18 units, 45 quality points, GPA
2.50), and one verifies that untouched fields are not flagged before Add Course
is pressed, that errors clear live, and that the form after a successful add is
truly empty (a rejected submission flags all three fields instead of validating
stale text).

### Live browser verification (final web build)

Both tabs were driven end-to-end in Chrome 159 against the final Flutter web
build:

- Unit Converter: `25 °C → 77 °F`; Length `10 m → 32.8084 ft`; Weight
  `70 kg → 154.3234 lb`; **Swap units** exchanged From/To and cleared the
  result; **Clear** then **Convert** on empty input showed
  `Enter a value to convert.`
- Quick CGPA Calculator: `CSC301` (3 units, A) + `MTH302` (2 units, B) produced
  `4.60 / 5.00` with 2 courses, 5 credit units and 23 quality points; removing
  `MTH302` immediately recalculated to `5.00 / 5.00` with 1 course, 3 credit
  units and 15 quality points; submitting the empty form showed all three
  validation messages.
- Layouts checked visually at 320 × 568, 430 × 1040, 430 × 1650 and
  900 × 1000: no overflow, clipping or unreadable text. The automated widget
  tests additionally exercise 430 × 900, 430 × 932, 430 × 700, 320 × 568 and
  900 × 1000.

### Layout verification summary

| Viewport | Result |
| --- | --- |
| 320 × 568 (small phone) | Verified live and in tests. No overflow. CGPA credit and grade fields stack vertically, text wraps cleanly, content scrolls to the Add Course button; Unit Converter stacks selectors and scrolls. |
| 430 × 932 phone class | Verified in tests at 430 × 900, 430 × 932 and 430 × 700; verified live at 430 × 1040 and 430 × 1650. No overflow. Both tabs render as single-column cards; the full CGPA screen and full conversion result fit in the taller 430-wide captures. |
| 900 × 1000 (wide) | Verified live and in tests. No overflow. Unit selectors sit side-by-side with the swap button between them; CGPA credit and grade fields sit side-by-side; content is capped and centred. |

## Development Sessions and Commits

| Session | Scope | Commit |
| --- | --- | --- |
| Session 1 | Flutter project setup, theme and Unit Converter | `eb30740` `chore: initialize unit converter Flutter project`; `586a890` `feat: implement temperature, length and weight conversions` |
| Session 2 | Quick CGPA Calculator and course management | `e9c53cb` `feat: implement quick CGPA calculator and course management` |
| Session 3 | Final inspection, UX polish, verification, screenshots and documentation | `chore: finalize app documentation, screenshots and quality checks` |

Session 3 polish highlights:

- **Validation timing:** errors now appear only after an Add Course attempt and
  then update live, instead of flagging untouched fields as soon as the user
  types in another field.
- **Consistent form labels:** the empty Grade dropdown now shows its label
  inline like the adjacent Credit unit field rather than floating above an
  empty box.
- **Correct form reset:** after a successful add, the form fields are recreated
  with fresh state so an immediate empty submission validates the current empty
  fields rather than stale text from the previous entry.
- **Metadata:** app description in `pubspec.yaml` and `web/manifest.json`
  updated to describe the final two-tab application.
- **Tests, screenshots and documentation:** the test suite grew to 93 tests,
  the stale Session 1 screenshots (including the obsolete placeholder capture)
  were replaced with genuine captures of the final app, and this README was
  rewritten.

## Platform Verification and Limitations

- **Toolchain:** Flutter 3.50.4 (stable, revision `fd84ba6db8`), Dart 3.14.4,
  DevTools 2.61.0, on Windows.
- **Android:** no Android SDK, `adb` or emulator is installed on the build
  machine (`flutter doctor` reports `Android toolchain — Unable to locate
  Android SDK`). The generated `android/` runner is untouched and **Android
  runtime testing was not performed and is not claimed**.
- **Windows desktop:** Visual Studio is not installed, so a Windows desktop
  build was not run.
- **Web (primary live verification):** the app was built for the web and
  verified in real Chrome 159 on Windows; all screenshots were captured there.
- **Automated verification:** the full 93-test Flutter test suite runs
  independent of platform and covers the shared logic, widgets and responsive
  layouts.

## Author

**Sunny Preye Sunny** — 24/10mss054 — Software Engineering  
TAU-CSC 307 — Mobile App Development with Flutter
