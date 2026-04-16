//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'aid_request_donor_list_item_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AidRequestDonorListItemDto {
  /// Returns a new [AidRequestDonorListItemDto] instance.
  AidRequestDonorListItemDto({

     this.beneficiaryName,

     this.itemName,

     this.category,

     this.imageUrl,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'beneficiaryName',
    required: false,
    includeIfNull: false,
  )


  final String? beneficiaryName;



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



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AidRequestDonorListItemDto &&
      other.beneficiaryName == beneficiaryName &&
      other.itemName == itemName &&
      other.category == category &&
      other.imageUrl == imageUrl &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        (beneficiaryName == null ? 0 : beneficiaryName.hashCode) +
        (itemName == null ? 0 : itemName.hashCode) +
        (category == null ? 0 : category.hashCode) +
        (imageUrl == null ? 0 : imageUrl.hashCode) +
        createdAt.hashCode;

  factory AidRequestDonorListItemDto.fromJson(Map<String, dynamic> json) => _$AidRequestDonorListItemDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AidRequestDonorListItemDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

