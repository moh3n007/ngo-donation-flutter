// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_donations_summary_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DonorDonationsSummaryDtoCWProxy {
  DonorDonationsSummaryDto cash(GatheredCashResponseDto? cash);

  DonorDonationsSummaryDto inKindItems(
    List<DonorInKindSummaryLineDto>? inKindItems,
  );

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonorDonationsSummaryDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonorDonationsSummaryDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonorDonationsSummaryDto call({
    GatheredCashResponseDto? cash,
    List<DonorInKindSummaryLineDto>? inKindItems,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDonorDonationsSummaryDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDonorDonationsSummaryDto.copyWith.fieldName(...)`
class _$DonorDonationsSummaryDtoCWProxyImpl
    implements _$DonorDonationsSummaryDtoCWProxy {
  const _$DonorDonationsSummaryDtoCWProxyImpl(this._value);

  final DonorDonationsSummaryDto _value;

  @override
  DonorDonationsSummaryDto cash(GatheredCashResponseDto? cash) =>
      this(cash: cash);

  @override
  DonorDonationsSummaryDto inKindItems(
    List<DonorInKindSummaryLineDto>? inKindItems,
  ) => this(inKindItems: inKindItems);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonorDonationsSummaryDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonorDonationsSummaryDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonorDonationsSummaryDto call({
    Object? cash = const $CopyWithPlaceholder(),
    Object? inKindItems = const $CopyWithPlaceholder(),
  }) {
    return DonorDonationsSummaryDto(
      cash: cash == const $CopyWithPlaceholder()
          ? _value.cash
          // ignore: cast_nullable_to_non_nullable
          : cash as GatheredCashResponseDto?,
      inKindItems: inKindItems == const $CopyWithPlaceholder()
          ? _value.inKindItems
          // ignore: cast_nullable_to_non_nullable
          : inKindItems as List<DonorInKindSummaryLineDto>?,
    );
  }
}

extension $DonorDonationsSummaryDtoCopyWith on DonorDonationsSummaryDto {
  /// Returns a callable class that can be used as follows: `instanceOfDonorDonationsSummaryDto.copyWith(...)` or like so:`instanceOfDonorDonationsSummaryDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DonorDonationsSummaryDtoCWProxy get copyWith =>
      _$DonorDonationsSummaryDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonorDonationsSummaryDto _$DonorDonationsSummaryDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DonorDonationsSummaryDto', json, ($checkedConvert) {
  final val = DonorDonationsSummaryDto(
    cash: $checkedConvert(
      'cash',
      (v) => v == null
          ? null
          : GatheredCashResponseDto.fromJson(v as Map<String, dynamic>),
    ),
    inKindItems: $checkedConvert(
      'inKindItems',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) =>
                DonorInKindSummaryLineDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$DonorDonationsSummaryDtoToJson(
  DonorDonationsSummaryDto instance,
) => <String, dynamic>{
  'cash': ?instance.cash?.toJson(),
  'inKindItems': ?instance.inKindItems?.map((e) => e.toJson()).toList(),
};
