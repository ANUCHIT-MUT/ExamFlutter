// Basic Flutter widget test for Class Reminder app

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:exam1/main.dart';

void main() {
  testWidgets('App loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that onboarding screen loads
    expect(find.text('ยินดีต้อนรับ'), findsOneWidget);
  });
}
