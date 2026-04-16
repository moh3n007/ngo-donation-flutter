//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'health_response_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class HealthResponseDto {
  /// Returns a new [HealthResponseDto] instance.
  HealthResponseDto({

    required  this.status,
  });

  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: true,
  )


  final String? status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is HealthResponseDto &&
      other.status == status;

    @override
    int get hashCode =>
        (status == null ? 0 : status.hashCode);

  factory HealthResponseDto.fromJson(Map<String, dynamic> json) => _$HealthResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$HealthResponseDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

