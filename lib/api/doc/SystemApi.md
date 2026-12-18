# openapi.api.SystemApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getDeliveryHealth**](SystemApi.md#getdeliveryhealth) | **GET** /health | Health check


# **getDeliveryHealth**
> GetDeliveryHealth200Response getDeliveryHealth()

Health check

Returns the stage name when the service is up. Needs no token.

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = SystemApi();

try {
    final result = api_instance.getDeliveryHealth();
    print(result);
} catch (e) {
    print('Exception when calling SystemApi->getDeliveryHealth: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**GetDeliveryHealth200Response**](GetDeliveryHealth200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

