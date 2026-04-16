// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation_list_item_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DonationListItemDtoCWProxy {
  DonationListItemDto id(int? id);

  DonationListItemDto donorId(int? donorId);

  DonationListItemDto donor(DonationListItemDonorDto? donor);

  DonationListItemDto type(DonationType? type);

  DonationListItemDto amount(double? amount);

  DonationListItemDto currency(DonationCurrency? currency);

  DonationListItemDto status(DonationStatus? status);

  DonationListItemDto transactionDate(DateTime? transactionDate);

  DonationListItemDto trackingCode(String? trackingCode);

  DonationListItemDto reviewedAt(DateTime? reviewedAt);

  DonationListItemDto reviewedBy(DonationReviewerUserDto? reviewedBy);

  DonationListItemDto items(List<DonationItemResponseDto>? items);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationListItemDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationListItemDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationListItemDto call({
    int? id,
    int? donorId,
    DonationListItemDonorDto? donor,
    DonationType? type,
    double? amount,
    DonationCurrency? currency,
    DonationStatus? status,
    DateTime? transactionDate,
    String? trackingCode,
    DateTime? reviewedAt,
    DonationReviewerUserDto? reviewedBy,
    List<DonationItemResponseDto>? items,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDonationListItemDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDonationListItemDto.copyWith.fieldName(...)`
class _$DonationListItemDtoCWProxyImpl implements _$DonationListItemDtoCWProxy {
  const _$DonationListItemDtoCWProxyImpl(this._value);

  final DonationListItemDto _value;

  @override
  DonationListItemDto id(int? id) => this(id: id);

  @override
  DonationListItemDto donorId(int? donorId) => this(donorId: donorId);

  @override
  DonationListItemDto donor(DonationListItemDonorDto? donor) =>
      this(donor: donor);

  @override
  DonationListItemDto type(DonationType? type) => this(type: type);

  @override
  DonationListItemDto amount(double? amount) => this(amount: amount);

  @override
  DonationListItemDto currency(DonationCurrency? currency) =>
      this(currency: currency);

  @override
  DonationListItemDto status(DonationStatus? status) => this(status: status);

  @override
  DonationListItemDto transactionDate(DateTime? transactionDate) =>
      this(transactionDate: transactionDate);

  @override
  DonationListItemDto trackingCode(String? trackingCode) =>
      this(trackingCode: trackingCode);

  @override
  DonationListItemDto reviewedAt(DateTime? reviewedAt) =>
      this(reviewedAt: reviewedAt);

  @override
  DonationListItemDto reviewedBy(DonationReviewerUserDto? reviewedBy) =>
      this(reviewedBy: reviewedBy);

  @override
  DonationListItemDto items(List<DonationItemResponseDto>? items) =>
      this(items: items);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationListItemDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationListItemDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationListItemDto call({
    Object? id = const $CopyWithPlaceholder(),
    Object? donorId = const $CopyWithPlaceholder(),
    Object? donor = const $CopyWithPlaceholder(),
    Object? type = const $CopyWithPlaceholder(),
    Object? amount = const $CopyWithPlaceholder(),
    Object? currency = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? transactionDate = const $CopyWithPlaceholder(),
    Object? trackingCode = const $CopyWithPlaceholder(),
    Object? reviewedAt = const $CopyWithPlaceholder(),
    Object? reviewedBy = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return DonationListItemDto(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      donorId: donorId == const $CopyWithPlaceholder()
          ? _value.donorId
          // ignore: cast_nullable_to_non_nullable
          : donorId as int?,
      donor: donor == const $CopyWithPlaceholder()
          ? _value.donor
          // ignore: cast_nullable_to_non_nullable
          : donor as DonationListItemDonorDto?,
      type: type == const $CopyWithPlaceholder()
          ? _value.type
          // ignore: cast_nullable_to_non_nullable
          : type as DonationType?,
      amount: amount == const $CopyWithPlaceholder()
          ? _value.amount
          // ignore: cast_nullable_to_non_nullable
          : amount as double?,
      currency: currency == const $CopyWithPlaceholder()
          ? _value.currency
          // ignore: cast_nullable_to_non_nullable
          : currency as DonationCurrency?,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as DonationStatus?,
      transactionDate: transactionDate == const $CopyWithPlaceholder()
          ? _value.transactionDate
          // ignore: cast_nullable_to_non_nullable
          : transactionDate as DateTime?,
      trackingCode: trackingCode == const $CopyWithPlaceholder()
          ? _value.trackingCode
          // ignore: cast_nullable_to_non_nullable
          : trackingCode as String?,
      reviewedAt: reviewedAt == const $CopyWithPlaceholder()
          ? _value.reviewedAt
          // ignore: cast_nullable_to_non_nullable
          : reviewedAt as DateTime?,
      reviewedBy: reviewedBy == const $CopyWithPlaceholder()
          ? _value.reviewedBy
          // ignore: cast_nullable_to_non_nullable
          : reviewedBy as DonationReviewerUserDto?,
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<DonationItemResponseDto>?,
    );
  }
}

extension $DonationListItemDtoCopyWith on DonationListItemDto {
  /// Returns a callable class that can be used as follows: `instanceOfDonationListItemDto.copyWith(...)` or like so:`instanceOfDonationListItemDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DonationListItemDtoCWProxy get copyWith =>
      _$DonationListItemDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonationListItemDto _$DonationListItemDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DonationListItemDto', json, ($checkedConvert) {
      final val = DonationListItemDto(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        donorId: $checkedConvert('donorId', (v) => (v as num?)?.toInt()),
        donor: $checkedConvert(
          'donor',
          (v) => v == null
              ? null
              : DonationListItemDonorDto.fromJson(v as Map<String, dynamic>),
        ),
        type: $checkedConvert(
          'type',
          (v) => $enumDecodeNullable(_$DonationTypeEnumMap, v),
        ),
        amount: $checkedConvert('amount', (v) => (v as num?)?.toDouble()),
        currency: $checkedConvert(
          'currency',
          (v) => $enumDecodeNullable(_$DonationCurrencyEnumMap, v),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(_$DonationStatusEnumMap, v),
        ),
        transactionDate: $checkedConvert(
          'transactionDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        trackingCode: $checkedConvert('trackingCode', (v) => v as String?),
        reviewedAt: $checkedConvert(
          'reviewedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        reviewedBy: $checkedConvert(
          'reviewedBy',
          (v) => v == null
              ? null
              : DonationReviewerUserDto.fromJson(v as Map<String, dynamic>),
        ),
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) =>
                    DonationItemResponseDto.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$DonationListItemDtoToJson(
  DonationListItemDto instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'donorId': ?instance.donorId,
  'donor': ?instance.donor?.toJson(),
  'type': ?_$DonationTypeEnumMap[instance.type],
  'amount': ?instance.amount,
  'currency': ?_$DonationCurrencyEnumMap[instance.currency],
  'status': ?_$DonationStatusEnumMap[instance.status],
  'transactionDate': ?instance.transactionDate?.toIso8601String(),
  'trackingCode': ?instance.trackingCode,
  'reviewedAt': ?instance.reviewedAt?.toIso8601String(),
  'reviewedBy': ?instance.reviewedBy?.toJson(),
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
};

const _$DonationTypeEnumMap = {
  DonationType.number1: 1,
  DonationType.number2: 2,
};

const _$DonationCurrencyEnumMap = {DonationCurrency.number1: 1};

const _$DonationStatusEnumMap = {
  DonationStatus.number1: 1,
  DonationStatus.number2: 2,
  DonationStatus.number3: 3,
};
