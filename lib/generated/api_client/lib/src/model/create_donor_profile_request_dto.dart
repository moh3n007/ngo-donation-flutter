//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ngo_donation_api/src/model/donor_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_donor_profile_request_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreateDonorProfileRequestDto {
  /// Returns a new [CreateDonorProfileRequestDto] instance.
  CreateDonorProfileRequestDto({

    required  this.donorType,

    required  this.phoneNumber,

     this.address,

     this.city,

     this.country,

     this.organizationName,
  });

  @JsonKey(
    
    name: r'donorType',
    required: true,
    includeIfNull: false,
  )


  final DonorType donorType;



  @JsonKey(
    
    name: r'phoneNumber',
    required: true,
    includeIfNull: false,
  )


  final String phoneNumber;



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
    bool operator ==(Object other) => identical(this, other) || other is CreateDonorProfileRequestDto &&
      other.donorType == donorType &&
      other.phoneNumber == phoneNumber &&
      other.address == address &&
      other.city == city &&
      other.country == country &&
      other.organizationName == organizationName;

    @override
    int get hashCode =>
        donorType.hashCode +
        phoneNumber.hashCode +
        (address == null ? 0 : address.hashCode) +
        (city == null ? 0 : city.hashCode) +
        (country == null ? 0 : country.hashCode) +
        (organizationName == null ? 0 : organizationName.hashCode);

  factory CreateDonorProfileRequestDto.fromJson(Map<String, dynamic> json) => _$CreateDonorProfileRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CreateDonorProfileRequestDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

