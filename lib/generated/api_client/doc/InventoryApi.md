# ngo_donation_api.api.InventoryApi

## Load the API package
```dart
import 'package:ngo_donation_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**apiInventoryGet**](InventoryApi.md#apiinventoryget) | **GET** /api/Inventory | 
[**apiInventoryIdGet**](InventoryApi.md#apiinventoryidget) | **GET** /api/Inventory/{id} | 


# **apiInventoryGet**
> InventoryItemPublicDtoPagedResultDto apiInventoryGet(category, search, sortBy, sortDirection, page, pageSize)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getInventoryApi();
final String category = category_example; // String | 
final String search = search_example; // String | 
final String sortBy = sortBy_example; // String | 
final String sortDirection = sortDirection_example; // String | 
final int page = 56; // int | 
final int pageSize = 56; // int | 

try {
    final response = api.apiInventoryGet(category, search, sortBy, sortDirection, page, pageSize);
    print(response);
} on DioException catch (e) {
    print('Exception when calling InventoryApi->apiInventoryGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **category** | **String**|  | [optional] 
 **search** | **String**|  | [optional] 
 **sortBy** | **String**|  | [optional] 
 **sortDirection** | **String**|  | [optional] 
 **page** | **int**|  | [optional] 
 **pageSize** | **int**|  | [optional] 

### Return type

[**InventoryItemPublicDtoPagedResultDto**](InventoryItemPublicDtoPagedResultDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiInventoryIdGet**
> InventoryItemPublicDto apiInventoryIdGet(id)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getInventoryApi();
final int id = 56; // int | 

try {
    final response = api.apiInventoryIdGet(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling InventoryApi->apiInventoryIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**InventoryItemPublicDto**](InventoryItemPublicDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

