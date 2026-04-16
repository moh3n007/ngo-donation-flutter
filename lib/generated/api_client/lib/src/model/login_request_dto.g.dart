// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_request_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$LoginRequestDtoCWProxy {
  LoginRequestDto email(String email);

  LoginRequestDto password(String password);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `LoginRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// LoginRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  LoginRequestDto call({String email, String password});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfLoginRequestDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfLoginRequestDto.copyWith.fieldName(...)`
class _$LoginRequestDtoCWProxyImpl implements _$LoginRequestDtoCWProxy {
  const _$LoginRequestDtoCWProxyImpl(this._value);

  final LoginRequestDto _value;

  @override
  LoginRequestDto email(String email) => this(email: email);

  @override
  LoginRequestDto password(String password) => this(password: password);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `LoginRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// LoginRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  LoginRequestDto call({
    Object? email = const $CopyWithPlaceholder(),
    Object? password = const $CopyWithPlaceholder(),
  }) {
    return LoginRequestDto(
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

extension $LoginRequestDtoCopyWith on LoginRequestDto {
  /// Returns a callable class that can be used as follows: `instanceOfLoginRequestDto.copyWith(...)` or like so:`instanceOfLoginRequestDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$LoginRequestDtoCWProxy get copyWith => _$LoginRequestDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginRequestDto _$LoginRequestDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('LoginRequestDto', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['email', 'password']);
      final val = LoginRequestDto(
        email: $checkedConvert('email', (v) => v as String),
        password: $checkedConvert('password', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$LoginRequestDtoToJson(LoginRequestDto instance) =>
    <String, dynamic>{'email': instance.email, 'password': instance.password};
