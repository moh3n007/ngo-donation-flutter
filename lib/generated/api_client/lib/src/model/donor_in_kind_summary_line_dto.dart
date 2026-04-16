//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'donor_in_kind_summary_line_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DonorInKindSummaryLineDto {
  /// Returns a new [DonorInKindSummaryLineDto] instance.
  DonorInKindSummaryLineDto({

     this.inventoryId,

     this.itemName,

     this.category,

     this.totalQuantity,
  });

  @JsonKey(
    
    name: r'inventoryId',
    required: false,
    includeIfNull: false,
  )


  final int? inventoryId;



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
    
    name: r'totalQuantity',
    required: false,
    includeIfNull: false,
  )


  final int? totalQuantity;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DonorInKindSummaryLineDto &&
      other.inventoryId == inventoryId &&
      other.itemName == itemName &&
      other.category == category &&
      other.totalQuantity == totalQuantity;

    @override
    int get hashCode =>
        inventoryId.hashCode +
        (itemName == null ? 0 : itemName.hashCode) +
        (category == null ? 0 : category.hashCode) +
        totalQuantity.hashCode;

  factory DonorInKindSummaryLineDto.fromJson(Map<String, dynamic> json) => _$DonorInKindSummaryLineDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DonorInKindSummaryLineDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

