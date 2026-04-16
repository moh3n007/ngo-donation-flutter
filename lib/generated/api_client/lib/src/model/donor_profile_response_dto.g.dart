// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_profile_response_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DonorProfileResponseDtoCWProxy {
  DonorProfileResponseDto id(int? id);

  DonorProfileResponseDto userId(int? userId);

  DonorProfileResponseDto donorType(DonorType? donorType);

  DonorProfileResponseDto totalContribution(double? totalContribution);

  DonorProfileResponseDto phoneNumber(String? phoneNumber);

  DonorProfileResponseDto address(String? address);

  DonorProfileResponseDto city(String? city);

  DonorProfileResponseDto country(String? country);

  DonorProfileResponseDto organizationName(String? organizationName);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonorProfileResponseDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonorProfileResponseDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonorProfileResponseDto call({
    int? id,
    int? userId,
    DonorType? donorType,
    double? totalContribution,
    String? phoneNumber,
    String? address,
    String? city,
    String? country,
    String? organizationName,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDonorProfileResponseDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDonorProfileResponseDto.copyWith.fieldName(...)`
class _$DonorProfileResponseDtoCWProxyImpl
    implements _$DonorProfileResponseDtoCWProxy {
  const _$DonorProfileResponseDtoCWProxyImpl(this._value);

  final DonorProfileResponseDto _value;

  @override
  DonorProfileResponseDto id(int? id) => this(id: id);

  @override
  DonorProfileResponseDto userId(int? userId) => this(userId: userId);

  @override
  DonorProfileResponseDto donorType(DonorType? donorType) =>
      this(donorType: donorType);

  @override
  DonorProfileResponseDto totalContribution(double? totalContribution) =>
      this(totalContribution: totalContribution);

  @override
  DonorProfileResponseDto phoneNumber(String? phoneNumber) =>
      this(phoneNumber: phoneNumber);

  @override
  DonorProfileResponseDto address(String? address) => this(address: address);

  @override
  DonorProfileResponseDto city(String? city) => this(city: city);

  @override
  DonorProfileResponseDto country(String? country) => this(country: country);

  @override
  DonorProfileResponseDto organizationName(String? organizationName) =>
      this(organizationName: organizationName);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonorProfileResponseDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonorProfileResponseDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonorProfileResponseDto call({
    Object? id = const $CopyWithPlaceholder(),
    Object? userId = const $CopyWithPlaceholder(),
    Object? donorType = const $CopyWithPlaceholder(),
    Object? totalContribution = const $CopyWithPlaceholder(),
    Object? phoneNumber = const $CopyWithPlaceholder(),
    Object? address = const $CopyWithPlaceholder(),
    Object? city = const $CopyWithPlaceholder(),
    Object? country = const $CopyWithPlaceholder(),
    Object? organizationName = const $CopyWithPlaceholder(),
  }) {
    return DonorProfileResponseDto(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      userId: userId == const $CopyWithPlaceholder()
          ? _value.userId
          // ignore: cast_nullable_to_non_nullable
          : userId as int?,
      donorType: donorType == const $CopyWithPlaceholder()
          ? _value.donorType
          // ignore: cast_nullable_to_non_nullable
          : donorType as DonorType?,
      totalContribution: totalContribution == const $CopyWithPlaceholder()
          ? _value.totalContribution
          // ignore: cast_nullable_to_non_nullable
          : totalContribution as double?,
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

extension $DonorProfileResponseDtoCopyWith on DonorProfileResponseDto {
  /// Returns a callable class that can be used as follows: `instanceOfDonorProfileResponseDto.copyWith(...)` or like so:`instanceOfDonorProfileResponseDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DonorProfileResponseDtoCWProxy get copyWith =>
      _$DonorProfileResponseDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonorProfileResponseDto _$DonorProfileResponseDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DonorProfileResponseDto', json, ($checkedConvert) {
  final val = DonorProfileResponseDto(
    id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
    userId: $checkedConvert('userId', (v) => (v as num?)?.toInt()),
    donorType: $checkedConvert(
      'donorType',
      (v) => $enumDecodeNullable(_$DonorTypeEnumMap, v),
    ),
    totalContribution: $checkedConvert(
      'totalContribution',
      (v) => (v as num?)?.toDouble(),
    ),
    phoneNumber: $checkedConvert('phoneNumber', (v) => v as String?),
    address: $checkedConvert('address', (v) => v as String?),
    city: $checkedConvert('city', (v) => v as String?),
    country: $checkedConvert('country', (v) => v as String?),
    organizationName: $checkedConvert('organizationName', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$DonorProfileResponseDtoToJson(
  DonorProfileResponseDto instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'userId': ?instance.userId,
  'donorType': ?_$DonorTypeEnumMap[instance.donorType],
  'totalContribution': ?instance.totalContribution,
  'phoneNumber': ?instance.phoneNumber,
  'address': ?instance.address,
  'city': ?instance.city,
  'country': ?instance.country,
  'organizationName': ?instance.organizationName,
};

const _$DonorTypeEnumMap = {DonorType.number1: 1, DonorType.number2: 2};
