import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practical05/main.dart';

void main() {
  testWidgets('Both layouts preserve geometry and style', (
    tester,
  ) async {
    await tester.pumpWidget(const PixelApp());
    final digit = find.byKey(const ValueKey('digit'));
    final positions = <Offset>[];
    for (final grid in [false, true]) {
      if (grid) {
        await tester.tap(find.text('GridView'));
        await tester.pumpAndSettle();
      }
      expect(tester.getSize(digit), const Size(75, 125));
      final pixels = find.descendant(
        of: digit,
        matching: find.byType(Container),
      );
      expect(pixels, findsNWidgets(8));
      for (var i = 0; i < 8; i++) {
        final box = tester.widget<Container>(pixels.at(i));
        final decoration = box.decoration! as BoxDecoration;
        expect(tester.getSize(pixels.at(i)), const Size(25, 25));
        expect(decoration.color, Colors.red);
        expect(decoration.border, Border.all(width: 4));
        expect(decoration.borderRadius, BorderRadius.circular(5));
        final relative =
            tester.getTopLeft(pixels.at(i)) -
            tester.getTopLeft(digit);
        if (!grid) {
          positions.add(relative);
        } else {
          expect(relative, positions[i]);
        }
      }
      expect(tester.takeException(), isNull);
    }
    expect(positions, const [
      Offset(25, 0),
      Offset(0, 25),
      Offset(25, 25),
      Offset(25, 50),
      Offset(25, 75),
      Offset(0, 100),
      Offset(25, 100),
      Offset(50, 100),
    ]);
  });
}
