import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/rgb_color_provider.dart';
import 'widgets/color_preview_container.dart';
import 'widgets/rgb_sliders_section.dart';

void main() => runApp(const RgbProviderApp());

class RgbProviderApp extends StatelessWidget {
  const RgbProviderApp({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => RgbColorProvider(),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Підбір RGB кольору (Provider)',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const RgbHomePage(),
    ),
  );
}

class RgbHomePage extends StatelessWidget {
  const RgbHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      title: const Text('Підбір RGB (Provider)'),
    ),
    body: const SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ColorPreviewContainer(),
              SizedBox(height: 28),
              RgbSlidersSection(),
            ],
          ),
        ),
      ),
    ),
  );
}
