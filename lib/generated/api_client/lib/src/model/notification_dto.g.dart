// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$NotificationDtoCWProxy {
  NotificationDto id(int? id);

  NotificationDto type(NotificationType? type);

  NotificationDto messageType(NotificationMessageType? messageType);

  NotificationDto data(String? data);

  NotificationDto isRead(bool? isRead);

  NotificationDto createdAt(DateTime? createdAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `NotificationDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// NotificationDto(...).copyWith(id: 12, name: "My name")
  /// ````
  NotificationDto call({
    int? id,
    NotificationType? type,
    NotificationMessageType? messageType,
    String? data,
    bool? isRead,
    DateTime? createdAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfNotificationDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfNotificationDto.copyWith.fieldName(...)`
class _$NotificationDtoCWProxyImpl implements _$NotificationDtoCWProxy {
  const _$NotificationDtoCWProxyImpl(this._value);

  final NotificationDto _value;

  @override
  NotificationDto id(int? id) => this(id: id);

  @override
  NotificationDto type(NotificationType? type) => this(type: type);

  @override
  NotificationDto messageType(NotificationMessageType? messageType) =>
      this(messageType: messageType);

  @override
  NotificationDto data(String? data) => this(data: data);

  @override
  NotificationDto isRead(bool? isRead) => this(isRead: isRead);

  @override
  NotificationDto createdAt(DateTime? createdAt) => this(createdAt: createdAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `NotificationDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// NotificationDto(...).copyWith(id: 12, name: "My name")
  /// ````
  NotificationDto call({
    Object? id = const $CopyWithPlaceholder(),
    Object? type = const $CopyWithPlaceholder(),
    Object? messageType = const $CopyWithPlaceholder(),
    Object? data = const $CopyWithPlaceholder(),
    Object? isRead = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return NotificationDto(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      type: type == const $CopyWithPlaceholder()
          ? _value.type
          // ignore: cast_nullable_to_non_nullable
          : type as NotificationType?,
      messageType: messageType == const $CopyWithPlaceholder()
          ? _value.messageType
          // ignore: cast_nullable_to_non_nullable
          : messageType as NotificationMessageType?,
      data: data == const $CopyWithPlaceholder()
          ? _value.data
          // ignore: cast_nullable_to_non_nullable
          : data as String?,
      isRead: isRead == const $CopyWithPlaceholder()
          ? _value.isRead
          // ignore: cast_nullable_to_non_nullable
          : isRead as bool?,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime?,
    );
  }
}

extension $NotificationDtoCopyWith on NotificationDto {
  /// Returns a callable class that can be used as follows: `instanceOfNotificationDto.copyWith(...)` or like so:`instanceOfNotificationDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$NotificationDtoCWProxy get copyWith => _$NotificationDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationDto _$NotificationDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('NotificationDto', json, ($checkedConvert) {
      final val = NotificationDto(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        type: $checkedConvert(
          'type',
          (v) => $enumDecodeNullable(_$NotificationTypeEnumMap, v),
        ),
        messageType: $checkedConvert(
          'messageType',
          (v) => $enumDecodeNullable(_$NotificationMessageTypeEnumMap, v),
        ),
        data: $checkedConvert('data', (v) => v as String?),
        isRead: $checkedConvert('isRead', (v) => v as bool?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$NotificationDtoToJson(NotificationDto instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'type': ?_$NotificationTypeEnumMap[instance.type],
      'messageType': ?_$NotificationMessageTypeEnumMap[instance.messageType],
      'data': ?instance.data,
      'isRead': ?instance.isRead,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$NotificationTypeEnumMap = {
  NotificationType.number1: 1,
  NotificationType.number2: 2,
  NotificationType.number3: 3,
  NotificationType.number4: 4,
};

const _$NotificationMessageTypeEnumMap = {
  NotificationMessageType.number1: 1,
  NotificationMessageType.number2: 2,
  NotificationMessageType.number3: 3,
  NotificationMessageType.number4: 4,
  NotificationMessageType.number10: 10,
  NotificationMessageType.number11: 11,
  NotificationMessageType.number12: 12,
  NotificationMessageType.number20: 20,
  NotificationMessageType.number21: 21,
  NotificationMessageType.number22: 22,
  NotificationMessageType.number23: 23,
  NotificationMessageType.number30: 30,
};
