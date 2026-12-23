import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:farmer_price_app/main.dart';
import 'package:farmer_price_app/utils/formatters.dart';

void main() {
  testWidgets('list shows all 5 crops', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: FarmerPriceApp()));

    expect(find.text('Crop Prices'), findsOneWidget);
    for (final name in [
      'Rice (well-milled)',
      'Corn (yellow)',
      'Onion (red)',
      'Tomato',
      'Eggplant',
    ]) {
      expect(find.text(name), findsOneWidget);
    }
  });

  testWidgets('tapping a crop opens its detail screen', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: FarmerPriceApp()));

    await tester.tap(find.text('Tomato'));
    await tester.pumpAndSettle();

    expect(find.text('Kamatis'), findsOneWidget);
    expect(find.text('₱60.00'), findsOneWidget);
    expect(find.text('Calabarzon'), findsOneWidget);
    expect(find.text('Dec 21, 2026'), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
  });

  test('formatPeso adds thousands separators', () {
    expect(formatPeso(1234.5), '₱1,234.50');
    expect(formatPeso(48), '₱48.00');
  });
}
