// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aid_request_donor_list_item_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AidRequestDonorListItemDtoCWProxy {
  AidRequestDonorListItemDto beneficiaryName(String? beneficiaryName);

  AidRequestDonorListItemDto itemName(String? itemName);

  AidRequestDonorListItemDto category(String? category);

  AidRequestDonorListItemDto imageUrl(String? imageUrl);

  AidRequestDonorListItemDto createdAt(DateTime? createdAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AidRequestDonorListItemDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AidRequestDonorListItemDto(...).copyWith(id: 12, name: "My name")
  /// ````
  AidRequestDonorListItemDto call({
    String? beneficiaryName,
    String? itemName,
    String? category,
    String? imageUrl,
    DateTime? createdAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAidRequestDonorListItemDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAidRequestDonorListItemDto.copyWith.fieldName(...)`
class _$AidRequestDonorListItemDtoCWProxyImpl
    implements _$AidRequestDonorListItemDtoCWProxy {
  const _$AidRequestDonorListItemDtoCWProxyImpl(this._value);

  final AidRequestDonorListItemDto _value;

  @override
  AidRequestDonorListItemDto beneficiaryName(String? beneficiaryName) =>
      this(beneficiaryName: beneficiaryName);

  @override
  AidRequestDonorListItemDto itemName(String? itemName) =>
      this(itemName: itemName);

  @override
  AidRequestDonorListItemDto category(String? category) =>
      this(category: category);

  @override
  AidRequestDonorListItemDto imageUrl(String? imageUrl) =>
      this(imageUrl: imageUrl);

  @override
  AidRequestDonorListItemDto createdAt(DateTime? createdAt) =>
      this(createdAt: createdAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AidRequestDonorListItemDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AidRequestDonorListItemDto(...).copyWith(id: 12, name: "My name")
  /// ````
  AidRequestDonorListItemDto call({
    Object? beneficiaryName = const $CopyWithPlaceholder(),
    Object? itemName = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? imageUrl = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return AidRequestDonorListItemDto(
      beneficiaryName: beneficiaryName == const $CopyWithPlaceholder()
          ? _value.beneficiaryName
          // ignore: cast_nullable_to_non_nullable
          : beneficiaryName as String?,
      itemName: itemName == const $CopyWithPlaceholder()
          ? _value.itemName
          // ignore: cast_nullable_to_non_nullable
          : itemName as String?,
      category: category == const $CopyWithPlaceholder()
          ? _value.category
          // ignore: cast_nullable_to_non_nullable
          : category as String?,
      imageUrl: imageUrl == const $CopyWithPlaceholder()
          ? _value.imageUrl
          // ignore: cast_nullable_to_non_nullable
          : imageUrl as String?,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime?,
    );
  }
}

extension $AidRequestDonorListItemDtoCopyWith on AidRequestDonorListItemDto {
  /// Returns a callable class that can be used as follows: `instanceOfAidRequestDonorListItemDto.copyWith(...)` or like so:`instanceOfAidRequestDonorListItemDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AidRequestDonorListItemDtoCWProxy get copyWith =>
      _$AidRequestDonorListItemDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AidRequestDonorListItemDto _$AidRequestDonorListItemDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AidRequestDonorListItemDto', json, ($checkedConvert) {
  final val = AidRequestDonorListItemDto(
    beneficiaryName: $checkedConvert('beneficiaryName', (v) => v as String?),
    itemName: $checkedConvert('itemName', (v) => v as String?),
    category: $checkedConvert('category', (v) => v as String?),
    imageUrl: $checkedConvert('imageUrl', (v) => v as String?),
    createdAt: $checkedConvert(
      'createdAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$AidRequestDonorListItemDtoToJson(
  AidRequestDonorListItemDto instance,
) => <String, dynamic>{
  'beneficiaryName': ?instance.beneficiaryName,
  'itemName': ?instance.itemName,
  'category': ?instance.category,
  'imageUrl': ?instance.imageUrl,
  'createdAt': ?instance.createdAt?.toIso8601String(),
};
