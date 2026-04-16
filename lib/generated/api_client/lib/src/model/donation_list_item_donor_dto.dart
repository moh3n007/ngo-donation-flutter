//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'donation_list_item_donor_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DonationListItemDonorDto {
  /// Returns a new [DonationListItemDonorDto] instance.
  DonationListItemDonorDto({

     this.id,

     this.name,

     this.avatarUrl,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'avatarUrl',
    required: false,
    includeIfNull: false,
  )


  final String? avatarUrl;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DonationListItemDonorDto &&
      other.id == id &&
      other.name == name &&
      other.avatarUrl == avatarUrl;

    @override
    int get hashCode =>
        id.hashCode +
        (name == null ? 0 : name.hashCode) +
        (avatarUrl == null ? 0 : avatarUrl.hashCode);

  factory DonationListItemDonorDto.fromJson(Map<String, dynamic> json) => _$DonationListItemDonorDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DonationListItemDonorDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

