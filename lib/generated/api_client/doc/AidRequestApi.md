# ngo_donation_api.api.AidRequestApi

## Load the API package
```dart
import 'package:ngo_donation_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**apiAidRequestGet**](AidRequestApi.md#apiaidrequestget) | **GET** /api/AidRequest | 


# **apiAidRequestGet**
> AidRequestDonorListItemDtoPagedResultDto apiAidRequestGet(status, search, page, pageSize)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getAidRequestApi();
final AidRequestStatus status = ; // AidRequestStatus | 
final String search = search_example; // String | 
final int page = 56; // int | 
final int pageSize = 56; // int | 

try {
    final response = api.apiAidRequestGet(status, search, page, pageSize);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AidRequestApi->apiAidRequestGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**AidRequestStatus**](.md)|  | [optional] 
 **search** | **String**|  | [optional] 
 **page** | **int**|  | [optional] 
 **pageSize** | **int**|  | [optional] 

### Return type

[**AidRequestDonorListItemDtoPagedResultDto**](AidRequestDonorListItemDtoPagedResultDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

