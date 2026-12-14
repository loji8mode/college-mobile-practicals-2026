import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/rgb_color_provider.dart';

/// Custom slider section widget that reads and updates [RgbColorProvider].
class RgbSlidersSection extends StatelessWidget {
  const RgbSlidersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<RgbColorProvider>();
    final actions = context.read<RgbColorProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ChannelSlider(
          sliderKey: const ValueKey('slider-red'),
          label: 'Red',
          value: state.red,
          activeColor: Colors.red,
          onChanged: (v) => actions.setRed(v.round()),
        ),
        _ChannelSlider(
          sliderKey: const ValueKey('slider-green'),
          label: 'Green',
          value: state.green,
          activeColor: Colors.green,
          onChanged: (v) => actions.setGreen(v.round()),
        ),
        _ChannelSlider(
          sliderKey: const ValueKey('slider-blue'),
          label: 'Blue',
          value: state.blue,
          activeColor: Colors.blue,
          onChanged: (v) => actions.setBlue(v.round()),
        ),
      ],
    );
  }
}

class _ChannelSlider extends StatelessWidget {
  const _ChannelSlider({
    required this.sliderKey,
    required this.label,
    required this.value,
    required this.activeColor,
    required this.onChanged,
  });

  final Key sliderKey;
  final String label;
  final int value;
  final Color activeColor;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          '$label: $value',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      Slider(
        key: sliderKey,
        value: value.toDouble(),
        min: 0,
        max: 255,
        divisions: 255,
        activeColor: activeColor,
        label: '$value',
        onChanged: onChanged,
      ),
    ],
  );
}
