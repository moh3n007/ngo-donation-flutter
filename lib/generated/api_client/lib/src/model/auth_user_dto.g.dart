// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AuthUserDtoCWProxy {
  AuthUserDto id(int? id);

  AuthUserDto fullName(String? fullName);

  AuthUserDto email(String? email);

  AuthUserDto roles(List<String>? roles);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AuthUserDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AuthUserDto(...).copyWith(id: 12, name: "My name")
  /// ````
  AuthUserDto call({
    int? id,
    String? fullName,
    String? email,
    List<String>? roles,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAuthUserDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAuthUserDto.copyWith.fieldName(...)`
class _$AuthUserDtoCWProxyImpl implements _$AuthUserDtoCWProxy {
  const _$AuthUserDtoCWProxyImpl(this._value);

  final AuthUserDto _value;

  @override
  AuthUserDto id(int? id) => this(id: id);

  @override
  AuthUserDto fullName(String? fullName) => this(fullName: fullName);

  @override
  AuthUserDto email(String? email) => this(email: email);

  @override
  AuthUserDto roles(List<String>? roles) => this(roles: roles);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AuthUserDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AuthUserDto(...).copyWith(id: 12, name: "My name")
  /// ````
  AuthUserDto call({
    Object? id = const $CopyWithPlaceholder(),
    Object? fullName = const $CopyWithPlaceholder(),
    Object? email = const $CopyWithPlaceholder(),
    Object? roles = const $CopyWithPlaceholder(),
  }) {
    return AuthUserDto(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      fullName: fullName == const $CopyWithPlaceholder()
          ? _value.fullName
          // ignore: cast_nullable_to_non_nullable
          : fullName as String?,
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String?,
      roles: roles == const $CopyWithPlaceholder()
          ? _value.roles
          // ignore: cast_nullable_to_non_nullable
          : roles as List<String>?,
    );
  }
}

extension $AuthUserDtoCopyWith on AuthUserDto {
  /// Returns a callable class that can be used as follows: `instanceOfAuthUserDto.copyWith(...)` or like so:`instanceOfAuthUserDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AuthUserDtoCWProxy get copyWith => _$AuthUserDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthUserDto _$AuthUserDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AuthUserDto', json, ($checkedConvert) {
      final val = AuthUserDto(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        fullName: $checkedConvert('fullName', (v) => v as String?),
        email: $checkedConvert('email', (v) => v as String?),
        roles: $checkedConvert(
          'roles',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AuthUserDtoToJson(AuthUserDto instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'fullName': ?instance.fullName,
      'email': ?instance.email,
      'roles': ?instance.roles,
    };
