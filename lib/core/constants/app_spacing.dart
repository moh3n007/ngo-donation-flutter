import 'package:flutter/material.dart';

/// 8px grid spacing scale for consistent layout padding and gaps.
abstract final class AppSpacing {
  static const double s1 = 8;
  static const double s2 = 16;
  static const double s3 = 24;
  static const double s4 = 32;

  static const EdgeInsets screenPadding = EdgeInsets.all(s3);
  static const EdgeInsets cardPadding = EdgeInsets.all(s3);
}
