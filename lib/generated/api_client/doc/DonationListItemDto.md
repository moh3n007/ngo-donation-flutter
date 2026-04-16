# ngo_donation_api.model.DonationListItemDto

## Load the model package
```dart
import 'package:ngo_donation_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | [optional] 
**donorId** | **int** |  | [optional] 
**donor** | [**DonationListItemDonorDto**](DonationListItemDonorDto.md) |  | [optional] 
**type** | [**DonationType**](DonationType.md) |  | [optional] 
**amount** | **double** |  | [optional] 
**currency** | [**DonationCurrency**](DonationCurrency.md) |  | [optional] 
**status** | [**DonationStatus**](DonationStatus.md) |  | [optional] 
**transactionDate** | [**DateTime**](DateTime.md) |  | [optional] 
**trackingCode** | **String** |  | [optional] 
**reviewedAt** | [**DateTime**](DateTime.md) |  | [optional] 
**reviewedBy** | [**DonationReviewerUserDto**](DonationReviewerUserDto.md) |  | [optional] 
**items** | [**List&lt;DonationItemResponseDto&gt;**](DonationItemResponseDto.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


