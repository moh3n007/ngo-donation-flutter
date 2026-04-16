//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_donor_profile_request_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UpdateDonorProfileRequestDto {
  /// Returns a new [UpdateDonorProfileRequestDto] instance.
  UpdateDonorProfileRequestDto({

     this.phoneNumber,

     this.address,

     this.city,

     this.country,

     this.organizationName,
  });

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
    bool operator ==(Object other) => identical(this, other) || other is UpdateDonorProfileRequestDto &&
      other.phoneNumber == phoneNumber &&
      other.address == address &&
      other.city == city &&
      other.country == country &&
      other.organizationName == organizationName;

    @override
    int get hashCode =>
        (phoneNumber == null ? 0 : phoneNumber.hashCode) +
        (address == null ? 0 : address.hashCode) +
        (city == null ? 0 : city.hashCode) +
        (country == null ? 0 : country.hashCode) +
        (organizationName == null ? 0 : organizationName.hashCode);

  factory UpdateDonorProfileRequestDto.fromJson(Map<String, dynamic> json) => _$UpdateDonorProfileRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateDonorProfileRequestDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

