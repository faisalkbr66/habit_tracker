// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:habit_tracker/main.dart';

void main() {
  testWidgets('Habit tracker smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const HabitTrackerApp());

    // Verify that our initial habits are present.
    expect(find.text('Minum air'), findsOneWidget);
    expect(find.text('Belajar'), findsOneWidget);

    // Tap the 'Tambah Habit' button and trigger a frame.
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    await tester.pumpAndSettle();

    // Verify that we are on the add habit page.
    expect(find.text('Tambah Habit Baru'), findsOneWidget);
  });
}