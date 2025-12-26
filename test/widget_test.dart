import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:insightx_app/main.dart';

void main() {
  testWidgets('InsightX app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const InsightXApp());

    // Verify that InsightX title is present
    expect(find.text('InsightX'), findsWidgets);
  });
}
