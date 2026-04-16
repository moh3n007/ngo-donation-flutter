// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation_item_response_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DonationItemResponseDtoCWProxy {
  DonationItemResponseDto inventoryId(int? inventoryId);

  DonationItemResponseDto quantity(int? quantity);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationItemResponseDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationItemResponseDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationItemResponseDto call({int? inventoryId, int? quantity});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDonationItemResponseDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDonationItemResponseDto.copyWith.fieldName(...)`
class _$DonationItemResponseDtoCWProxyImpl
    implements _$DonationItemResponseDtoCWProxy {
  const _$DonationItemResponseDtoCWProxyImpl(this._value);

  final DonationItemResponseDto _value;

  @override
  DonationItemResponseDto inventoryId(int? inventoryId) =>
      this(inventoryId: inventoryId);

  @override
  DonationItemResponseDto quantity(int? quantity) => this(quantity: quantity);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationItemResponseDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationItemResponseDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationItemResponseDto call({
    Object? inventoryId = const $CopyWithPlaceholder(),
    Object? quantity = const $CopyWithPlaceholder(),
  }) {
    return DonationItemResponseDto(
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

extension $DonationItemResponseDtoCopyWith on DonationItemResponseDto {
  /// Returns a callable class that can be used as follows: `instanceOfDonationItemResponseDto.copyWith(...)` or like so:`instanceOfDonationItemResponseDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DonationItemResponseDtoCWProxy get copyWith =>
      _$DonationItemResponseDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonationItemResponseDto _$DonationItemResponseDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DonationItemResponseDto', json, ($checkedConvert) {
  final val = DonationItemResponseDto(
    inventoryId: $checkedConvert('inventoryId', (v) => (v as num?)?.toInt()),
    quantity: $checkedConvert('quantity', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$DonationItemResponseDtoToJson(
  DonationItemResponseDto instance,
) => <String, dynamic>{
  'inventoryId': ?instance.inventoryId,
  'quantity': ?instance.quantity,
};
