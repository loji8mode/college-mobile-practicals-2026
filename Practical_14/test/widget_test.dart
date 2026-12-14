import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:practical14/main.dart';

void main() {
  const channel = MethodChannel('ua.tfklntu.mobile/native');

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  testWidgets('MethodChannel displays native string Hi, Mom!', (tester) async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'getNativeGreeting') return 'Hi, Mom!';
          return null;
        });

    await tester.pumpWidget(const NativeCapabilitiesApp());
    await tester.tap(find.byKey(const ValueKey('btn-native')));
    await tester.pumpAndSettle();

    expect(find.text('Hi, Mom!'), findsOneWidget);
  });

  testWidgets('Handles camera capture cancellation and PlatformException', (
    tester,
  ) async {
    await tester.pumpWidget(
      NativeCapabilitiesApp(capturePhoto: () async => null),
    );
    await tester.tap(find.byKey(const ValueKey('btn-camera')));
    await tester.pumpAndSettle();
    expect(find.text('Зйомку скасовано користувачем.'), findsOneWidget);

    await tester.pumpWidget(
      NativeCapabilitiesApp(
        capturePhoto: () async => throw PlatformException(
          code: 'camera_access_denied',
          message: 'Permission denied',
        ),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('btn-camera')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('error-text')), findsOneWidget);
  });

  testWidgets('Displays captured photo from camera callback', (tester) async {
    final tempDir = Directory.systemTemp.createTempSync('pr14_test_');
    addTearDown(() => tempDir.deleteSync(recursive: true));
    final fakePhoto = File('${tempDir.path}/sample.png');
    fakePhoto.writeAsBytesSync(const <int>[0]);

    await tester.pumpWidget(
      NativeCapabilitiesApp(capturePhoto: () async => XFile(fakePhoto.path)),
    );
    await tester.tap(find.byKey(const ValueKey('btn-camera')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('captured-photo')), findsOneWidget);
  });
}
