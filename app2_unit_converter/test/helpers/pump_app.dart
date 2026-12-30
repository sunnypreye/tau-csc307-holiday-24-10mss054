import 'dart:ui' show Size;

import 'package:app2_unit_converter/app.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pumps the complete app at a deterministic logical screen size.
///
/// Using a fixed [Size] makes widget tests independent of the host window and
/// lets us exercise both phone and wide layouts.
Future<void> pumpApp(
  WidgetTester tester, {
  Size size = const Size(430, 900),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(const SmartCalculatorApp());
  await tester.pumpAndSettle();
}
