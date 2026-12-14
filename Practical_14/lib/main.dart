import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

void main() => runApp(const NativeCapabilitiesApp());

typedef CameraCaptureFn = Future<XFile?> Function();

class NativeCapabilitiesApp extends StatelessWidget {
  const NativeCapabilitiesApp({super.key, this.capturePhoto});

  final CameraCaptureFn? capturePhoto;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Нативні можливості платформи',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      useMaterial3: true,
    ),
    home: NativeHomePage(capturePhoto: capturePhoto),
  );
}

class NativeHomePage extends StatefulWidget {
  const NativeHomePage({super.key, this.capturePhoto});

  final CameraCaptureFn? capturePhoto;

  @override
  State<NativeHomePage> createState() => _NativeHomePageState();
}

class _NativeHomePageState extends State<NativeHomePage> {
  static const _channel = MethodChannel('ua.tfklntu.mobile/native');
  final ImagePicker _picker = ImagePicker();

  String? _nativeMessage;
  String? _errorMessage;
  String? _photoPath;
  bool _busy = false;

  Future<void> _fetchNativeGreeting() async {
    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    try {
      final result = await _channel.invokeMethod<String>('getNativeGreeting');
      if (!mounted) return;
      setState(() => _nativeMessage = result ?? 'Порожня відповідь');
    } on PlatformException catch (e) {
      if (!mounted) return;
      setState(
        () =>
            _errorMessage = 'Помилка нативного виклику: ${e.message ?? e.code}',
      );
    } on MissingPluginException {
      if (!mounted) return;
      setState(
        () => _errorMessage =
            'Нативний канал доступний лише на Android/iOS пристрої.',
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _takePhoto() async {
    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    try {
      final capture =
          widget.capturePhoto ??
          () => _picker.pickImage(source: ImageSource.camera, imageQuality: 85);
      final file = await capture();
      if (!mounted) return;
      if (file == null) {
        setState(() => _errorMessage = 'Зйомку скасовано користувачем.');
        return;
      }
      setState(() => _photoPath = file.path);
    } on PlatformException catch (e) {
      if (!mounted) return;
      setState(
        () => _errorMessage =
            'Не вдалося відкрити камеру (${e.code}): ${e.message ?? "перевірте дозвіл на камеру"}',
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = 'Помилка камери: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      title: const Text('Нативні можливості (PR14)'),
    ),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'MethodChannel (Android Kotlin)',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _nativeMessage ??
                          'Натисніть кнопку для виклику нативного коду',
                      key: const ValueKey('native-result'),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      key: const ValueKey('btn-native'),
                      onPressed: _busy ? null : _fetchNativeGreeting,
                      icon: const Icon(Icons.android),
                      label: const Text('Отримати з нативного коду'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Камера пристрою (image_picker)',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.tonalIcon(
                      key: const ValueKey('btn-camera'),
                      onPressed: _busy ? null : _takePhoto,
                      icon: const Icon(Icons.camera_alt_outlined),
                      label: const Text('Зробити фото'),
                    ),
                    const SizedBox(height: 12),
                    if (_photoPath != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          File(_photoPath!),
                          key: const ValueKey('captured-photo'),
                          height: 320,
                          fit: BoxFit.cover,
                        ),
                      )
                    else
                      Container(
                        height: 180,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('Фото ще не зроблено'),
                      ),
                  ],
                ),
              ),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                key: const ValueKey('error-text'),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}
