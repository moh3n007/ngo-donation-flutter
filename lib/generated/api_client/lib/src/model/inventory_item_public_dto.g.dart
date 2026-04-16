// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_item_public_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$InventoryItemPublicDtoCWProxy {
  InventoryItemPublicDto id(int? id);

  InventoryItemPublicDto itemName(String? itemName);

  InventoryItemPublicDto category(String? category);

  InventoryItemPublicDto imageUrl(String? imageUrl);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `InventoryItemPublicDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// InventoryItemPublicDto(...).copyWith(id: 12, name: "My name")
  /// ````
  InventoryItemPublicDto call({
    int? id,
    String? itemName,
    String? category,
    String? imageUrl,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfInventoryItemPublicDto.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfInventoryItemPublicDto.copyWith.fieldName(...)`
class _$InventoryItemPublicDtoCWProxyImpl
    implements _$InventoryItemPublicDtoCWProxy {
  const _$InventoryItemPublicDtoCWProxyImpl(this._value);

  final InventoryItemPublicDto _value;

  @override
  InventoryItemPublicDto id(int? id) => this(id: id);

  @override
  InventoryItemPublicDto itemName(String? itemName) => this(itemName: itemName);

  @override
  InventoryItemPublicDto category(String? category) => this(category: category);

  @override
  InventoryItemPublicDto imageUrl(String? imageUrl) => this(imageUrl: imageUrl);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `InventoryItemPublicDto(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// InventoryItemPublicDto(...).copyWith(id: 12, name: "My name")
  /// ````
  InventoryItemPublicDto call({
    Object? id = const $CopyWithPlaceholder(),
    Object? itemName = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? imageUrl = const $CopyWithPlaceholder(),
  }) {
    return InventoryItemPublicDto(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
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
    );
  }
}

extension $InventoryItemPublicDtoCopyWith on InventoryItemPublicDto {
  /// Returns a callable class that can be used as follows: `instanceOfInventoryItemPublicDto.copyWith(...)` or like so:`instanceOfInventoryItemPublicDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$InventoryItemPublicDtoCWProxy get copyWith =>
      _$InventoryItemPublicDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryItemPublicDto _$InventoryItemPublicDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('InventoryItemPublicDto', json, ($checkedConvert) {
  final val = InventoryItemPublicDto(
    id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
    itemName: $checkedConvert('itemName', (v) => v as String?),
    category: $checkedConvert('category', (v) => v as String?),
    imageUrl: $checkedConvert('imageUrl', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$InventoryItemPublicDtoToJson(
  InventoryItemPublicDto instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'itemName': ?instance.itemName,
  'category': ?instance.category,
  'imageUrl': ?instance.imageUrl,
};
