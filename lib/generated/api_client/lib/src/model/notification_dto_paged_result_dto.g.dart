// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_dto_paged_result_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$NotificationDtoPagedResultDtoCWProxy {
  NotificationDtoPagedResultDto items(List<NotificationDto>? items);

  NotificationDtoPagedResultDto totalCount(int? totalCount);

  NotificationDtoPagedResultDto page(int? page);

  NotificationDtoPagedResultDto pageSize(int? pageSize);

  NotificationDtoPagedResultDto totalPages(int? totalPages);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `NotificationDtoPagedResultDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// NotificationDtoPagedResultDto(...).copyWith(id: 12, name: "My name")
  /// ````
  NotificationDtoPagedResultDto call({
    List<NotificationDto>? items,
    int? totalCount,
    int? page,
    int? pageSize,
    int? totalPages,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfNotificationDtoPagedResultDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfNotificationDtoPagedResultDto.copyWith.fieldName(...)`
class _$NotificationDtoPagedResultDtoCWProxyImpl
    implements _$NotificationDtoPagedResultDtoCWProxy {
  const _$NotificationDtoPagedResultDtoCWProxyImpl(this._value);

  final NotificationDtoPagedResultDto _value;

  @override
  NotificationDtoPagedResultDto items(List<NotificationDto>? items) =>
      this(items: items);

  @override
  NotificationDtoPagedResultDto totalCount(int? totalCount) =>
      this(totalCount: totalCount);

  @override
  NotificationDtoPagedResultDto page(int? page) => this(page: page);

  @override
  NotificationDtoPagedResultDto pageSize(int? pageSize) =>
      this(pageSize: pageSize);

  @override
  NotificationDtoPagedResultDto totalPages(int? totalPages) =>
      this(totalPages: totalPages);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `NotificationDtoPagedResultDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// NotificationDtoPagedResultDto(...).copyWith(id: 12, name: "My name")
  /// ````
  NotificationDtoPagedResultDto call({
    Object? items = const $CopyWithPlaceholder(),
    Object? totalCount = const $CopyWithPlaceholder(),
    Object? page = const $CopyWithPlaceholder(),
    Object? pageSize = const $CopyWithPlaceholder(),
    Object? totalPages = const $CopyWithPlaceholder(),
  }) {
    return NotificationDtoPagedResultDto(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<NotificationDto>?,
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

extension $NotificationDtoPagedResultDtoCopyWith
    on NotificationDtoPagedResultDto {
  /// Returns a callable class that can be used as follows: `instanceOfNotificationDtoPagedResultDto.copyWith(...)` or like so:`instanceOfNotificationDtoPagedResultDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$NotificationDtoPagedResultDtoCWProxy get copyWith =>
      _$NotificationDtoPagedResultDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationDtoPagedResultDto _$NotificationDtoPagedResultDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('NotificationDtoPagedResultDto', json, ($checkedConvert) {
  final val = NotificationDtoPagedResultDto(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>?)
          ?.map((e) => NotificationDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    totalCount: $checkedConvert('totalCount', (v) => (v as num?)?.toInt()),
    page: $checkedConvert('page', (v) => (v as num?)?.toInt()),
    pageSize: $checkedConvert('pageSize', (v) => (v as num?)?.toInt()),
    totalPages: $checkedConvert('totalPages', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$NotificationDtoPagedResultDtoToJson(
  NotificationDtoPagedResultDto instance,
) => <String, dynamic>{
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
  'totalCount': ?instance.totalCount,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'totalPages': ?instance.totalPages,
};
