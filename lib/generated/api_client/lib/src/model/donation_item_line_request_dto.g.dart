// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation_item_line_request_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DonationItemLineRequestDtoCWProxy {
  DonationItemLineRequestDto inventoryId(int? inventoryId);

  DonationItemLineRequestDto quantity(int? quantity);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationItemLineRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationItemLineRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationItemLineRequestDto call({int? inventoryId, int? quantity});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDonationItemLineRequestDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDonationItemLineRequestDto.copyWith.fieldName(...)`
class _$DonationItemLineRequestDtoCWProxyImpl
    implements _$DonationItemLineRequestDtoCWProxy {
  const _$DonationItemLineRequestDtoCWProxyImpl(this._value);

  final DonationItemLineRequestDto _value;

  @override
  DonationItemLineRequestDto inventoryId(int? inventoryId) =>
      this(inventoryId: inventoryId);

  @override
  DonationItemLineRequestDto quantity(int? quantity) =>
      this(quantity: quantity);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationItemLineRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationItemLineRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationItemLineRequestDto call({
    Object? inventoryId = const $CopyWithPlaceholder(),
    Object? quantity = const $CopyWithPlaceholder(),
  }) {
    return DonationItemLineRequestDto(
      inventoryId: inventoryId == const $CopyWithPlaceholder()
          ? _value.inventoryId
          // ignore: cast_nullable_to_non_nullable
          : inventoryId as int?,
      quantity: quantity == const $CopyWithPlaceholder()
          ? _value.quantity
          // ignore: cast_nullable_to_non_nullable
          : quantity as int?,
    );
  }
}

extension $DonationItemLineRequestDtoCopyWith on DonationItemLineRequestDto {
  /// Returns a callable class that can be used as follows: `instanceOfDonationItemLineRequestDto.copyWith(...)` or like so:`instanceOfDonationItemLineRequestDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DonationItemLineRequestDtoCWProxy get copyWith =>
      _$DonationItemLineRequestDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonationItemLineRequestDto _$DonationItemLineRequestDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DonationItemLineRequestDto', json, ($checkedConvert) {
  final val = DonationItemLineRequestDto(
    inventoryId: $checkedConvert('inventoryId', (v) => (v as num?)?.toInt()),
    quantity: $checkedConvert('quantity', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$DonationItemLineRequestDtoToJson(
  DonationItemLineRequestDto instance,
) => <String, dynamic>{
  'inventoryId': ?instance.inventoryId,
  'quantity': ?instance.quantity,
};
