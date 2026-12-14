import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practical08/main.dart';

void main() {
  testWidgets('ThemeData defines input and button themes', (tester) async {
    await tester.pumpWidget(const ThemedAuthApp());
    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    final theme = materialApp.theme!;
    expect(theme.inputDecorationTheme.filled, isTrue);
    expect(theme.elevatedButtonTheme.style, isNotNull);
    expect(theme.outlinedButtonTheme.style, isNotNull);
    expect(theme.textButtonTheme.style, isNotNull);
  });

  testWidgets('All three screens display validation errors', (tester) async {
    await tester.pumpWidget(const ThemedAuthApp());

    // Login validation errors
    await tester.tap(find.byKey(const ValueKey('submit')));
    await tester.pump();
    expect(find.text('Обов’язкове поле'), findsNWidgets(2));

    // Navigate to Sign up and check validation errors
    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('submit')));
    await tester.pump();
    expect(find.text('Обов’язкове поле'), findsNWidgets(3));

    // Back to Login, then Reset password
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset password'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('email')), 'bad-email');
    await tester.tap(find.byKey(const ValueKey('submit')));
    await tester.pump();
    expect(find.text('Некоректний email'), findsOneWidget);
  });
}
