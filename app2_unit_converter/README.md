# Smart Unit & CGPA Calculator — App 2

**Course:** TAU-CSC 307  
**Student:** Sunny Preye Sunny — 24/10mss054 — Software Engineering  
**Scope of this build:** Session 1 (Unit Converter) + Session 2 (Quick CGPA Calculator)

A Flutter application with a professional blue-and-white Material 3 interface.
The app has two fully functional tabs: **Unit Converter** and
**Quick CGPA Calculator**.

> **GPA scope:** The CGPA tab calculates the GPA of the courses entered on that
> screen. It does not invent previous semester records and does not claim to be
> a historical cumulative CGPA.

## Features

### Shared app shell

- Two-tab navigation built with `TabBar` and `TabBarView`; the CGPA tab keeps
  its courses when switching tabs.
- Professional blue/white theme, rounded cards, consistent spacing, modern
  typography and icons.
- Responsive layouts that work on narrow phones and wide screens.

### Tab 1 — Unit Converter (Session 1)

- Three categories: **Temperature**, **Length** and **Weight**.
- Responsive `SegmentedButton` category selector; units update automatically
  when the category changes.
- Numeric input built with a Material `TextField` wrapped in a `FormField` for
  `Form` validation.
- `DropdownButtonFormField` selectors for **From** and **To** units, allowing
  conversions in either direction.
- One-tap **Swap units** action.
- Prominent result card showing **Input**, **From**, **To** and **Result**.
- **Clear** action that resets the input, result and validation state.
- Responsive layout: stacked unit selectors on phones, side-by-side on wider
  screens; smooth scrolling on short screens.

### Tab 2 — Quick CGPA Calculator (Session 2)

- Course entry form using `TextFormField` with `TextEditingController`s that
  are created once and disposed in `dispose()`.
- Fields for **Course code or name**, **Credit unit** and **Grade**
  (`DropdownButtonFormField` with A–F only).
- **Add Course** validates the form, creates a `Course`, updates the list and
  recalculates the summary immediately, then resets the form for the next
  entry.
- Course list (`ListView`) showing each course's name, credit unit, grade,
  grade point and quality points, with an empty state when no courses exist.
- Remove action on every course that recalculates totals and GPA immediately
  without stale values.
- GPA summary card with a prominent GPA on the 5.00 scale plus **Total
  Courses**, **Total Credit Units** and **Total Quality Points**; shows an
  honest empty state instead of a misleading `0.00` when no courses exist.

## Supported conversions

| Category    | Conversion                  | Formula / factor                                       |
| ----------- | --------------------------- | ------------------------------------------------------ |
| Temperature | Celsius → Fahrenheit        | `°F = (°C × 9/5) + 32`                                 |
| Temperature | Fahrenheit → Celsius        | `°C = (°F − 32) × 5/9`                                 |
| Length      | Metres → Feet               | `ft = m × 3.28084`                                     |
| Length      | Feet → Metres               | `m = ft × 0.3048`                                      |
| Length      | Centimetres → Metres        | `m = cm ÷ 100` (100 cm = 1 m)                          |
| Length      | Metres → Centimetres        | `cm = m × 100` (1 m = 100 cm)                          |
| Weight      | Kilograms → Pounds          | `lb = kg × 2.20462`                                    |
| Weight      | Pounds → Kilograms          | `kg = lb × 0.453592`                                   |

The two remaining length pairs (centimetres ↔ feet) are derived consistently
from the same factors. Same-unit conversions return the input value.

Results are rounded to at most six decimal places for display, with trailing
zeros removed (for example `77.0` → `77`, `1 kg` → `2.20462 lb`).

## CGPA grading scale and calculation

Nigerian five-point grading scale:

| Grade | Grade point |
| ----- | ----------- |
| A     | 5           |
| B     | 4           |
| C     | 3           |
| D     | 2           |
| E     | 1           |
| F     | 0           |

Formulas:

- `Quality Points = Credit Unit × Grade Point`
- `Total Quality Points = Sum of all course quality points`
- `Total Credit Units = Sum of all course credit units`
- `GPA = Total Quality Points ÷ Total Credit Units`

Example: `CSC301` (3 units, A) gives 15 quality points and `MTH302`
(2 units, B) gives 8 quality points. Totals: 5 credit units, 23 quality points,
GPA = 23 ÷ 5 = **4.60 / 5.00**. A 3-unit F gives 0 quality points and a
**0.00** GPA. With no courses, no GPA is calculated and an empty state is
shown. The displayed GPA is formatted to two decimal places.

## Validation and safety

### Unit Converter

- Empty or whitespace-only input → `Enter a value to convert.`
- Non-numeric input → `Enter a valid number (e.g. 25 or -4.5).`
- `NaN`, `Infinity`, `-Infinity` and overflowing values → `Enter a finite number.`
- Negative length/weight values → rejected with a category-specific message.
- Negative temperatures → allowed (for example `-40 °C = -40 °F`).
- The conversion engine independently rejects cross-category conversions,
  non-finite values and results that overflow.
- `NaN` and `Infinity` are never displayed as valid results.

### Quick CGPA Calculator

- Empty or whitespace-only course name → `Enter a course code or course name.`
- Empty credit unit → `Enter a credit unit.`
- Non-numeric credit unit → `Enter a valid number for the credit unit.`
- Zero credit unit → `Credit unit must be greater than zero.`
- Negative credit unit → `Credit unit cannot be negative.`
- `NaN`, `Infinity`, `-Infinity` or overflowing values → `Enter a finite credit unit.`
- Unusually large credit units (above the safety limit of 100 per course) →
  `Credit unit is too large (maximum 100).`
- Missing grade → `Select a grade.`; the dropdown only offers A–F and the
  `Grade` parser rejects any other value.
- Failed validation never adds a course, never changes existing courses or the
  GPA, and never crashes the app.
- The calculation engine defensively rejects invalid courses (empty names,
  zero/negative/non-finite/oversized credit units) instead of producing
  unreliable results.

## Project structure

```text
app2_unit_converter/
├── lib/
│   ├── main.dart
│   ├── app.dart                       # MaterialApp and theme wiring
│   ├── models/
│   │   ├── unit_category.dart
│   │   ├── measurement_unit.dart
│   │   ├── conversion_result.dart
│   │   └── course.dart                # Grade enum and Course model
│   ├── utils/
│   │   ├── unit_conversion.dart       # Pure conversion + validation logic
│   │   ├── number_formatter.dart
│   │   └── gpa_calculator.dart        # Pure GPA engine, GpaSummary, validation
│   ├── theme/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   ├── screens/
│   │   ├── home_screen.dart           # Two-tab scaffold
│   │   ├── unit_converter_screen.dart # Session 1 converter
│   │   └── cgpa_calculator_screen.dart # Session 2 CGPA calculator
│   └── widgets/
│       ├── app_card.dart
│       ├── category_selector.dart
│       ├── unit_dropdown_field.dart
│       ├── value_input_field.dart
│       ├── conversion_result_card.dart
│       ├── info_note.dart
│       ├── course_input_form.dart     # Course entry form + validation
│       ├── course_list_item.dart      # Course row with remove action
│       └── cgpa_summary_card.dart     # Totals and prominent GPA
├── test/
│   ├── widget_test.dart               # App shell/tabs/navigation tests
│   ├── unit_converter_screen_test.dart
│   ├── cgpa_calculator_screen_test.dart
│   ├── helpers/pump_app.dart
│   └── utils/
│       ├── unit_conversion_test.dart
│       ├── number_formatter_test.dart
│       └── gpa_calculator_test.dart
├── screenshots/                       # Session 1 captures (see note below)
├── android/  ios/  web/               # Generated platform runners
├── pubspec.yaml
└── .gitignore
```

Only `material_ui` (the Material Design package for this Flutter version) is
used at runtime — no third-party state-management, math or UI packages.

## Getting started

```bash
flutter pub get
flutter run
```

To run on Chrome instead of a mobile device:

```bash
flutter run -d chrome
```

## Quality checks

```bash
flutter analyze
flutter test
```

The test suite has **91 tests**:

- **Session 1 (all preserved and passing):** Unit Converter math, validation,
  number formatting, widget interactions, and layout checks.
- **CGPA engine (`test/utils/gpa_calculator_test.dart`):** all six grade
  mappings; quality points for 3-unit A (15) and 2-unit B (8); combined totals
  (5 units, 23 quality points, GPA 4.60); 3-unit F (0 quality points, 0.00 GPA);
  empty-list behaviour; decimal credits; GPA updates after adding and removing
  courses; invalid/negative/zero/non-finite/oversized credit rejection; empty
  and whitespace-only course name rejection; invalid grade rejection.
- **CGPA widgets (`test/cgpa_calculator_screen_test.dart`):** empty states;
  adding courses and displaying every field; live summary/GPA updates;
  removing specific courses and clearing back to empty state; form resets;
  validation messages for all invalid cases; missing grade; failed validation
  preserving existing courses/GPA; tab switching with CGPA persistence and
  Unit Converter still working; responsive 320-pixel, wide, decimal-credit and
  long scrollable course-list cases.

## Screenshots note

The PNGs in `screenshots/` were captured from the running web app during
Session 1. Session 2 did not recapture screenshots, so
`04_cgpa_placeholder.png` documents the Session 1 placeholder and is now
historical; the working CGPA Calculator is covered by the automated tests
above.

## Session status

| Area                              | Status                          |
| --------------------------------- | ------------------------------- |
| Unit Converter                    | Complete (Session 1)            |
| Temperature / Length / Weight     | Complete (Session 1)            |
| Quick CGPA Calculator             | Complete (Session 2)            |
| Course add / remove / GPA summary | Complete (Session 2)            |
