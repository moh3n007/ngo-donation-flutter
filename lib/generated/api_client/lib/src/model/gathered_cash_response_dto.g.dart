// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gathered_cash_response_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GatheredCashResponseDtoCWProxy {
  GatheredCashResponseDto currency(DonationCurrency? currency);

  GatheredCashResponseDto totalAmount(double? totalAmount);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `GatheredCashResponseDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// GatheredCashResponseDto(...).copyWith(id: 12, name: "My name")
  /// ````
  GatheredCashResponseDto call({
    DonationCurrency? currency,
    double? totalAmount,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfGatheredCashResponseDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfGatheredCashResponseDto.copyWith.fieldName(...)`
class _$GatheredCashResponseDtoCWProxyImpl
    implements _$GatheredCashResponseDtoCWProxy {
  const _$GatheredCashResponseDtoCWProxyImpl(this._value);

  final GatheredCashResponseDto _value;

  @override
  GatheredCashResponseDto currency(DonationCurrency? currency) =>
      this(currency: currency);

  @override
  GatheredCashResponseDto totalAmount(double? totalAmount) =>
      this(totalAmount: totalAmount);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `GatheredCashResponseDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// GatheredCashResponseDto(...).copyWith(id: 12, name: "My name")
  /// ````
  GatheredCashResponseDto call({
    Object? currency = const $CopyWithPlaceholder(),
    Object? totalAmount = const $CopyWithPlaceholder(),
  }) {
    return GatheredCashResponseDto(
      currency: currency == const $CopyWithPlaceholder()
          ? _value.currency
          // ignore: cast_nullable_to_non_nullable
          : currency as DonationCurrency?,
      totalAmount: totalAmount == const $CopyWithPlaceholder()
          ? _value.totalAmount
          // ignore: cast_nullable_to_non_nullable
          : totalAmount as double?,
    );
  }
}

extension $GatheredCashResponseDtoCopyWith on GatheredCashResponseDto {
  /// Returns a callable class that can be used as follows: `instanceOfGatheredCashResponseDto.copyWith(...)` or like so:`instanceOfGatheredCashResponseDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GatheredCashResponseDtoCWProxy get copyWith =>
      _$GatheredCashResponseDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GatheredCashResponseDto _$GatheredCashResponseDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('GatheredCashResponseDto', json, ($checkedConvert) {
  final val = GatheredCashResponseDto(
    currency: $checkedConvert(
      'currency',
      (v) => $enumDecodeNullable(_$DonationCurrencyEnumMap, v),
    ),
    totalAmount: $checkedConvert('totalAmount', (v) => (v as num?)?.toDouble()),
  );
  return val;
});

Map<String, dynamic> _$GatheredCashResponseDtoToJson(
  GatheredCashResponseDto instance,
) => <String, dynamic>{
  'currency': ?_$DonationCurrencyEnumMap[instance.currency],
  'totalAmount': ?instance.totalAmount,
};

const _$DonationCurrencyEnumMap = {DonationCurrency.number1: 1};
