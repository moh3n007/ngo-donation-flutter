import 'package:ngo_donation_api/src/model/aid_request_donor_list_item_dto.dart';
import 'package:ngo_donation_api/src/model/aid_request_donor_list_item_dto_paged_result_dto.dart';
import 'package:ngo_donation_api/src/model/auth_response_dto.dart';
import 'package:ngo_donation_api/src/model/auth_user_dto.dart';
import 'package:ngo_donation_api/src/model/create_donation_request_dto.dart';
import 'package:ngo_donation_api/src/model/create_donor_profile_request_dto.dart';
import 'package:ngo_donation_api/src/model/donation_item_line_request_dto.dart';
import 'package:ngo_donation_api/src/model/donation_item_response_dto.dart';
import 'package:ngo_donation_api/src/model/donation_list_item_donor_dto.dart';
import 'package:ngo_donation_api/src/model/donation_list_item_dto.dart';
import 'package:ngo_donation_api/src/model/donation_list_item_dto_paged_result_dto.dart';
import 'package:ngo_donation_api/src/model/donation_response_dto.dart';
import 'package:ngo_donation_api/src/model/donation_reviewer_user_dto.dart';
import 'package:ngo_donation_api/src/model/donor_donations_summary_dto.dart';
import 'package:ngo_donation_api/src/model/donor_in_kind_summary_line_dto.dart';
import 'package:ngo_donation_api/src/model/donor_profile_response_dto.dart';
import 'package:ngo_donation_api/src/model/gathered_cash_response_dto.dart';
import 'package:ngo_donation_api/src/model/health_response_dto.dart';
import 'package:ngo_donation_api/src/model/inventory_item_public_dto.dart';
import 'package:ngo_donation_api/src/model/inventory_item_public_dto_paged_result_dto.dart';
import 'package:ngo_donation_api/src/model/login_request_dto.dart';
import 'package:ngo_donation_api/src/model/notification_dto.dart';
import 'package:ngo_donation_api/src/model/notification_dto_paged_result_dto.dart';
import 'package:ngo_donation_api/src/model/problem_details.dart';
import 'package:ngo_donation_api/src/model/refresh_token_request_dto.dart';
import 'package:ngo_donation_api/src/model/register_request_dto.dart';
import 'package:ngo_donation_api/src/model/update_donor_profile_request_dto.dart';

final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

  ReturnType deserialize<ReturnType, BaseType>(dynamic value, String targetType, {bool growable= true}) {
      switch (targetType) {
        case 'String':
          return '$value' as ReturnType;
        case 'int':
          return (value is int ? value : int.parse('$value')) as ReturnType;
        case 'bool':
          if (value is bool) {
            return value as ReturnType;
          }
          final valueString = '$value'.toLowerCase();
          return (valueString == 'true' || valueString == '1') as ReturnType;
        case 'double':
          return (value is double ? value : double.parse('$value')) as ReturnType;
        case 'AidRequestDonorListItemDto':
          return AidRequestDonorListItemDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AidRequestDonorListItemDtoPagedResultDto':
          return AidRequestDonorListItemDtoPagedResultDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AidRequestStatus':
          
          
        case 'AuthResponseDto':
          return AuthResponseDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AuthUserDto':
          return AuthUserDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CreateDonationRequestDto':
          return CreateDonationRequestDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CreateDonorProfileRequestDto':
          return CreateDonorProfileRequestDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DonationCurrency':
          
          
        case 'DonationItemLineRequestDto':
          return DonationItemLineRequestDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DonationItemResponseDto':
          return DonationItemResponseDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DonationListItemDonorDto':
          return DonationListItemDonorDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DonationListItemDto':
          return DonationListItemDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DonationListItemDtoPagedResultDto':
          return DonationListItemDtoPagedResultDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DonationResponseDto':
          return DonationResponseDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DonationReviewerUserDto':
          return DonationReviewerUserDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DonationStatus':
          
          
        case 'DonationType':
          
          
        case 'DonorDonationsSummaryDto':
          return DonorDonationsSummaryDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DonorInKindSummaryLineDto':
          return DonorInKindSummaryLineDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DonorProfileResponseDto':
          return DonorProfileResponseDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DonorType':
          
          
        case 'GatheredCashResponseDto':
          return GatheredCashResponseDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'HealthResponseDto':
          return HealthResponseDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'InventoryItemPublicDto':
          return InventoryItemPublicDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'InventoryItemPublicDtoPagedResultDto':
          return InventoryItemPublicDtoPagedResultDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LoginRequestDto':
          return LoginRequestDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'NotificationDto':
          return NotificationDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'NotificationDtoPagedResultDto':
          return NotificationDtoPagedResultDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'NotificationMessageType':
          
          
        case 'NotificationType':
          
          
        case 'ProblemDetails':
          return ProblemDetails.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RefreshTokenRequestDto':
          return RefreshTokenRequestDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RegisterRequestDto':
          return RegisterRequestDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UpdateDonorProfileRequestDto':
          return UpdateDonorProfileRequestDto.fromJson(value as Map<String, dynamic>) as ReturnType;
        default:
          RegExpMatch? match;

          if (value is List && (match = _regList.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toList(growable: growable) as ReturnType;
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toSet() as ReturnType;
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)) != null) {
            targetType = match![1]!.trim(); // ignore: parameter_assignments
            return Map<String, BaseType>.fromIterables(
              value.keys as Iterable<String>,
              value.values.map((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable)),
            ) as ReturnType;
          }
          break;
    }
    throw Exception('Cannot deserialize');
  }