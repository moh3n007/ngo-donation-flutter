// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$RegisterRequestDtoCWProxy {
  RegisterRequestDto fullName(String fullName);

  RegisterRequestDto email(String email);

  RegisterRequestDto password(String password);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `RegisterRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// RegisterRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  RegisterRequestDto call({String fullName, String email, String password});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfRegisterRequestDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfRegisterRequestDto.copyWith.fieldName(...)`
class _$RegisterRequestDtoCWProxyImpl implements _$RegisterRequestDtoCWProxy {
  const _$RegisterRequestDtoCWProxyImpl(this._value);

  final RegisterRequestDto _value;

  @override
  RegisterRequestDto fullName(String fullName) => this(fullName: fullName);

  @override
  RegisterRequestDto email(String email) => this(email: email);

  @override
  RegisterRequestDto password(String password) => this(password: password);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `RegisterRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// RegisterRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  RegisterRequestDto call({
    Object? fullName = const $CopyWithPlaceholder(),
    Object? email = const $CopyWithPlaceholder(),
    Object? password = const $CopyWithPlaceholder(),
  }) {
    return RegisterRequestDto(
      fullName: fullName == const $CopyWithPlaceholder()
          ? _value.fullName
          // ignore: cast_nullable_to_non_nullable
          : fullName as String,
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String,
      password: password == const $CopyWithPlaceholder()
          ? _value.password
          // ignore: cast_nullable_to_non_nullable
          : password as String,
    );
  }
}

extension $RegisterRequestDtoCopyWith on RegisterRequestDto {
  /// Returns a callable class that can be used as follows: `instanceOfRegisterRequestDto.copyWith(...)` or like so:`instanceOfRegisterRequestDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$RegisterRequestDtoCWProxy get copyWith =>
      _$RegisterRequestDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterRequestDto _$RegisterRequestDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RegisterRequestDto', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['fullName', 'email', 'password']);
      final val = RegisterRequestDto(
        fullName: $checkedConvert('fullName', (v) => v as String),
        email: $checkedConvert('email', (v) => v as String),
        password: $checkedConvert('password', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$RegisterRequestDtoToJson(RegisterRequestDto instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'email': instance.email,
      'password': instance.password,
    };
