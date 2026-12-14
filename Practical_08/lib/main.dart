import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const ThemedAuthApp());

class ThemedAuthApp extends StatelessWidget {
  const ThemedAuthApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Налаштування зовнішнього вигляду',
    debugShowCheckedModeBanner: false,
    theme: buildAppTheme(),
    home: const LoginScreen(),
  );
}
