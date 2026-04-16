# ngo_donation_api.api.AuthApi

## Load the API package
```dart
import 'package:ngo_donation_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**apiAuthLoginDonorPost**](AuthApi.md#apiauthlogindonorpost) | **POST** /api/Auth/login/donor | 
[**apiAuthRefreshDonorPost**](AuthApi.md#apiauthrefreshdonorpost) | **POST** /api/Auth/refresh/donor | 
[**apiAuthRegisterPost**](AuthApi.md#apiauthregisterpost) | **POST** /api/Auth/register | 


# **apiAuthLoginDonorPost**
> AuthResponseDto apiAuthLoginDonorPost(loginRequestDto)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getAuthApi();
final LoginRequestDto loginRequestDto = ; // LoginRequestDto | 

try {
    final response = api.apiAuthLoginDonorPost(loginRequestDto);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthApi->apiAuthLoginDonorPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **loginRequestDto** | [**LoginRequestDto**](LoginRequestDto.md)|  | [optional] 

### Return type

[**AuthResponseDto**](AuthResponseDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiAuthRefreshDonorPost**
> AuthResponseDto apiAuthRefreshDonorPost(refreshTokenRequestDto)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getAuthApi();
final RefreshTokenRequestDto refreshTokenRequestDto = ; // RefreshTokenRequestDto | 

try {
    final response = api.apiAuthRefreshDonorPost(refreshTokenRequestDto);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthApi->apiAuthRefreshDonorPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **refreshTokenRequestDto** | [**RefreshTokenRequestDto**](RefreshTokenRequestDto.md)|  | [optional] 

### Return type

[**AuthResponseDto**](AuthResponseDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiAuthRegisterPost**
> AuthResponseDto apiAuthRegisterPost(registerRequestDto)



### Example
```dart
import 'package:ngo_donation_api/api.dart';

final api = NgoDonationApi().getAuthApi();
final RegisterRequestDto registerRequestDto = ; // RegisterRequestDto | 

try {
    final response = api.apiAuthRegisterPost(registerRequestDto);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthApi->apiAuthRegisterPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **registerRequestDto** | [**RegisterRequestDto**](RegisterRequestDto.md)|  | [optional] 

### Return type

[**AuthResponseDto**](AuthResponseDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

