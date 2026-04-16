//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ngo_donation_api/src/model/donation_item_line_request_dto.dart';
import 'package:ngo_donation_api/src/model/donation_currency.dart';
import 'package:ngo_donation_api/src/model/donation_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_donation_request_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreateDonationRequestDto {
  /// Returns a new [CreateDonationRequestDto] instance.
  CreateDonationRequestDto({

    required  this.type,

     this.amount,

     this.currency,

     this.items,
  });

  @JsonKey(
    
    name: r'type',
    required: true,
    includeIfNull: false,
  )


  final DonationType type;



  @JsonKey(
    
    name: r'amount',
    required: false,
    includeIfNull: false,
  )


  final double? amount;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final DonationCurrency? currency;



  @JsonKey(
    
    name: r'items',
    required: false,
    includeIfNull: false,
  )


  final List<DonationItemLineRequestDto>? items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreateDonationRequestDto &&
      other.type == type &&
      other.amount == amount &&
      other.currency == currency &&
      other.items == items;

    @override
    int get hashCode =>
        type.hashCode +
        (amount == null ? 0 : amount.hashCode) +
        currency.hashCode +
        (items == null ? 0 : items.hashCode);

  factory CreateDonationRequestDto.fromJson(Map<String, dynamic> json) => _$CreateDonationRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CreateDonationRequestDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

