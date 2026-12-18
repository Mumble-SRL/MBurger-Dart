# openapi.model.DeliveryEntry

## Load the model package
```dart
import 'package:openapi/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**contentType** | **String** | `apiId` of the content type. | 
**locale** | **String** | Locale the values were resolved in, or `*` when the request asked for `locale=*` and localized fields are raw maps. | 
**locales** | **List<String>** | Project locales in which every required field of the entry has a value. A required non-localized field with a value counts for every locale; an entry without required fields lists every project locale. | [default to const []]
**publishedAt** | **String** |  | 
**updatedAt** | **String** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


