# ngo_donation_api.api.DonorApi

## Load the API package
```dart
import 'package:ngo_donation_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**apiDonorMeDonationsSummaryGet**](DonorApi.md#apidonormedonationssummaryget) | **GET** /api/Donor/me/donations-summary | 
[**apiDonorMeGet**](DonorApi.md#apidonormeget) | **GET** /api/Donor/me | 
[**apiDonorMePut**](DonorApi.md#apidonormeput) | **PUT** /api/Donor/me | 
[**apiDonorPost**](DonorApi.md#apidonorpost) | **POST** /api/Donor | 


# **apiDonorMeDonationsSummaryGet**
> DonorDonationsSummaryDto apiDonorMeDonationsSummaryGet()



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getDonorApi();

try {
    final response = api.apiDonorMeDonationsSummaryGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling DonorApi->apiDonorMeDonationsSummaryGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**DonorDonationsSummaryDto**](DonorDonationsSummaryDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiDonorMeGet**
> DonorProfileResponseDto apiDonorMeGet()



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getDonorApi();

try {
    final response = api.apiDonorMeGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling DonorApi->apiDonorMeGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**DonorProfileResponseDto**](DonorProfileResponseDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiDonorMePut**
> DonorProfileResponseDto apiDonorMePut(updateDonorProfileRequestDto)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getDonorApi();
final UpdateDonorProfileRequestDto updateDonorProfileRequestDto = ; // UpdateDonorProfileRequestDto | 

try {
    final response = api.apiDonorMePut(updateDonorProfileRequestDto);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DonorApi->apiDonorMePut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **updateDonorProfileRequestDto** | [**UpdateDonorProfileRequestDto**](UpdateDonorProfileRequestDto.md)|  | [optional] 

### Return type

[**DonorProfileResponseDto**](DonorProfileResponseDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiDonorPost**
> DonorProfileResponseDto apiDonorPost(createDonorProfileRequestDto)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getDonorApi();
final CreateDonorProfileRequestDto createDonorProfileRequestDto = ; // CreateDonorProfileRequestDto | 

try {
    final response = api.apiDonorPost(createDonorProfileRequestDto);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DonorApi->apiDonorPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createDonorProfileRequestDto** | [**CreateDonorProfileRequestDto**](CreateDonorProfileRequestDto.md)|  | [optional] 

### Return type

[**DonorProfileResponseDto**](DonorProfileResponseDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

