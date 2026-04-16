// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation_list_item_dto_paged_result_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DonationListItemDtoPagedResultDtoCWProxy {
  DonationListItemDtoPagedResultDto items(List<DonationListItemDto>? items);

  DonationListItemDtoPagedResultDto totalCount(int? totalCount);

  DonationListItemDtoPagedResultDto page(int? page);

  DonationListItemDtoPagedResultDto pageSize(int? pageSize);

  DonationListItemDtoPagedResultDto totalPages(int? totalPages);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationListItemDtoPagedResultDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationListItemDtoPagedResultDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationListItemDtoPagedResultDto call({
    List<DonationListItemDto>? items,
    int? totalCount,
    int? page,
    int? pageSize,
    int? totalPages,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDonationListItemDtoPagedResultDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDonationListItemDtoPagedResultDto.copyWith.fieldName(...)`
class _$DonationListItemDtoPagedResultDtoCWProxyImpl
    implements _$DonationListItemDtoPagedResultDtoCWProxy {
  const _$DonationListItemDtoPagedResultDtoCWProxyImpl(this._value);

  final DonationListItemDtoPagedResultDto _value;

  @override
  DonationListItemDtoPagedResultDto items(List<DonationListItemDto>? items) =>
      this(items: items);

  @override
  DonationListItemDtoPagedResultDto totalCount(int? totalCount) =>
      this(totalCount: totalCount);

  @override
  DonationListItemDtoPagedResultDto page(int? page) => this(page: page);

  @override
  DonationListItemDtoPagedResultDto pageSize(int? pageSize) =>
      this(pageSize: pageSize);

  @override
  DonationListItemDtoPagedResultDto totalPages(int? totalPages) =>
      this(totalPages: totalPages);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationListItemDtoPagedResultDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationListItemDtoPagedResultDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationListItemDtoPagedResultDto call({
    Object? items = const $CopyWithPlaceholder(),
    Object? totalCount = const $CopyWithPlaceholder(),
    Object? page = const $CopyWithPlaceholder(),
    Object? pageSize = const $CopyWithPlaceholder(),
    Object? totalPages = const $CopyWithPlaceholder(),
  }) {
    return DonationListItemDtoPagedResultDto(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<DonationListItemDto>?,
      totalCount: totalCount == const $CopyWithPlaceholder()
          ? _value.totalCount
          // ignore: cast_nullable_to_non_nullable
          : totalCount as int?,
      page: page == const $CopyWithPlaceholder()
          ? _value.page
          // ignore: cast_nullable_to_non_nullable
          : page as int?,
      pageSize: pageSize == const $CopyWithPlaceholder()
          ? _value.pageSize
          // ignore: cast_nullable_to_non_nullable
          : pageSize as int?,
      totalPages: totalPages == const $CopyWithPlaceholder()
          ? _value.totalPages
          // ignore: cast_nullable_to_non_nullable
          : totalPages as int?,
    );
  }
}

extension $DonationListItemDtoPagedResultDtoCopyWith
    on DonationListItemDtoPagedResultDto {
  /// Returns a callable class that can be used as follows: `instanceOfDonationListItemDtoPagedResultDto.copyWith(...)` or like so:`instanceOfDonationListItemDtoPagedResultDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DonationListItemDtoPagedResultDtoCWProxy get copyWith =>
      _$DonationListItemDtoPagedResultDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonationListItemDtoPagedResultDto _$DonationListItemDtoPagedResultDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DonationListItemDtoPagedResultDto', json, (
  $checkedConvert,
) {
  final val = DonationListItemDtoPagedResultDto(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>?)
          ?.map((e) => DonationListItemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    totalCount: $checkedConvert('totalCount', (v) => (v as num?)?.toInt()),
    page: $checkedConvert('page', (v) => (v as num?)?.toInt()),
    pageSize: $checkedConvert('pageSize', (v) => (v as num?)?.toInt()),
    totalPages: $checkedConvert('totalPages', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$DonationListItemDtoPagedResultDtoToJson(
  DonationListItemDtoPagedResultDto instance,
) => <String, dynamic>{
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
  'totalCount': ?instance.totalCount,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'totalPages': ?instance.totalPages,
};
