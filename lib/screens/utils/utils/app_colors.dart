import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFFF8A65);
  static const Color accent = Color(0xFFFFB74D);
  static const Color background = Color(0xFFFFFFFF);
  static const Color muted = Color(0xFFF4F4F4);
  static const Color text = Color(0xFF1A1A1A);
  static const Color subtext = Color(0xFF666666);
  static const Color peachLight = Color(0xFFFFE0B2);
  static const Color peachMedium = Color(0xFFFFAB91);
  static const Color peachDark = Color(0xFFFF7043);

  static const LinearGradient peachGradient = LinearGradient(
    colors: [primary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
