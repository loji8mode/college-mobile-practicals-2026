import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practical11/main.dart';
import 'package:practical11/providers/rgb_color_provider.dart';
import 'package:practical11/widgets/color_preview_container.dart';
import 'package:practical11/widgets/rgb_sliders_section.dart';

void main() {
  test('RgbColorProvider updates channels and clamps values', () {
    final provider = RgbColorProvider(red: 10, green: 20, blue: 30);
    var notifications = 0;
    provider.addListener(() => notifications++);

    provider.setRed(200);
    provider.setGreen(300);
    provider.setBlue(-5);

    expect(provider.red, 200);
    expect(provider.green, 255);
    expect(provider.blue, 0);
    expect(provider.color, const Color.fromARGB(255, 200, 255, 0));
    expect(provider.hexCode, '#C8FF00');
    expect(notifications, 3);
  });

  testWidgets('Custom preview and slider widgets update via Provider', (
    tester,
  ) async {
    await tester.pumpWidget(const RgbProviderApp());

    expect(find.byType(ColorPreviewContainer), findsOneWidget);
    expect(find.byType(RgbSlidersSection), findsOneWidget);

    final initialBox = tester.widget<Container>(
      find.byKey(const ValueKey('rgb-preview')),
    );
    expect(
      (initialBox.decoration! as BoxDecoration).color,
      const Color.fromARGB(255, 200, 178, 230),
    );

    final redSlider = tester.widget<Slider>(
      find.byKey(const ValueKey('slider-red')),
    );
    redSlider.onChanged!(50);
    await tester.pump();

    expect(find.text('Red: 50'), findsOneWidget);
    final updatedBox = tester.widget<Container>(
      find.byKey(const ValueKey('rgb-preview')),
    );
    expect(
      (updatedBox.decoration! as BoxDecoration).color,
      const Color.fromARGB(255, 50, 178, 230),
    );
  });
}
