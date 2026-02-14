import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:champ/main.dart';

void main() {
  testWidgets('Champ App Home Screen Full UI Test', (WidgetTester tester) async {
    // 1. Build our app and trigger a frame.
    await tester.pumpWidget(const ChampApp());

    // 2. Verify Header & Search are present (Top Section)
    expect(find.text('Delivery in 10 minutes'), findsOneWidget);
    expect(find.text('Search "eggs"'), findsOneWidget);

    // 3. Verify Section Titles
    expect(find.text('Shop by Category'), findsOneWidget);
    expect(find.text('Bestsellers'), findsOneWidget);

    // 4. Verify Banners and Categories are rendered
    // We check for the text inside our helper widgets
    expect(find.text('Vegetables'), findsOneWidget);
    expect(find.text('Dairy'), findsOneWidget);

    // 5. TEST SCROLLING:
    // Because the Product Grid is at the bottom, we might need to scroll to see it.
    final listFinder = find.byType(Scrollable);
    final itemFinder = find.text('Amul Milk');

    // Scroll until the "Amul Milk" product card is visible
    await tester.scrollUntilVisible(itemFinder, 500.0, scrollable: listFinder);

    // 6. Verify Product Details
    expect(itemFinder, findsWidgets); // findsWidgets because we have 4 identical cards
    expect(find.text('ADD'), findsWidgets);
  });
}