//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ngo_donation_api/src/model/auth_user_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_response_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AuthResponseDto {
  /// Returns a new [AuthResponseDto] instance.
  AuthResponseDto({

     this.accessToken,

     this.expiresAtUtc,

     this.refreshToken,

     this.refreshTokenExpiresAtUtc,

     this.user,
  });

  @JsonKey(
    
    name: r'accessToken',
    required: false,
    includeIfNull: false,
  )


  final String? accessToken;



  @JsonKey(
    
    name: r'expiresAtUtc',
    required: false,
    includeIfNull: false,
  )


  final DateTime? expiresAtUtc;



  @JsonKey(
    
    name: r'refreshToken',
    required: false,
    includeIfNull: false,
  )


  final String? refreshToken;



  @JsonKey(
    
    name: r'refreshTokenExpiresAtUtc',
    required: false,
    includeIfNull: false,
  )


  final DateTime? refreshTokenExpiresAtUtc;



  @JsonKey(
    
    name: r'user',
    required: false,
    includeIfNull: false,
  )


  final AuthUserDto? user;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AuthResponseDto &&
      other.accessToken == accessToken &&
      other.expiresAtUtc == expiresAtUtc &&
      other.refreshToken == refreshToken &&
      other.refreshTokenExpiresAtUtc == refreshTokenExpiresAtUtc &&
      other.user == user;

    @override
    int get hashCode =>
        (accessToken == null ? 0 : accessToken.hashCode) +
        expiresAtUtc.hashCode +
        (refreshToken == null ? 0 : refreshToken.hashCode) +
        refreshTokenExpiresAtUtc.hashCode +
        user.hashCode;

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) => _$AuthResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AuthResponseDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

