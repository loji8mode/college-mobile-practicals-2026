import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practical04/main.dart';

void main() {
  testWidgets('Варіант 1 і перехід 0 → 1 → 3', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text(appTitle), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    final app = tester.widget<MaterialApp>(
      find.byType(MaterialApp),
    );
    expect(
      app.theme!.colorScheme,
      ColorScheme.fromSeed(seedColor: Colors.red),
    );
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
    await tester.tap(find.byType(FloatingActionButton));
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    expect(find.text('3'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
