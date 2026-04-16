// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_response_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$HealthResponseDtoCWProxy {
  HealthResponseDto status(String? status);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `HealthResponseDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// HealthResponseDto(...).copyWith(id: 12, name: "My name")
  /// ````
  HealthResponseDto call({String? status});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfHealthResponseDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfHealthResponseDto.copyWith.fieldName(...)`
class _$HealthResponseDtoCWProxyImpl implements _$HealthResponseDtoCWProxy {
  const _$HealthResponseDtoCWProxyImpl(this._value);

  final HealthResponseDto _value;

  @override
  HealthResponseDto status(String? status) => this(status: status);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `HealthResponseDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// HealthResponseDto(...).copyWith(id: 12, name: "My name")
  /// ````
  HealthResponseDto call({Object? status = const $CopyWithPlaceholder()}) {
    return HealthResponseDto(
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as String?,
    );
  }
}

extension $HealthResponseDtoCopyWith on HealthResponseDto {
  /// Returns a callable class that can be used as follows: `instanceOfHealthResponseDto.copyWith(...)` or like so:`instanceOfHealthResponseDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$HealthResponseDtoCWProxy get copyWith =>
      _$HealthResponseDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthResponseDto _$HealthResponseDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('HealthResponseDto', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['status']);
      final val = HealthResponseDto(
        status: $checkedConvert('status', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$HealthResponseDtoToJson(HealthResponseDto instance) =>
    <String, dynamic>{'status': instance.status};
