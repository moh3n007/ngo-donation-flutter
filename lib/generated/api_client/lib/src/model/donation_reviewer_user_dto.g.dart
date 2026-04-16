// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation_reviewer_user_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DonationReviewerUserDtoCWProxy {
  DonationReviewerUserDto id(int? id);

  DonationReviewerUserDto name(String? name);

  DonationReviewerUserDto avatarUrl(String? avatarUrl);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationReviewerUserDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationReviewerUserDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationReviewerUserDto call({int? id, String? name, String? avatarUrl});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDonationReviewerUserDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDonationReviewerUserDto.copyWith.fieldName(...)`
class _$DonationReviewerUserDtoCWProxyImpl
    implements _$DonationReviewerUserDtoCWProxy {
  const _$DonationReviewerUserDtoCWProxyImpl(this._value);

  final DonationReviewerUserDto _value;

  @override
  DonationReviewerUserDto id(int? id) => this(id: id);

  @override
  DonationReviewerUserDto name(String? name) => this(name: name);

  @override
  DonationReviewerUserDto avatarUrl(String? avatarUrl) =>
      this(avatarUrl: avatarUrl);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DonationReviewerUserDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DonationReviewerUserDto(...).copyWith(id: 12, name: "My name")
  /// ````
  DonationReviewerUserDto call({
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? avatarUrl = const $CopyWithPlaceholder(),
  }) {
    return DonationReviewerUserDto(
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

extension $DonationReviewerUserDtoCopyWith on DonationReviewerUserDto {
  /// Returns a callable class that can be used as follows: `instanceOfDonationReviewerUserDto.copyWith(...)` or like so:`instanceOfDonationReviewerUserDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DonationReviewerUserDtoCWProxy get copyWith =>
      _$DonationReviewerUserDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonationReviewerUserDto _$DonationReviewerUserDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DonationReviewerUserDto', json, ($checkedConvert) {
  final val = DonationReviewerUserDto(
    id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
    name: $checkedConvert('name', (v) => v as String?),
    avatarUrl: $checkedConvert('avatarUrl', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$DonationReviewerUserDtoToJson(
  DonationReviewerUserDto instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'name': ?instance.name,
  'avatarUrl': ?instance.avatarUrl,
};
