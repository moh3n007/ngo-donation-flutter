//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ngo_donation_api/src/model/notification_type.dart';
import 'package:ngo_donation_api/src/model/notification_message_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class NotificationDto {
  /// Returns a new [NotificationDto] instance.
  NotificationDto({

     this.id,

     this.type,

     this.messageType,

     this.data,

     this.isRead,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'type',
    required: false,
    includeIfNull: false,
  )


  final NotificationType? type;



  @JsonKey(
    
    name: r'messageType',
    required: false,
    includeIfNull: false,
  )


  final NotificationMessageType? messageType;



  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final String? data;



  @JsonKey(
    
    name: r'isRead',
    required: false,
    includeIfNull: false,
  )


  final bool? isRead;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is NotificationDto &&
      other.id == id &&
      other.type == type &&
      other.messageType == messageType &&
      other.data == data &&
      other.isRead == isRead &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        type.hashCode +
        messageType.hashCode +
        (data == null ? 0 : data.hashCode) +
        isRead.hashCode +
        createdAt.hashCode;

  factory NotificationDto.fromJson(Map<String, dynamic> json) => _$NotificationDtoFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

