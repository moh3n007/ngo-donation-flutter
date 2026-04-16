// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_in_kind_summary_line_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DonorInKindSummaryLineDtoCWProxy {
  DonorInKindSummaryLineDto inventoryId(int? inventoryId);

  DonorInKindSummaryLineDto itemName(String? itemName);

  DonorInKindSummaryLineDto category(String? category);

  DonorInKindSummaryLineDto totalQuantity(int? totalQuantity);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonorInKindSummaryLineDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonorInKindSummaryLineDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonorInKindSummaryLineDto call({
    int? inventoryId,
    String? itemName,
    String? category,
    int? totalQuantity,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDonorInKindSummaryLineDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDonorInKindSummaryLineDto.copyWith.fieldName(...)`
class _$DonorInKindSummaryLineDtoCWProxyImpl
    implements _$DonorInKindSummaryLineDtoCWProxy {
  const _$DonorInKindSummaryLineDtoCWProxyImpl(this._value);

  final DonorInKindSummaryLineDto _value;

  @override
  DonorInKindSummaryLineDto inventoryId(int? inventoryId) =>
      this(inventoryId: inventoryId);

  @override
  DonorInKindSummaryLineDto itemName(String? itemName) =>
      this(itemName: itemName);

  @override
  DonorInKindSummaryLineDto category(String? category) =>
      this(category: category);

  @override
  DonorInKindSummaryLineDto totalQuantity(int? totalQuantity) =>
      this(totalQuantity: totalQuantity);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonorInKindSummaryLineDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonorInKindSummaryLineDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonorInKindSummaryLineDto call({
    Object? inventoryId = const $CopyWithPlaceholder(),
    Object? itemName = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? totalQuantity = const $CopyWithPlaceholder(),
  }) {
    return DonorInKindSummaryLineDto(
      inventoryId: inventoryId == const $CopyWithPlaceholder()
          ? _value.inventoryId
          // ignore: cast_nullable_to_non_nullable
          : inventoryId as int?,
      itemName: itemName == const $CopyWithPlaceholder()
          ? _value.itemName
          // ignore: cast_nullable_to_non_nullable
          : itemName as String?,
      category: category == const $CopyWithPlaceholder()
          ? _value.category
          // ignore: cast_nullable_to_non_nullable
          : category as String?,
      totalQuantity: totalQuantity == const $CopyWithPlaceholder()
          ? _value.totalQuantity
          // ignore: cast_nullable_to_non_nullable
          : totalQuantity as int?,
    );
  }
}

extension $DonorInKindSummaryLineDtoCopyWith on DonorInKindSummaryLineDto {
  /// Returns a callable class that can be used as follows: `instanceOfDonorInKindSummaryLineDto.copyWith(...)` or like so:`instanceOfDonorInKindSummaryLineDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DonorInKindSummaryLineDtoCWProxy get copyWith =>
      _$DonorInKindSummaryLineDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonorInKindSummaryLineDto _$DonorInKindSummaryLineDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DonorInKindSummaryLineDto', json, ($checkedConvert) {
  final val = DonorInKindSummaryLineDto(
    inventoryId: $checkedConvert('inventoryId', (v) => (v as num?)?.toInt()),
    itemName: $checkedConvert('itemName', (v) => v as String?),
    category: $checkedConvert('category', (v) => v as String?),
    totalQuantity: $checkedConvert(
      'totalQuantity',
      (v) => (v as num?)?.toInt(),
    ),
  );
  return val;
});

Map<String, dynamic> _$DonorInKindSummaryLineDtoToJson(
  DonorInKindSummaryLineDto instance,
) => <String, dynamic>{
  'inventoryId': ?instance.inventoryId,
  'itemName': ?instance.itemName,
  'category': ?instance.category,
  'totalQuantity': ?instance.totalQuantity,
};
