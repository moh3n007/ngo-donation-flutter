// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_item_public_dto_paged_result_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$InventoryItemPublicDtoPagedResultDtoCWProxy {
  InventoryItemPublicDtoPagedResultDto items(
    List<InventoryItemPublicDto>? items,
  );

  InventoryItemPublicDtoPagedResultDto totalCount(int? totalCount);

  InventoryItemPublicDtoPagedResultDto page(int? page);

  InventoryItemPublicDtoPagedResultDto pageSize(int? pageSize);

  InventoryItemPublicDtoPagedResultDto totalPages(int? totalPages);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `InventoryItemPublicDtoPagedResultDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// InventoryItemPublicDtoPagedResultDto(...).copyWith(id: 12, name: "My name")
  /// ````
  InventoryItemPublicDtoPagedResultDto call({
    List<InventoryItemPublicDto>? items,
    int? totalCount,
    int? page,
    int? pageSize,
    int? totalPages,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfInventoryItemPublicDtoPagedResultDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfInventoryItemPublicDtoPagedResultDto.copyWith.fieldName(...)`
class _$InventoryItemPublicDtoPagedResultDtoCWProxyImpl
    implements _$InventoryItemPublicDtoPagedResultDtoCWProxy {
  const _$InventoryItemPublicDtoPagedResultDtoCWProxyImpl(this._value);

  final InventoryItemPublicDtoPagedResultDto _value;

  @override
  InventoryItemPublicDtoPagedResultDto items(
    List<InventoryItemPublicDto>? items,
  ) => this(items: items);

  @override
  InventoryItemPublicDtoPagedResultDto totalCount(int? totalCount) =>
      this(totalCount: totalCount);

  @override
  InventoryItemPublicDtoPagedResultDto page(int? page) => this(page: page);

  @override
  InventoryItemPublicDtoPagedResultDto pageSize(int? pageSize) =>
      this(pageSize: pageSize);

  @override
  InventoryItemPublicDtoPagedResultDto totalPages(int? totalPages) =>
      this(totalPages: totalPages);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `InventoryItemPublicDtoPagedResultDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// InventoryItemPublicDtoPagedResultDto(...).copyWith(id: 12, name: "My name")
  /// ````
  InventoryItemPublicDtoPagedResultDto call({
    Object? items = const $CopyWithPlaceholder(),
    Object? totalCount = const $CopyWithPlaceholder(),
    Object? page = const $CopyWithPlaceholder(),
    Object? pageSize = const $CopyWithPlaceholder(),
    Object? totalPages = const $CopyWithPlaceholder(),
  }) {
    return InventoryItemPublicDtoPagedResultDto(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<InventoryItemPublicDto>?,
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

extension $InventoryItemPublicDtoPagedResultDtoCopyWith
    on InventoryItemPublicDtoPagedResultDto {
  /// Returns a callable class that can be used as follows: `instanceOfInventoryItemPublicDtoPagedResultDto.copyWith(...)` or like so:`instanceOfInventoryItemPublicDtoPagedResultDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$InventoryItemPublicDtoPagedResultDtoCWProxy get copyWith =>
      _$InventoryItemPublicDtoPagedResultDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryItemPublicDtoPagedResultDto
_$InventoryItemPublicDtoPagedResultDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('InventoryItemPublicDtoPagedResultDto', json, (
      $checkedConvert,
    ) {
      final val = InventoryItemPublicDtoPagedResultDto(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) =>
                    InventoryItemPublicDto.fromJson(e as Map<String, dynamic>),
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

Map<String, dynamic> _$InventoryItemPublicDtoPagedResultDtoToJson(
  InventoryItemPublicDtoPagedResultDto instance,
) => <String, dynamic>{
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
  'totalCount': ?instance.totalCount,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'totalPages': ?instance.totalPages,
};
