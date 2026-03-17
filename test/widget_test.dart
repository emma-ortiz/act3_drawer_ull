// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:myapp/main.dart';

void main() {
  testWidgets('Loads Menu Page smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const OlivosVerdesApp());

    // Verify that the initial page is the Menu Page.
    expect(find.text('Menú Virtual'), findsOneWidget);
    expect(find.text('Descubre nuestras delicias'), findsOneWidget);

    // Verify there is an image.
    expect(find.byType(Image), findsWidgets);
  });
}
