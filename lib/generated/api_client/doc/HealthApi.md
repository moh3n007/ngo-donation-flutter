# ngo_donation_api.api.HealthApi

## Load the API package
```dart
import 'package:ngo_donation_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**apiHealthGet**](HealthApi.md#apihealthget) | **GET** /api/Health | 


# **apiHealthGet**
> HealthResponseDto apiHealthGet()



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getHealthApi();

try {
    final response = api.apiHealthGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling HealthApi->apiHealthGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**HealthResponseDto**](HealthResponseDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

