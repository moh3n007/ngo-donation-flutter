// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_get200_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$HealthGet200ResponseCWProxy {
  HealthGet200Response status(String? status);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `HealthGet200Response(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// HealthGet200Response(...).copyWith(id: 12, name: "My name")
  /// ````
  HealthGet200Response call({String? status});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfHealthGet200Response.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfHealthGet200Response.copyWith.fieldName(...)`
class _$HealthGet200ResponseCWProxyImpl
    implements _$HealthGet200ResponseCWProxy {
  const _$HealthGet200ResponseCWProxyImpl(this._value);

  final HealthGet200Response _value;

  @override
  HealthGet200Response status(String? status) => this(status: status);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `HealthGet200Response(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// HealthGet200Response(...).copyWith(id: 12, name: "My name")
  /// ````
  HealthGet200Response call({Object? status = const $CopyWithPlaceholder()}) {
    return HealthGet200Response(
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as String?,
    );
  }
}

extension $HealthGet200ResponseCopyWith on HealthGet200Response {
  /// Returns a callable class that can be used as follows: `instanceOfHealthGet200Response.copyWith(...)` or like so:`instanceOfHealthGet200Response.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$HealthGet200ResponseCWProxy get copyWith =>
      _$HealthGet200ResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthGet200Response _$HealthGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('HealthGet200Response', json, ($checkedConvert) {
  final val = HealthGet200Response(
    status: $checkedConvert('status', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$HealthGet200ResponseToJson(
  HealthGet200Response instance,
) => <String, dynamic>{'status': ?instance.status};
