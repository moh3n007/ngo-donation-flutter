// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aid_request_donor_list_item_dto_paged_result_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AidRequestDonorListItemDtoPagedResultDtoCWProxy {
  AidRequestDonorListItemDtoPagedResultDto items(
    List<AidRequestDonorListItemDto>? items,
  );

  AidRequestDonorListItemDtoPagedResultDto totalCount(int? totalCount);

  AidRequestDonorListItemDtoPagedResultDto page(int? page);

  AidRequestDonorListItemDtoPagedResultDto pageSize(int? pageSize);

  AidRequestDonorListItemDtoPagedResultDto totalPages(int? totalPages);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AidRequestDonorListItemDtoPagedResultDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AidRequestDonorListItemDtoPagedResultDto(...).copyWith(id: 12, name: "My name")
  /// ````
  AidRequestDonorListItemDtoPagedResultDto call({
    List<AidRequestDonorListItemDto>? items,
    int? totalCount,
    int? page,
    int? pageSize,
    int? totalPages,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAidRequestDonorListItemDtoPagedResultDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAidRequestDonorListItemDtoPagedResultDto.copyWith.fieldName(...)`
class _$AidRequestDonorListItemDtoPagedResultDtoCWProxyImpl
    implements _$AidRequestDonorListItemDtoPagedResultDtoCWProxy {
  const _$AidRequestDonorListItemDtoPagedResultDtoCWProxyImpl(this._value);

  final AidRequestDonorListItemDtoPagedResultDto _value;

  @override
  AidRequestDonorListItemDtoPagedResultDto items(
    List<AidRequestDonorListItemDto>? items,
  ) => this(items: items);

  @override
  AidRequestDonorListItemDtoPagedResultDto totalCount(int? totalCount) =>
      this(totalCount: totalCount);

  @override
  AidRequestDonorListItemDtoPagedResultDto page(int? page) => this(page: page);

  @override
  AidRequestDonorListItemDtoPagedResultDto pageSize(int? pageSize) =>
      this(pageSize: pageSize);

  @override
  AidRequestDonorListItemDtoPagedResultDto totalPages(int? totalPages) =>
      this(totalPages: totalPages);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AidRequestDonorListItemDtoPagedResultDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AidRequestDonorListItemDtoPagedResultDto(...).copyWith(id: 12, name: "My name")
  /// ````
  AidRequestDonorListItemDtoPagedResultDto call({
    Object? items = const $CopyWithPlaceholder(),
    Object? totalCount = const $CopyWithPlaceholder(),
    Object? page = const $CopyWithPlaceholder(),
    Object? pageSize = const $CopyWithPlaceholder(),
    Object? totalPages = const $CopyWithPlaceholder(),
  }) {
    return AidRequestDonorListItemDtoPagedResultDto(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AidRequestDonorListItemDto>?,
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

extension $AidRequestDonorListItemDtoPagedResultDtoCopyWith
    on AidRequestDonorListItemDtoPagedResultDto {
  /// Returns a callable class that can be used as follows: `instanceOfAidRequestDonorListItemDtoPagedResultDto.copyWith(...)` or like so:`instanceOfAidRequestDonorListItemDtoPagedResultDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AidRequestDonorListItemDtoPagedResultDtoCWProxy get copyWith =>
      _$AidRequestDonorListItemDtoPagedResultDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AidRequestDonorListItemDtoPagedResultDto
_$AidRequestDonorListItemDtoPagedResultDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AidRequestDonorListItemDtoPagedResultDto', json, (
      $checkedConvert,
    ) {
      final val = AidRequestDonorListItemDtoPagedResultDto(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) => AidRequestDonorListItemDto.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
        totalCount: $checkedConvert('totalCount', (v) => (v as num?)?.toInt()),
        page: $checkedConvert('page', (v) => (v as num?)?.toInt()),
        pageSize: $checkedConvert('pageSize', (v) => (v as num?)?.toInt()),
        totalPages: $checkedConvert('totalPages', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$AidRequestDonorListItemDtoPagedResultDtoToJson(
  AidRequestDonorListItemDtoPagedResultDto instance,
) => <String, dynamic>{
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
  'totalCount': ?instance.totalCount,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'totalPages': ?instance.totalPages,
};
