//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ngo_donation_api/src/model/aid_request_donor_list_item_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'aid_request_donor_list_item_dto_paged_result_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AidRequestDonorListItemDtoPagedResultDto {
  /// Returns a new [AidRequestDonorListItemDtoPagedResultDto] instance.
  AidRequestDonorListItemDtoPagedResultDto({

     this.items,

     this.totalCount,

     this.page,

     this.pageSize,

     this.totalPages,
  });

  @JsonKey(
    
    name: r'items',
    required: false,
    includeIfNull: false,
  )


  final List<AidRequestDonorListItemDto>? items;



  @JsonKey(
    
    name: r'totalCount',
    required: false,
    includeIfNull: false,
  )


  final int? totalCount;



  @JsonKey(
    
    name: r'page',
    required: false,
    includeIfNull: false,
  )


  final int? page;



  @JsonKey(
    
    name: r'pageSize',
    required: false,
    includeIfNull: false,
  )


  final int? pageSize;



  @JsonKey(
    
    name: r'totalPages',
    required: false,
    includeIfNull: false,
  )


  final int? totalPages;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AidRequestDonorListItemDtoPagedResultDto &&
      other.items == items &&
      other.totalCount == totalCount &&
      other.page == page &&
      other.pageSize == pageSize &&
      other.totalPages == totalPages;

    @override
    int get hashCode =>
        (items == null ? 0 : items.hashCode) +
        totalCount.hashCode +
        page.hashCode +
        pageSize.hashCode +
        totalPages.hashCode;

  factory AidRequestDonorListItemDtoPagedResultDto.fromJson(Map<String, dynamic> json) => _$AidRequestDonorListItemDtoPagedResultDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AidRequestDonorListItemDtoPagedResultDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

