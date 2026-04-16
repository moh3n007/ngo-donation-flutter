//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'donation_item_response_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DonationItemResponseDto {
  /// Returns a new [DonationItemResponseDto] instance.
  DonationItemResponseDto({

     this.inventoryId,

     this.quantity,
  });

  @JsonKey(
    
    name: r'inventoryId',
    required: false,
    includeIfNull: false,
  )


  final int? inventoryId;



  @JsonKey(
    
    name: r'quantity',
    required: false,
    includeIfNull: false,
  )


  final int? quantity;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DonationItemResponseDto &&
      other.inventoryId == inventoryId &&
      other.quantity == quantity;

    @override
    int get hashCode =>
        inventoryId.hashCode +
        quantity.hashCode;

  factory DonationItemResponseDto.fromJson(Map<String, dynamic> json) => _$DonationItemResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DonationItemResponseDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

