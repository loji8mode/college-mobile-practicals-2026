import 'package:flutter/material.dart';

const pixelSize = 25.0;
const pixelColor = Colors.red;
const borderColor = Colors.black;
const borderWidth = 4.0;
const cornerRadius = 5.0;
const digitOne = [
  [0, 1, 0],
  [1, 1, 0],
  [0, 1, 0],
  [0, 1, 0],
  [1, 1, 1],
];

void main() => runApp(const PixelApp());

class PixelApp extends StatelessWidget {
  const PixelApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: pixelColor),
    ),
    home: const DigitPage(),
  );
}

class DigitPage extends StatefulWidget {
  const DigitPage({super.key});
  @override
  State<DigitPage> createState() => _DigitPageState();
}

class _DigitPageState extends State<DigitPage> {
  bool _grid = false;

  Widget _pixel(int value) => value == 0
      ? const SizedBox(width: pixelSize, height: pixelSize)
      : Container(
          width: pixelSize,
          height: pixelSize,
          decoration: BoxDecoration(
            color: pixelColor,
            border: Border.all(
              color: borderColor,
              width: borderWidth,
            ),
            borderRadius: BorderRadius.circular(cornerRadius),
          ),
        );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Піксельна цифра 1')),
    body: SafeArea(
      child: Column(
        children: [
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(
                value: false,
                label: Text('Row/Column'),
              ),
              ButtonSegment(value: true, label: Text('GridView')),
            ],
            selected: {_grid},
            onSelectionChanged: (value) =>
                setState(() => _grid = value.single),
          ),
          Expanded(
            child: Center(
              child: SizedBox(
                key: const ValueKey('digit'),
                width: 3 * pixelSize,
                height: 5 * pixelSize,
                child: _grid
                    ? GridView.count(
                        crossAxisCount: 3,
                        padding: EdgeInsets.zero,
                        physics:
                            const NeverScrollableScrollPhysics(),
                        children: digitOne
                            .expand((r) => r)
                            .map(_pixel)
                            .toList(),
                      )
                    : Column(
                        children: digitOne
                            .map(
                              (row) => Row(
                                children: row.map(_pixel).toList(),
                              ),
                            )
                            .toList(),
                      ),
              ),
            ),
          ),
          const Text('Варіант 1 · 25 × 25 · рамка 4 · радіус 5'),
          const SizedBox(height: 16),
        ],
      ),
    ),
  );
}
