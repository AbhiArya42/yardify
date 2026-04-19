import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:bookingyard/app.dart';

void main() {
  testWidgets('App builds successfully', (WidgetTester tester) async {
    // Build app
    await tester.pumpWidget(
      ProviderScope(
        child: MyApp(),
      ),
    );

    // Basic sanity check
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
