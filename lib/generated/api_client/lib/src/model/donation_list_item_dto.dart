//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ngo_donation_api/src/model/donation_status.dart';
import 'package:ngo_donation_api/src/model/donation_list_item_donor_dto.dart';
import 'package:ngo_donation_api/src/model/donation_reviewer_user_dto.dart';
import 'package:ngo_donation_api/src/model/donation_currency.dart';
import 'package:ngo_donation_api/src/model/donation_item_response_dto.dart';
import 'package:ngo_donation_api/src/model/donation_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'donation_list_item_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DonationListItemDto {
  /// Returns a new [DonationListItemDto] instance.
  DonationListItemDto({

     this.id,

     this.donorId,

     this.donor,

     this.type,

     this.amount,

     this.currency,

     this.status,

     this.transactionDate,

     this.trackingCode,

     this.reviewedAt,

     this.reviewedBy,

     this.items,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'donorId',
    required: false,
    includeIfNull: false,
  )


  final int? donorId;



  @JsonKey(
    
    name: r'donor',
    required: false,
    includeIfNull: false,
  )


  final DonationListItemDonorDto? donor;



  @JsonKey(
    
    name: r'type',
    required: false,
    includeIfNull: false,
  )


  final DonationType? type;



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
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final DonationStatus? status;



  @JsonKey(
    
    name: r'transactionDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? transactionDate;



  @JsonKey(
    
    name: r'trackingCode',
    required: false,
    includeIfNull: false,
  )


  final String? trackingCode;



  @JsonKey(
    
    name: r'reviewedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? reviewedAt;



  @JsonKey(
    
    name: r'reviewedBy',
    required: false,
    includeIfNull: false,
  )


  final DonationReviewerUserDto? reviewedBy;



  @JsonKey(
    
    name: r'items',
    required: false,
    includeIfNull: false,
  )


  final List<DonationItemResponseDto>? items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DonationListItemDto &&
      other.id == id &&
      other.donorId == donorId &&
      other.donor == donor &&
      other.type == type &&
      other.amount == amount &&
      other.currency == currency &&
      other.status == status &&
      other.transactionDate == transactionDate &&
      other.trackingCode == trackingCode &&
      other.reviewedAt == reviewedAt &&
      other.reviewedBy == reviewedBy &&
      other.items == items;

    @override
    int get hashCode =>
        id.hashCode +
        donorId.hashCode +
        donor.hashCode +
        type.hashCode +
        (amount == null ? 0 : amount.hashCode) +
        currency.hashCode +
        status.hashCode +
        transactionDate.hashCode +
        (trackingCode == null ? 0 : trackingCode.hashCode) +
        (reviewedAt == null ? 0 : reviewedAt.hashCode) +
        reviewedBy.hashCode +
        (items == null ? 0 : items.hashCode);

  factory DonationListItemDto.fromJson(Map<String, dynamic> json) => _$DonationListItemDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DonationListItemDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

