//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ngo_donation_api/src/model/donor_in_kind_summary_line_dto.dart';
import 'package:ngo_donation_api/src/model/gathered_cash_response_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'donor_donations_summary_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DonorDonationsSummaryDto {
  /// Returns a new [DonorDonationsSummaryDto] instance.
  DonorDonationsSummaryDto({

     this.cash,

     this.inKindItems,
  });

  @JsonKey(
    
    name: r'cash',
    required: false,
    includeIfNull: false,
  )


  final GatheredCashResponseDto? cash;



  @JsonKey(
    
    name: r'inKindItems',
    required: false,
    includeIfNull: false,
  )


  final List<DonorInKindSummaryLineDto>? inKindItems;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DonorDonationsSummaryDto &&
      other.cash == cash &&
      other.inKindItems == inKindItems;

    @override
    int get hashCode =>
        cash.hashCode +
        (inKindItems == null ? 0 : inKindItems.hashCode);

  factory DonorDonationsSummaryDto.fromJson(Map<String, dynamic> json) => _$DonorDonationsSummaryDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DonorDonationsSummaryDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

