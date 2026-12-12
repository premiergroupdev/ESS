import 'package:flutter/material.dart';

/// Colors of the QMS module (matches the purple QMS tile on the app hub).
/// Use these on every QMS screen so the module looks consistent.
class QmsColors {
  static const Color light = Color(0xFFA777F7);
  static const Color mid = Color(0xFF6934D6);
  static const Color deep = Color(0xFF3B1D8F);
  static const Color bg = Color(0xFFF5F3FC);

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [light, mid, deep],
    stops: [0.0, 0.5, 1.0],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [light, mid],
  );
}