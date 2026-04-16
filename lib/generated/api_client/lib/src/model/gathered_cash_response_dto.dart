//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ngo_donation_api/src/model/donation_currency.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gathered_cash_response_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GatheredCashResponseDto {
  /// Returns a new [GatheredCashResponseDto] instance.
  GatheredCashResponseDto({

     this.currency,

     this.totalAmount,
  });

  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final DonationCurrency? currency;



  @JsonKey(
    
    name: r'totalAmount',
    required: false,
    includeIfNull: false,
  )


  final double? totalAmount;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GatheredCashResponseDto &&
      other.currency == currency &&
      other.totalAmount == totalAmount;

    @override
    int get hashCode =>
        currency.hashCode +
        totalAmount.hashCode;

  factory GatheredCashResponseDto.fromJson(Map<String, dynamic> json) => _$GatheredCashResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$GatheredCashResponseDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

