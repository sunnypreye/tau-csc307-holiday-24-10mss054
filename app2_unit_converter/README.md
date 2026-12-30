# Smart Unit & CGPA Calculator — App 2

**Course:** TAU-CSC 307  
**Student:** Sunny Preye Sunny — 24/10mss054 — Software Engineering  
**Scope of this build:** Session 1 — Unit Converter only

A Flutter application with a professional blue-and-white Material 3 interface.
The app has two tabs: a fully working **Unit Converter** and a clearly labelled
**Quick CGPA Calculator** placeholder reserved for Session 2.

> **Session 1 boundary:** No CGPA grades, credit units, GPA or CGPA calculations
> are implemented. The second tab is intentionally a placeholder only.

## Features

- Two-tab navigation built with `TabBar` and `TabBarView`.
- Unit Converter with three categories: **Temperature**, **Length** and
  **Weight**.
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
- Rounded cards, consistent spacing, modern typography and icons.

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

## Validation and safety

- Empty or whitespace-only input → `Enter a value to convert.`
- Non-numeric input (letters, commas, malformed numbers) → `Enter a valid number (e.g. 25 or -4.5).`
- `NaN`, `Infinity`, `-Infinity` and overflowing values such as `1e999` → `Enter a finite number.`
- Negative length or weight values → rejected with a category-specific message.
- Negative temperatures → allowed (for example `-40 °C = -40 °F`).
- Cross-category conversions, non-finite values and results that overflow are
  rejected in the conversion engine as a second line of defence.
- `NaN` and `Infinity` are never displayed as valid results; the formatter
  rejects non-finite values.
- Validation messages appear inline under the input; the app does not crash on
  invalid input.

## Project structure

```text
app2_unit_converter/
├── lib/
│   ├── main.dart                      # Entry point
│   ├── app.dart                       # MaterialApp and theme wiring
│   ├── models/
│   │   ├── unit_category.dart         # Temperature, Length, Weight
│   │   ├── measurement_unit.dart      # Units, labels, symbols, categories
│   │   └── conversion_result.dart     # Immutable conversion snapshot
│   ├── utils/
│   │   ├── unit_conversion.dart       # Pure conversion + validation logic
│   │   └── number_formatter.dart      # Safe display formatting
│   ├── theme/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   ├── screens/
│   │   ├── home_screen.dart           # Two-tab scaffold
│   │   ├── unit_converter_screen.dart # StatefulWidget with form logic
│   │   └── cgpa_placeholder_screen.dart # Session 2 placeholder only
│   └── widgets/
│       ├── app_card.dart
│       ├── category_selector.dart
│       ├── unit_dropdown_field.dart
│       ├── value_input_field.dart
│       ├── conversion_result_card.dart
│       └── info_note.dart
├── test/
│   ├── utils/unit_conversion_test.dart
│   ├── utils/number_formatter_test.dart
│   ├── unit_converter_screen_test.dart
│   ├── widget_test.dart
│   └── helpers/pump_app.dart
├── screenshots/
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

The test suite covers:

- all eight required conversions with numeric tolerances;
- additional derived conversions and round trips;
- negative temperature handling;
- invalid input: empty, whitespace, non-numeric, non-finite, negative
  length/weight, cross-category, overflow;
- number formatting, including a guarantee that `NaN`/`Infinity` are rejected;
- widget tests for both conversion directions, category switching, unit
  swapping, clearing, validation messages and the Session 2 placeholder;
- layout checks at narrow (320 × 568) and wide (900 × 1000) screen sizes.

## Session 1 / Session 2 boundary

| Area                         | Session 1 status                    |
| ---------------------------- | ----------------------------------- |
| Unit Converter               | Complete                            |
| Temperature / Length / Weight| Complete                            |
| Quick CGPA Calculator        | Placeholder only — not implemented  |

CGPA functionality is deliberately excluded from this build and will be added
in Session 2.
