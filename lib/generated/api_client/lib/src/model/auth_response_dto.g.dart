// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AuthResponseDtoCWProxy {
  AuthResponseDto accessToken(String? accessToken);

  AuthResponseDto expiresAtUtc(DateTime? expiresAtUtc);

  AuthResponseDto refreshToken(String? refreshToken);

  AuthResponseDto refreshTokenExpiresAtUtc(DateTime? refreshTokenExpiresAtUtc);

  AuthResponseDto user(AuthUserDto? user);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AuthResponseDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AuthResponseDto(...).copyWith(id: 12, name: "My name")
  /// ````
  AuthResponseDto call({
    String? accessToken,
    DateTime? expiresAtUtc,
    String? refreshToken,
    DateTime? refreshTokenExpiresAtUtc,
    AuthUserDto? user,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAuthResponseDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAuthResponseDto.copyWith.fieldName(...)`
class _$AuthResponseDtoCWProxyImpl implements _$AuthResponseDtoCWProxy {
  const _$AuthResponseDtoCWProxyImpl(this._value);

  final AuthResponseDto _value;

  @override
  AuthResponseDto accessToken(String? accessToken) =>
      this(accessToken: accessToken);

  @override
  AuthResponseDto expiresAtUtc(DateTime? expiresAtUtc) =>
      this(expiresAtUtc: expiresAtUtc);

  @override
  AuthResponseDto refreshToken(String? refreshToken) =>
      this(refreshToken: refreshToken);

  @override
  AuthResponseDto refreshTokenExpiresAtUtc(
    DateTime? refreshTokenExpiresAtUtc,
  ) => this(refreshTokenExpiresAtUtc: refreshTokenExpiresAtUtc);

  @override
  AuthResponseDto user(AuthUserDto? user) => this(user: user);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AuthResponseDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AuthResponseDto(...).copyWith(id: 12, name: "My name")
  /// ````
  AuthResponseDto call({
    Object? accessToken = const $CopyWithPlaceholder(),
    Object? expiresAtUtc = const $CopyWithPlaceholder(),
    Object? refreshToken = const $CopyWithPlaceholder(),
    Object? refreshTokenExpiresAtUtc = const $CopyWithPlaceholder(),
    Object? user = const $CopyWithPlaceholder(),
  }) {
    return AuthResponseDto(
      accessToken: accessToken == const $CopyWithPlaceholder()
          ? _value.accessToken
          // ignore: cast_nullable_to_non_nullable
          : accessToken as String?,
      expiresAtUtc: expiresAtUtc == const $CopyWithPlaceholder()
          ? _value.expiresAtUtc
          // ignore: cast_nullable_to_non_nullable
          : expiresAtUtc as DateTime?,
      refreshToken: refreshToken == const $CopyWithPlaceholder()
          ? _value.refreshToken
          // ignore: cast_nullable_to_non_nullable
          : refreshToken as String?,
      refreshTokenExpiresAtUtc:
          refreshTokenExpiresAtUtc == const $CopyWithPlaceholder()
          ? _value.refreshTokenExpiresAtUtc
          // ignore: cast_nullable_to_non_nullable
          : refreshTokenExpiresAtUtc as DateTime?,
      user: user == const $CopyWithPlaceholder()
          ? _value.user
          // ignore: cast_nullable_to_non_nullable
          : user as AuthUserDto?,
    );
  }
}

extension $AuthResponseDtoCopyWith on AuthResponseDto {
  /// Returns a callable class that can be used as follows: `instanceOfAuthResponseDto.copyWith(...)` or like so:`instanceOfAuthResponseDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AuthResponseDtoCWProxy get copyWith => _$AuthResponseDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthResponseDto _$AuthResponseDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AuthResponseDto', json, ($checkedConvert) {
      final val = AuthResponseDto(
        accessToken: $checkedConvert('accessToken', (v) => v as String?),
        expiresAtUtc: $checkedConvert(
          'expiresAtUtc',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        refreshToken: $checkedConvert('refreshToken', (v) => v as String?),
        refreshTokenExpiresAtUtc: $checkedConvert(
          'refreshTokenExpiresAtUtc',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        user: $checkedConvert(
          'user',
          (v) => v == null
              ? null
              : AuthUserDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AuthResponseDtoToJson(AuthResponseDto instance) =>
    <String, dynamic>{
      'accessToken': ?instance.accessToken,
      'expiresAtUtc': ?instance.expiresAtUtc?.toIso8601String(),
      'refreshToken': ?instance.refreshToken,
      'refreshTokenExpiresAtUtc': ?instance.refreshTokenExpiresAtUtc
          ?.toIso8601String(),
      'user': ?instance.user?.toJson(),
    };
