# ngo_donation_api.api.NotificationsApi

## Load the API package
```dart
import 'package:ngo_donation_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**apiNotificationsGet**](NotificationsApi.md#apinotificationsget) | **GET** /api/Notifications | 
[**apiNotificationsIdGet**](NotificationsApi.md#apinotificationsidget) | **GET** /api/Notifications/{id} | 
[**apiNotificationsIdReadPatch**](NotificationsApi.md#apinotificationsidreadpatch) | **PATCH** /api/Notifications/{id}/read | 


# **apiNotificationsGet**
> NotificationDtoPagedResultDto apiNotificationsGet(page, pageSize)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getNotificationsApi();
final int page = 56; // int | 
final int pageSize = 56; // int | 

try {
    final response = api.apiNotificationsGet(page, pageSize);
    print(response);
} on DioException catch (e) {
    print('Exception when calling NotificationsApi->apiNotificationsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**|  | [optional] 
 **pageSize** | **int**|  | [optional] 

### Return type

[**NotificationDtoPagedResultDto**](NotificationDtoPagedResultDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiNotificationsIdGet**
> NotificationDto apiNotificationsIdGet(id)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getNotificationsApi();
final int id = 56; // int | 

try {
    final response = api.apiNotificationsIdGet(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling NotificationsApi->apiNotificationsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**NotificationDto**](NotificationDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiNotificationsIdReadPatch**
> apiNotificationsIdReadPatch(id)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getNotificationsApi();
final int id = 56; // int | 

try {
    api.apiNotificationsIdReadPatch(id);
} on DioException catch (e) {
    print('Exception when calling NotificationsApi->apiNotificationsIdReadPatch: $e\n');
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

