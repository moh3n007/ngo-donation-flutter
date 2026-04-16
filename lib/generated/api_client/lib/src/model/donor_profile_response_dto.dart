//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ngo_donation_api/src/model/donor_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'donor_profile_response_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DonorProfileResponseDto {
  /// Returns a new [DonorProfileResponseDto] instance.
  DonorProfileResponseDto({

     this.id,

     this.userId,

     this.donorType,

     this.totalContribution,

     this.phoneNumber,

     this.address,

     this.city,

     this.country,

     this.organizationName,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'userId',
    required: false,
    includeIfNull: false,
  )


  final int? userId;



  @JsonKey(
    
    name: r'donorType',
    required: false,
    includeIfNull: false,
  )


  final DonorType? donorType;



  @JsonKey(
    
    name: r'totalContribution',
    required: false,
    includeIfNull: false,
  )


  final double? totalContribution;



  @JsonKey(
    
    name: r'phoneNumber',
    required: false,
    includeIfNull: false,
  )


  final String? phoneNumber;



  @JsonKey(
    
    name: r'address',
    required: false,
    includeIfNull: false,
  )


  final String? address;



  @JsonKey(
    
    name: r'city',
    required: false,
    includeIfNull: false,
  )


  final String? city;



  @JsonKey(
    
    name: r'country',
    required: false,
    includeIfNull: false,
  )


  final String? country;



  @JsonKey(
    
    name: r'organizationName',
    required: false,
    includeIfNull: false,
  )


  final String? organizationName;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DonorProfileResponseDto &&
      other.id == id &&
      other.userId == userId &&
      other.donorType == donorType &&
      other.totalContribution == totalContribution &&
      other.phoneNumber == phoneNumber &&
      other.address == address &&
      other.city == city &&
      other.country == country &&
      other.organizationName == organizationName;

    @override
    int get hashCode =>
        id.hashCode +
        userId.hashCode +
        donorType.hashCode +
        totalContribution.hashCode +
        (phoneNumber == null ? 0 : phoneNumber.hashCode) +
        (address == null ? 0 : address.hashCode) +
        (city == null ? 0 : city.hashCode) +
        (country == null ? 0 : country.hashCode) +
        (organizationName == null ? 0 : organizationName.hashCode);

  factory DonorProfileResponseDto.fromJson(Map<String, dynamic> json) => _$DonorProfileResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DonorProfileResponseDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

