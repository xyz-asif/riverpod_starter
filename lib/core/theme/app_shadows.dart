import 'package:flutter/material.dart';

class AppShadows {
  const AppShadows._();

  // Shadows are typically only used in light mode or specifically requested

  static const BoxShadow sm = BoxShadow(
    color: Color(0x0D000000), // 5% black
    blurRadius: 4,
    offset: Offset(0, 2),
  );

  static const BoxShadow md = BoxShadow(
    color: Color(0x1A000000), // 10% black
    blurRadius: 8,
    offset: Offset(0, 4),
  );

  static const BoxShadow lg = BoxShadow(
    color: Color(0x26000000), // 15% black
    blurRadius: 16,
    offset: Offset(0, 8),
  );
}
