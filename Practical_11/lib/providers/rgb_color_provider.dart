import 'package:flutter/material.dart';

/// Holds the RGB channel values (0..255) and notifies listeners on change.
class RgbColorProvider extends ChangeNotifier {
  RgbColorProvider({int red = 200, int green = 178, int blue = 230})
    : _red = red.clamp(0, 255),
      _green = green.clamp(0, 255),
      _blue = blue.clamp(0, 255);

  int _red;
  int _green;
  int _blue;

  int get red => _red;
  int get green => _green;
  int get blue => _blue;

  Color get color => Color.fromARGB(255, _red, _green, _blue);

  String get hexCode =>
      '#${_red.toRadixString(16).padLeft(2, '0').toUpperCase()}'
      '${_green.toRadixString(16).padLeft(2, '0').toUpperCase()}'
      '${_blue.toRadixString(16).padLeft(2, '0').toUpperCase()}';

  void setRed(int value) {
    final clamped = value.clamp(0, 255);
    if (_red == clamped) return;
    _red = clamped;
    notifyListeners();
  }

  void setGreen(int value) {
    final clamped = value.clamp(0, 255);
    if (_green == clamped) return;
    _green = clamped;
    notifyListeners();
  }

  void setBlue(int value) {
    final clamped = value.clamp(0, 255);
    if (_blue == clamped) return;
    _blue = clamped;
    notifyListeners();
  }
}
