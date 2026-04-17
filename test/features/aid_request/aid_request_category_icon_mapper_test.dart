import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ngo_donation_app/features/aid_request/presentation/mappers/aid_request_category_icon_mapper.dart';

void main() {
  test('Food maps to restaurant icon', () {
    expect(aidRequestCategoryIcon('Food'), Icons.restaurant_rounded);
    expect(aidRequestCategoryIcon('food'), Icons.restaurant_rounded);
    expect(aidRequestCategoryIcon(' FOOD '), Icons.restaurant_rounded);
  });

  test('unknown category uses default icon', () {
    expect(aidRequestCategoryIcon(null), Icons.campaign_outlined);
    expect(aidRequestCategoryIcon(''), Icons.campaign_outlined);
    expect(aidRequestCategoryIcon('Clothing'), Icons.campaign_outlined);
  });
}
