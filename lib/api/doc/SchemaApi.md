# openapi.api.SchemaApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getDeliverySchema**](SchemaApi.md#getdeliveryschema) | **GET** /api/v1/schema | Get the content model


# **getDeliverySchema**
> GetDeliverySchema200Response getDeliverySchema()

Get the content model

The content types and components of the token environment, without `private` fields. Use it to generate typed clients or to render content generically.

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = SchemaApi();

try {
    final result = api_instance.getDeliverySchema();
    print(result);
} catch (e) {
    print('Exception when calling SchemaApi->getDeliverySchema: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**GetDeliverySchema200Response**](GetDeliverySchema200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

