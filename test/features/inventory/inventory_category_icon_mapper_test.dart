import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ngo_donation_app/features/inventory/presentation/mappers/inventory_category_icon_mapper.dart';

void main() {
  test('Food maps to restaurant icon', () {
    expect(inventoryCategoryIcon('Food'), Icons.restaurant_rounded);
    expect(inventoryCategoryIcon('food'), Icons.restaurant_rounded);
    expect(inventoryCategoryIcon(' FOOD '), Icons.restaurant_rounded);
  });

  test('unknown category uses inventory default icon', () {
    expect(inventoryCategoryIcon(null), Icons.inventory_2_outlined);
    expect(inventoryCategoryIcon(''), Icons.inventory_2_outlined);
    expect(inventoryCategoryIcon('Shelter'), Icons.inventory_2_outlined);
  });
}
