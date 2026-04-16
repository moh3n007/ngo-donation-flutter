//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'inventory_item_public_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class InventoryItemPublicDto {
  /// Returns a new [InventoryItemPublicDto] instance.
  InventoryItemPublicDto({

     this.id,

     this.itemName,

     this.category,

     this.imageUrl,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'itemName',
    required: false,
    includeIfNull: false,
  )


  final String? itemName;



  @JsonKey(
    
    name: r'category',
    required: false,
    includeIfNull: false,
  )


  final String? category;



  @JsonKey(
    
    name: r'imageUrl',
    required: false,
    includeIfNull: false,
  )


  final String? imageUrl;





    @override
    bool operator ==(Object other) => identical(this, other) || other is InventoryItemPublicDto &&
      other.id == id &&
      other.itemName == itemName &&
      other.category == category &&
      other.imageUrl == imageUrl;

    @override
    int get hashCode =>
        id.hashCode +
        (itemName == null ? 0 : itemName.hashCode) +
        (category == null ? 0 : category.hashCode) +
        (imageUrl == null ? 0 : imageUrl.hashCode);

  factory InventoryItemPublicDto.fromJson(Map<String, dynamic> json) => _$InventoryItemPublicDtoFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryItemPublicDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

