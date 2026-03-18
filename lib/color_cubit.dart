import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A [Cubit] that manages the background color of the app.
class ColorCubit extends Cubit<Color> {
  static const int _maxColorValue = 256;
  static const int _fullOpacity = 255;

  /// Initializes with white as the default color.
  ColorCubit() : super(Colors.white);
  // The maximum value for a color channel (red, green, blue)

  /// Updates the current color to the given color.
  void changeColor() {
    emit(_getRandomColor());
  }

  Color _getRandomColor() {
    final random = Random();

    return Color.fromARGB(
      _fullOpacity,
      random.nextInt(_maxColorValue),
      random.nextInt(_maxColorValue),
      random.nextInt(_maxColorValue),
    );
  }
}
