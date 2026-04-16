//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'health_get200_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class HealthGet200Response {
  /// Returns a new [HealthGet200Response] instance.
  HealthGet200Response({

     this.status,
  });

  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final String? status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is HealthGet200Response &&
      other.status == status;

    @override
    int get hashCode =>
        status.hashCode;

  factory HealthGet200Response.fromJson(Map<String, dynamic> json) => _$HealthGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HealthGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

