// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_donation_request_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CreateDonationRequestDtoCWProxy {
  CreateDonationRequestDto type(DonationType type);

  CreateDonationRequestDto amount(double? amount);

  CreateDonationRequestDto currency(DonationCurrency? currency);

  CreateDonationRequestDto items(List<DonationItemLineRequestDto>? items);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CreateDonationRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CreateDonationRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  CreateDonationRequestDto call({
    DonationType type,
    double? amount,
    DonationCurrency? currency,
    List<DonationItemLineRequestDto>? items,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfCreateDonationRequestDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfCreateDonationRequestDto.copyWith.fieldName(...)`
class _$CreateDonationRequestDtoCWProxyImpl
    implements _$CreateDonationRequestDtoCWProxy {
  const _$CreateDonationRequestDtoCWProxyImpl(this._value);

  final CreateDonationRequestDto _value;

  @override
  CreateDonationRequestDto type(DonationType type) => this(type: type);

  @override
  CreateDonationRequestDto amount(double? amount) => this(amount: amount);

  @override
  CreateDonationRequestDto currency(DonationCurrency? currency) =>
      this(currency: currency);

  @override
  CreateDonationRequestDto items(List<DonationItemLineRequestDto>? items) =>
      this(items: items);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CreateDonationRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CreateDonationRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  CreateDonationRequestDto call({
    Object? type = const $CopyWithPlaceholder(),
    Object? amount = const $CopyWithPlaceholder(),
    Object? currency = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return CreateDonationRequestDto(
      type: type == const $CopyWithPlaceholder()
          ? _value.type
          // ignore: cast_nullable_to_non_nullable
          : type as DonationType,
      amount: amount == const $CopyWithPlaceholder()
          ? _value.amount
          // ignore: cast_nullable_to_non_nullable
          : amount as double?,
      currency: currency == const $CopyWithPlaceholder()
          ? _value.currency
          // ignore: cast_nullable_to_non_nullable
          : currency as DonationCurrency?,
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<DonationItemLineRequestDto>?,
    );
  }
}

extension $CreateDonationRequestDtoCopyWith on CreateDonationRequestDto {
  /// Returns a callable class that can be used as follows: `instanceOfCreateDonationRequestDto.copyWith(...)` or like so:`instanceOfCreateDonationRequestDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CreateDonationRequestDtoCWProxy get copyWith =>
      _$CreateDonationRequestDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateDonationRequestDto _$CreateDonationRequestDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CreateDonationRequestDto', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['type']);
  final val = CreateDonationRequestDto(
    type: $checkedConvert('type', (v) => $enumDecode(_$DonationTypeEnumMap, v)),
    amount: $checkedConvert('amount', (v) => (v as num?)?.toDouble()),
    currency: $checkedConvert(
      'currency',
      (v) => $enumDecodeNullable(_$DonationCurrencyEnumMap, v),
    ),
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) =>
                DonationItemLineRequestDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$CreateDonationRequestDtoToJson(
  CreateDonationRequestDto instance,
) => <String, dynamic>{
  'type': _$DonationTypeEnumMap[instance.type]!,
  'amount': ?instance.amount,
  'currency': ?_$DonationCurrencyEnumMap[instance.currency],
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
};

const _$DonationTypeEnumMap = {
  DonationType.number1: 1,
  DonationType.number2: 2,
};

const _$DonationCurrencyEnumMap = {DonationCurrency.number1: 1};
