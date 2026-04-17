import 'package:flutter/material.dart';

/// Maps aid request **category** labels (from the API) to leading list icons.
///
/// Extend the switch when new categories are documented; keep labels aligned
/// with backend strings (case-insensitive).
IconData aidRequestCategoryIcon(String? category) {
  switch (category?.trim().toLowerCase() ?? '') {
    case 'food':
      return Icons.restaurant_rounded;
    default:
      return Icons.campaign_outlined;
  }
}
