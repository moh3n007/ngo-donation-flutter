//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'donation_item_line_request_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DonationItemLineRequestDto {
  /// Returns a new [DonationItemLineRequestDto] instance.
  DonationItemLineRequestDto({

     this.inventoryId,

     this.quantity,
  });

          // minimum: 1
          // maximum: 2147483647
  @JsonKey(
    
    name: r'inventoryId',
    required: false,
    includeIfNull: false,
  )


  final int? inventoryId;



          // minimum: 1
          // maximum: 2147483647
  @JsonKey(
    
    name: r'quantity',
    required: false,
    includeIfNull: false,
  )


  final int? quantity;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DonationItemLineRequestDto &&
      other.inventoryId == inventoryId &&
      other.quantity == quantity;

    @override
    int get hashCode =>
        inventoryId.hashCode +
        quantity.hashCode;

  factory DonationItemLineRequestDto.fromJson(Map<String, dynamic> json) => _$DonationItemLineRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DonationItemLineRequestDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

