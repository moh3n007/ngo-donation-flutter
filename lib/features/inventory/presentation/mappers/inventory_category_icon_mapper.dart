import 'package:flutter/material.dart';

/// Maps inventory **category** labels (from the API) to list / detail icons.
///
/// Keep labels aligned with backend strings (case-insensitive). When a category
/// overlaps with aid requests, use the same icon as
/// `aid_request_category_icon_mapper.dart`.
IconData inventoryCategoryIcon(String? category) {
  switch (category?.trim().toLowerCase() ?? '') {
    case 'food':
      return Icons.restaurant_rounded;
    default:
      return Icons.inventory_2_outlined;
  }
}
