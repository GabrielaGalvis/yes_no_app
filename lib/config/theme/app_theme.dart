import 'package:flutter/material.dart';

const Color _customColor = Color(0xFF49149F);

const List<Color> _colorThemes = [
  _customColor,
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.pink,
];

class AppTheme {
  final int colorSelected;

  AppTheme({this.colorSelected = 0})
    : assert(
        colorSelected > 0 && colorSelected <= _colorThemes.length - 1,
        'Colors must be between 0 and ${_colorThemes.length - 1}',
      );

  ThemeData theme() {
    return ThemeData(
      colorSchemeSeed: _colorThemes[colorSelected], //,
      //brightness: Brightness.dark
    );
  }
}
