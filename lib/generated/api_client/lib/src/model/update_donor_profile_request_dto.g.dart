// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_donor_profile_request_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UpdateDonorProfileRequestDtoCWProxy {
  UpdateDonorProfileRequestDto phoneNumber(String? phoneNumber);

  UpdateDonorProfileRequestDto address(String? address);

  UpdateDonorProfileRequestDto city(String? city);

  UpdateDonorProfileRequestDto country(String? country);

  UpdateDonorProfileRequestDto organizationName(String? organizationName);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UpdateDonorProfileRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UpdateDonorProfileRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  UpdateDonorProfileRequestDto call({
    String? phoneNumber,
    String? address,
    String? city,
    String? country,
    String? organizationName,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfUpdateDonorProfileRequestDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfUpdateDonorProfileRequestDto.copyWith.fieldName(...)`
class _$UpdateDonorProfileRequestDtoCWProxyImpl
    implements _$UpdateDonorProfileRequestDtoCWProxy {
  const _$UpdateDonorProfileRequestDtoCWProxyImpl(this._value);

  final UpdateDonorProfileRequestDto _value;

  @override
  UpdateDonorProfileRequestDto phoneNumber(String? phoneNumber) =>
      this(phoneNumber: phoneNumber);

  @override
  UpdateDonorProfileRequestDto address(String? address) =>
      this(address: address);

  @override
  UpdateDonorProfileRequestDto city(String? city) => this(city: city);

  @override
  UpdateDonorProfileRequestDto country(String? country) =>
      this(country: country);

  @override
  UpdateDonorProfileRequestDto organizationName(String? organizationName) =>
      this(organizationName: organizationName);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UpdateDonorProfileRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UpdateDonorProfileRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  UpdateDonorProfileRequestDto call({
    Object? phoneNumber = const $CopyWithPlaceholder(),
    Object? address = const $CopyWithPlaceholder(),
    Object? city = const $CopyWithPlaceholder(),
    Object? country = const $CopyWithPlaceholder(),
    Object? organizationName = const $CopyWithPlaceholder(),
  }) {
    return UpdateDonorProfileRequestDto(
      phoneNumber: phoneNumber == const $CopyWithPlaceholder()
          ? _value.phoneNumber
          // ignore: cast_nullable_to_non_nullable
          : phoneNumber as String?,
      address: address == const $CopyWithPlaceholder()
          ? _value.address
          // ignore: cast_nullable_to_non_nullable
          : address as String?,
      city: city == const $CopyWithPlaceholder()
          ? _value.city
          // ignore: cast_nullable_to_non_nullable
          : city as String?,
      country: country == const $CopyWithPlaceholder()
          ? _value.country
          // ignore: cast_nullable_to_non_nullable
          : country as String?,
      organizationName: organizationName == const $CopyWithPlaceholder()
          ? _value.organizationName
          // ignore: cast_nullable_to_non_nullable
          : organizationName as String?,
    );
  }
}

extension $UpdateDonorProfileRequestDtoCopyWith
    on UpdateDonorProfileRequestDto {
  /// Returns a callable class that can be used as follows: `instanceOfUpdateDonorProfileRequestDto.copyWith(...)` or like so:`instanceOfUpdateDonorProfileRequestDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UpdateDonorProfileRequestDtoCWProxy get copyWith =>
      _$UpdateDonorProfileRequestDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateDonorProfileRequestDto _$UpdateDonorProfileRequestDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('UpdateDonorProfileRequestDto', json, ($checkedConvert) {
  final val = UpdateDonorProfileRequestDto(
    phoneNumber: $checkedConvert('phoneNumber', (v) => v as String?),
    address: $checkedConvert('address', (v) => v as String?),
    city: $checkedConvert('city', (v) => v as String?),
    country: $checkedConvert('country', (v) => v as String?),
    organizationName: $checkedConvert('organizationName', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$UpdateDonorProfileRequestDtoToJson(
  UpdateDonorProfileRequestDto instance,
) => <String, dynamic>{
  'phoneNumber': ?instance.phoneNumber,
  'address': ?instance.address,
  'city': ?instance.city,
  'country': ?instance.country,
  'organizationName': ?instance.organizationName,
};
