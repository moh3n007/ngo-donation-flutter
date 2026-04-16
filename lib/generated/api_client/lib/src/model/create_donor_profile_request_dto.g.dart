// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_donor_profile_request_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CreateDonorProfileRequestDtoCWProxy {
  CreateDonorProfileRequestDto donorType(DonorType donorType);

  CreateDonorProfileRequestDto phoneNumber(String phoneNumber);

  CreateDonorProfileRequestDto address(String? address);

  CreateDonorProfileRequestDto city(String? city);

  CreateDonorProfileRequestDto country(String? country);

  CreateDonorProfileRequestDto organizationName(String? organizationName);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CreateDonorProfileRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CreateDonorProfileRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  CreateDonorProfileRequestDto call({
    DonorType donorType,
    String phoneNumber,
    String? address,
    String? city,
    String? country,
    String? organizationName,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfCreateDonorProfileRequestDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfCreateDonorProfileRequestDto.copyWith.fieldName(...)`
class _$CreateDonorProfileRequestDtoCWProxyImpl
    implements _$CreateDonorProfileRequestDtoCWProxy {
  const _$CreateDonorProfileRequestDtoCWProxyImpl(this._value);

  final CreateDonorProfileRequestDto _value;

  @override
  CreateDonorProfileRequestDto donorType(DonorType donorType) =>
      this(donorType: donorType);

  @override
  CreateDonorProfileRequestDto phoneNumber(String phoneNumber) =>
      this(phoneNumber: phoneNumber);

  @override
  CreateDonorProfileRequestDto address(String? address) =>
      this(address: address);

  @override
  CreateDonorProfileRequestDto city(String? city) => this(city: city);

  @override
  CreateDonorProfileRequestDto country(String? country) =>
      this(country: country);

  @override
  CreateDonorProfileRequestDto organizationName(String? organizationName) =>
      this(organizationName: organizationName);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CreateDonorProfileRequestDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CreateDonorProfileRequestDto(...).copyWith(id: 12, name: "My name")
  /// ````
  CreateDonorProfileRequestDto call({
    Object? donorType = const $CopyWithPlaceholder(),
    Object? phoneNumber = const $CopyWithPlaceholder(),
    Object? address = const $CopyWithPlaceholder(),
    Object? city = const $CopyWithPlaceholder(),
    Object? country = const $CopyWithPlaceholder(),
    Object? organizationName = const $CopyWithPlaceholder(),
  }) {
    return CreateDonorProfileRequestDto(
      donorType: donorType == const $CopyWithPlaceholder()
          ? _value.donorType
          // ignore: cast_nullable_to_non_nullable
          : donorType as DonorType,
      phoneNumber: phoneNumber == const $CopyWithPlaceholder()
          ? _value.phoneNumber
          // ignore: cast_nullable_to_non_nullable
          : phoneNumber as String,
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

extension $CreateDonorProfileRequestDtoCopyWith
    on CreateDonorProfileRequestDto {
  /// Returns a callable class that can be used as follows: `instanceOfCreateDonorProfileRequestDto.copyWith(...)` or like so:`instanceOfCreateDonorProfileRequestDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CreateDonorProfileRequestDtoCWProxy get copyWith =>
      _$CreateDonorProfileRequestDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateDonorProfileRequestDto _$CreateDonorProfileRequestDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CreateDonorProfileRequestDto', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['donorType', 'phoneNumber']);
  final val = CreateDonorProfileRequestDto(
    donorType: $checkedConvert(
      'donorType',
      (v) => $enumDecode(_$DonorTypeEnumMap, v),
    ),
    phoneNumber: $checkedConvert('phoneNumber', (v) => v as String),
    address: $checkedConvert('address', (v) => v as String?),
    city: $checkedConvert('city', (v) => v as String?),
    country: $checkedConvert('country', (v) => v as String?),
    organizationName: $checkedConvert('organizationName', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$CreateDonorProfileRequestDtoToJson(
  CreateDonorProfileRequestDto instance,
) => <String, dynamic>{
  'donorType': _$DonorTypeEnumMap[instance.donorType]!,
  'phoneNumber': instance.phoneNumber,
  'address': ?instance.address,
  'city': ?instance.city,
  'country': ?instance.country,
  'organizationName': ?instance.organizationName,
};

const _$DonorTypeEnumMap = {DonorType.number1: 1, DonorType.number2: 2};
