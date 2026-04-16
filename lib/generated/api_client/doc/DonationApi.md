# ngo_donation_api.api.DonationApi

## Load the API package
```dart
import 'package:ngo_donation_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**apiDonationGet**](DonationApi.md#apidonationget) | **GET** /api/Donation | 
[**apiDonationIdDelete**](DonationApi.md#apidonationiddelete) | **DELETE** /api/Donation/{id} | 
[**apiDonationIdGet**](DonationApi.md#apidonationidget) | **GET** /api/Donation/{id} | 
[**apiDonationPost**](DonationApi.md#apidonationpost) | **POST** /api/Donation | 


# **apiDonationGet**
> DonationListItemDtoPagedResultDto apiDonationGet(status, type, page, pageSize)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getDonationApi();
final DonationStatus status = ; // DonationStatus | 
final DonationType type = ; // DonationType | 
final int page = 56; // int | 
final int pageSize = 56; // int | 

try {
    final response = api.apiDonationGet(status, type, page, pageSize);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DonationApi->apiDonationGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**DonationStatus**](.md)|  | [optional] 
 **type** | [**DonationType**](.md)|  | [optional] 
 **page** | **int**|  | [optional] 
 **pageSize** | **int**|  | [optional] 

### Return type

[**DonationListItemDtoPagedResultDto**](DonationListItemDtoPagedResultDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiDonationIdDelete**
> apiDonationIdDelete(id)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getDonationApi();
final int id = 56; // int | 

try {
    api.apiDonationIdDelete(id);
} on DioException catch (e) {
    print('Exception when calling DonationApi->apiDonationIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiDonationIdGet**
> DonationResponseDto apiDonationIdGet(id)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getDonationApi();
final int id = 56; // int | 

try {
    final response = api.apiDonationIdGet(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DonationApi->apiDonationIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**DonationResponseDto**](DonationResponseDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiDonationPost**
> DonationResponseDto apiDonationPost(createDonationRequestDto)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getDonationApi();
final CreateDonationRequestDto createDonationRequestDto = ; // CreateDonationRequestDto | 

try {
    final response = api.apiDonationPost(createDonationRequestDto);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DonationApi->apiDonationPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createDonationRequestDto** | [**CreateDonationRequestDto**](CreateDonationRequestDto.md)|  | [optional] 

### Return type

[**DonationResponseDto**](DonationResponseDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

