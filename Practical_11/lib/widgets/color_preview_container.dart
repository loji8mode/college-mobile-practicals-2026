import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/rgb_color_provider.dart';

/// Custom preview container displaying the live RGB color from [RgbColorProvider].
class ColorPreviewContainer extends StatelessWidget {
  const ColorPreviewContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final colorState = context.watch<RgbColorProvider>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          key: const ValueKey('rgb-preview'),
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            color: colorState.color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black26, width: 1.5),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'RGB(${colorState.red}, ${colorState.green}, ${colorState.blue}) · ${colorState.hexCode}',
          key: const ValueKey('rgb-hex'),
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }
}
