# openapi.api.ContentApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getDeliveryEntry**](ContentApi.md#getdeliveryentry) | **GET** /api/v1/content/{contentType}/{entryId} | Get one entry
[**listDeliveryEntries**](ContentApi.md#listdeliveryentries) | **GET** /api/v1/content/{contentType} | List entries of a content type


# **getDeliveryEntry**
> ListDeliveryEntries200ResponseAnyOf1 getDeliveryEntry(contentType, entryId, locale, fallback, fields, populate)

Get one entry

One entry by id: its published document with a delivery token, its draft with a preview token. 404 when it does not exist, is trashed, is not published (delivery token) or belongs to another content type.

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = ContentApi();
final contentType = ; // String | `apiId` of the content type.
final entryId = ; // String | 
final locale = ; // String | Locale to resolve localized fields in. Defaults to the project default locale. `*` returns every localized field as its raw `{ <locale>: value }` map with no fallback applied, and the entry `locale` is then `*`. Any other value that is not a project locale is a 422 `UNKNOWN_LOCALE`.
final fallback = ; // String | Disables the fallback chain: a localized field missing in `locale` is returned as `null`.
final fields = ; // String | Comma-separated fields to return besides the system fields. A dot path keeps its first segment.
final populate = ; // String | Comma-separated relation and asset fields to expand into objects. Dot paths expand inside populated entries, up to 3 levels deep.

try {
    final result = api_instance.getDeliveryEntry(contentType, entryId, locale, fallback, fields, populate);
    print(result);
} catch (e) {
    print('Exception when calling ContentApi->getDeliveryEntry: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contentType** | **String**| `apiId` of the content type. | 
 **entryId** | **String**|  | 
 **locale** | **String**| Locale to resolve localized fields in. Defaults to the project default locale. `*` returns every localized field as its raw `{ <locale>: value }` map with no fallback applied, and the entry `locale` is then `*`. Any other value that is not a project locale is a 422 `UNKNOWN_LOCALE`. | [optional] 
 **fallback** | **String**| Disables the fallback chain: a localized field missing in `locale` is returned as `null`. | [optional] 
 **fields** | **String**| Comma-separated fields to return besides the system fields. A dot path keeps its first segment. | [optional] 
 **populate** | **String**| Comma-separated relation and asset fields to expand into objects. Dot paths expand inside populated entries, up to 3 levels deep. | [optional] 

### Return type

[**ListDeliveryEntries200ResponseAnyOf1**](ListDeliveryEntries200ResponseAnyOf1.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listDeliveryEntries**
> ListDeliveryEntries200Response listDeliveryEntries(contentType, locale, fallback, fields, populate, filter, sort, q, skip, take)

List entries of a content type

Published entries with a delivery token, current drafts with a preview token. Trashed entries are never returned. For a `single` content type the response is the one entry object instead of a list, and a 404 when it has no entry.

### Example
```dart
import 'package:openapi/api.dart';

final api_instance = ContentApi();
final contentType = ; // String | `apiId` of the content type.
final locale = ; // String | Locale to resolve localized fields in. Defaults to the project default locale. `*` returns every localized field as its raw `{ <locale>: value }` map with no fallback applied, and the entry `locale` is then `*`. Any other value that is not a project locale is a 422 `UNKNOWN_LOCALE`.
final fallback = ; // String | Disables the fallback chain: a localized field missing in `locale` is returned as `null`.
final fields = ; // String | Comma-separated fields to return besides the system fields. A dot path keeps its first segment.
final populate = ; // String | Comma-separated relation and asset fields to expand into objects. Dot paths expand inside populated entries, up to 3 levels deep.
final filter = {}; // Map<String, Map<String, String>> | Filters as `filter[<field>][<operator>]=<value>`, combined with AND. Operators: `eq`, `ne`, `in`, `nin`, `lt`, `lte`, `gt`, `gte`, `contains`, `startsWith`, `exists`; `in` and `nin` take comma-separated values. `<field>` is a field of the content type or `id`, `publishedAt`, `updatedAt`, `createdAt`. Localized fields are matched in `locale` (the project default locale when `locale=*`); relations match the related entry id. An unknown or `private` field is a 422 `UNKNOWN_FIELD`, an unknown operator a 422 `UNKNOWN_OPERATOR`.
final sort = ; // String | Comma-separated sort keys, applied in order, each prefixed with `-` for descending: `id`, `publishedAt`, `updatedAt`, `createdAt` or a field of the content type. Localized fields sort on `locale` (the project default locale when `locale=*`), without fallback; entries missing a field value sort last. Ties are broken by `id`. Defaults to `-publishedAt`. An unknown or `private` field is a 422 `UNKNOWN_FIELD` naming the field.
final q = ; // String | Full-text search over the entry content.
final skip = ; // int | Entries to skip.
final take = ; // int | Page size, at most 100.

try {
    final result = api_instance.listDeliveryEntries(contentType, locale, fallback, fields, populate, filter, sort, q, skip, take);
    print(result);
} catch (e) {
    print('Exception when calling ContentApi->listDeliveryEntries: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contentType** | **String**| `apiId` of the content type. | 
 **locale** | **String**| Locale to resolve localized fields in. Defaults to the project default locale. `*` returns every localized field as its raw `{ <locale>: value }` map with no fallback applied, and the entry `locale` is then `*`. Any other value that is not a project locale is a 422 `UNKNOWN_LOCALE`. | [optional] 
 **fallback** | **String**| Disables the fallback chain: a localized field missing in `locale` is returned as `null`. | [optional] 
 **fields** | **String**| Comma-separated fields to return besides the system fields. A dot path keeps its first segment. | [optional] 
 **populate** | **String**| Comma-separated relation and asset fields to expand into objects. Dot paths expand inside populated entries, up to 3 levels deep. | [optional] 
 **filter** | [**Map<String, Map<String, String>>**](Map<String, String>.md)| Filters as `filter[<field>][<operator>]=<value>`, combined with AND. Operators: `eq`, `ne`, `in`, `nin`, `lt`, `lte`, `gt`, `gte`, `contains`, `startsWith`, `exists`; `in` and `nin` take comma-separated values. `<field>` is a field of the content type or `id`, `publishedAt`, `updatedAt`, `createdAt`. Localized fields are matched in `locale` (the project default locale when `locale=*`); relations match the related entry id. An unknown or `private` field is a 422 `UNKNOWN_FIELD`, an unknown operator a 422 `UNKNOWN_OPERATOR`. | [optional] [default to const {}]
 **sort** | **String**| Comma-separated sort keys, applied in order, each prefixed with `-` for descending: `id`, `publishedAt`, `updatedAt`, `createdAt` or a field of the content type. Localized fields sort on `locale` (the project default locale when `locale=*`), without fallback; entries missing a field value sort last. Ties are broken by `id`. Defaults to `-publishedAt`. An unknown or `private` field is a 422 `UNKNOWN_FIELD` naming the field. | [optional] 
 **q** | **String**| Full-text search over the entry content. | [optional] 
 **skip** | **int**| Entries to skip. | [optional] [default to 0]
 **take** | **int**| Page size, at most 100. | [optional] [default to 25]

### Return type

[**ListDeliveryEntries200Response**](ListDeliveryEntries200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

