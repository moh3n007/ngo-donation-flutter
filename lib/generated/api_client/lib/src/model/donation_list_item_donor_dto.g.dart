// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation_list_item_donor_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DonationListItemDonorDtoCWProxy {
  DonationListItemDonorDto id(int? id);

  DonationListItemDonorDto name(String? name);

  DonationListItemDonorDto avatarUrl(String? avatarUrl);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationListItemDonorDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationListItemDonorDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationListItemDonorDto call({int? id, String? name, String? avatarUrl});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDonationListItemDonorDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDonationListItemDonorDto.copyWith.fieldName(...)`
class _$DonationListItemDonorDtoCWProxyImpl
    implements _$DonationListItemDonorDtoCWProxy {
  const _$DonationListItemDonorDtoCWProxyImpl(this._value);

  final DonationListItemDonorDto _value;

  @override
  DonationListItemDonorDto id(int? id) => this(id: id);

  @override
  DonationListItemDonorDto name(String? name) => this(name: name);

  @override
  DonationListItemDonorDto avatarUrl(String? avatarUrl) =>
      this(avatarUrl: avatarUrl);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationListItemDonorDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationListItemDonorDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationListItemDonorDto call({
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? avatarUrl = const $CopyWithPlaceholder(),
  }) {
    return DonationListItemDonorDto(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      avatarUrl: avatarUrl == const $CopyWithPlaceholder()
          ? _value.avatarUrl
          // ignore: cast_nullable_to_non_nullable
          : avatarUrl as String?,
    );
  }
}

extension $DonationListItemDonorDtoCopyWith on DonationListItemDonorDto {
  /// Returns a callable class that can be used as follows: `instanceOfDonationListItemDonorDto.copyWith(...)` or like so:`instanceOfDonationListItemDonorDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DonationListItemDonorDtoCWProxy get copyWith =>
      _$DonationListItemDonorDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonationListItemDonorDto _$DonationListItemDonorDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DonationListItemDonorDto', json, ($checkedConvert) {
  final val = DonationListItemDonorDto(
    id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
    name: $checkedConvert('name', (v) => v as String?),
    avatarUrl: $checkedConvert('avatarUrl', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$DonationListItemDonorDtoToJson(
  DonationListItemDonorDto instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'name': ?instance.name,
  'avatarUrl': ?instance.avatarUrl,
};
