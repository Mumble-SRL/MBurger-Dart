//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ContentApi {
  ContentApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get one entry
  ///
  /// One entry by id: its published document with a delivery token, its draft with a preview token. 404 when it does not exist, is trashed, is not published (delivery token) or belongs to another content type.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] contentType (required):
  ///   `apiId` of the content type.
  ///
  /// * [String] entryId (required):
  ///
  ///
  /// * [String] locale:
  ///   Locale to resolve localized fields in. Defaults to the project default locale. `*` returns every localized field as its raw `{ <locale>: value }` map with no fallback applied, and the entry `locale` is then `*`. Any other value that is not a project locale is a 422 `UNKNOWN_LOCALE`.
  ///
  /// * [String] fallback:
  ///   Disables the fallback chain: a localized field missing in `locale` is returned as `null`.
  ///
  /// * [String] fields:
  ///   Comma-separated fields to return besides the system fields. A dot path keeps its first segment.
  ///
  /// * [String] populate:
  ///   Comma-separated relation and asset fields to expand into objects. Dot paths expand inside populated entries, up to 3 levels deep.
  Future<Response> getDeliveryEntryWithHttpInfo(
    String contentType,
    String entryId, {
    String? locale,
    String? fallback,
    String? fields,
    String? populate,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/content/{contentType}/{entryId}'
        .replaceAll('{contentType}', contentType)
        .replaceAll('{entryId}', entryId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (locale != null) {
      queryParams.addAll(_queryParams('', 'locale', locale));
    }
    if (fallback != null) {
      queryParams.addAll(_queryParams('', 'fallback', fallback));
    }
    if (fields != null) {
      queryParams.addAll(_queryParams('', 'fields', fields));
    }
    if (populate != null) {
      queryParams.addAll(_queryParams('', 'populate', populate));
    }

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get one entry
  ///
  /// One entry by id: its published document with a delivery token, its draft with a preview token. 404 when it does not exist, is trashed, is not published (delivery token) or belongs to another content type.
  ///
  /// Parameters:
  ///
  /// * [String] contentType (required):
  ///   `apiId` of the content type.
  ///
  /// * [String] entryId (required):
  ///
  ///
  /// * [String] locale:
  ///   Locale to resolve localized fields in. Defaults to the project default locale. `*` returns every localized field as its raw `{ <locale>: value }` map with no fallback applied, and the entry `locale` is then `*`. Any other value that is not a project locale is a 422 `UNKNOWN_LOCALE`.
  ///
  /// * [String] fallback:
  ///   Disables the fallback chain: a localized field missing in `locale` is returned as `null`.
  ///
  /// * [String] fields:
  ///   Comma-separated fields to return besides the system fields. A dot path keeps its first segment.
  ///
  /// * [String] populate:
  ///   Comma-separated relation and asset fields to expand into objects. Dot paths expand inside populated entries, up to 3 levels deep.
  Future<ListDeliveryEntries200ResponseAnyOf1?> getDeliveryEntry(
    String contentType,
    String entryId, {
    String? locale,
    String? fallback,
    String? fields,
    String? populate,
  }) async {
    final response = await getDeliveryEntryWithHttpInfo(
      contentType,
      entryId,
      locale: locale,
      fallback: fallback,
      fields: fields,
      populate: populate,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'ListDeliveryEntries200ResponseAnyOf1',
      ) as ListDeliveryEntries200ResponseAnyOf1;
    }
    return null;
  }

  /// List entries of a content type
  ///
  /// Published entries with a delivery token, current drafts with a preview token. Trashed entries are never returned. For a `single` content type the response is the one entry object instead of a list, and a 404 when it has no entry.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] contentType (required):
  ///   `apiId` of the content type.
  ///
  /// * [String] locale:
  ///   Locale to resolve localized fields in. Defaults to the project default locale. `*` returns every localized field as its raw `{ <locale>: value }` map with no fallback applied, and the entry `locale` is then `*`. Any other value that is not a project locale is a 422 `UNKNOWN_LOCALE`.
  ///
  /// * [String] fallback:
  ///   Disables the fallback chain: a localized field missing in `locale` is returned as `null`.
  ///
  /// * [String] fields:
  ///   Comma-separated fields to return besides the system fields. A dot path keeps its first segment.
  ///
  /// * [String] populate:
  ///   Comma-separated relation and asset fields to expand into objects. Dot paths expand inside populated entries, up to 3 levels deep.
  ///
  /// * [Map<String, Map<String, String>>] filter:
  ///   Filters as `filter[<field>][<operator>]=<value>`, combined with AND. Operators: `eq`, `ne`, `in`, `nin`, `lt`, `lte`, `gt`, `gte`, `contains`, `startsWith`, `exists`; `in` and `nin` take comma-separated values. `<field>` is a field of the content type or `id`, `publishedAt`, `updatedAt`, `createdAt`. Localized fields are matched in `locale` (the project default locale when `locale=*`); relations match the related entry id. An unknown or `private` field is a 422 `UNKNOWN_FIELD`, an unknown operator a 422 `UNKNOWN_OPERATOR`.
  ///
  /// * [String] sort:
  ///   Comma-separated sort keys, applied in order, each prefixed with `-` for descending: `id`, `publishedAt`, `updatedAt`, `createdAt` or a field of the content type. Localized fields sort on `locale` (the project default locale when `locale=*`), without fallback; entries missing a field value sort last. Ties are broken by `id`. Defaults to `-publishedAt`. An unknown or `private` field is a 422 `UNKNOWN_FIELD` naming the field.
  ///
  /// * [String] q:
  ///   Full-text search over the entry content.
  ///
  /// * [int] skip:
  ///   Entries to skip.
  ///
  /// * [int] take:
  ///   Page size, at most 100.
  Future<Response> listDeliveryEntriesWithHttpInfo(
    String contentType, {
    String? locale,
    String? fallback,
    String? fields,
    String? populate,
    Map<String, Map<String, String>>? filter,
    String? sort,
    String? q,
    int? skip,
    int? take,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/content/{contentType}'
        .replaceAll('{contentType}', contentType);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (locale != null) {
      queryParams.addAll(_queryParams('', 'locale', locale));
    }
    if (fallback != null) {
      queryParams.addAll(_queryParams('', 'fallback', fallback));
    }
    if (fields != null) {
      queryParams.addAll(_queryParams('', 'fields', fields));
    }
    if (populate != null) {
      queryParams.addAll(_queryParams('', 'populate', populate));
    }
    if (filter != null) {
      queryParams.addAll(_queryParams('', 'filter', filter));
    }
    if (sort != null) {
      queryParams.addAll(_queryParams('', 'sort', sort));
    }
    if (q != null) {
      queryParams.addAll(_queryParams('', 'q', q));
    }
    if (skip != null) {
      queryParams.addAll(_queryParams('', 'skip', skip));
    }
    if (take != null) {
      queryParams.addAll(_queryParams('', 'take', take));
    }

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// List entries of a content type
  ///
  /// Published entries with a delivery token, current drafts with a preview token. Trashed entries are never returned. For a `single` content type the response is the one entry object instead of a list, and a 404 when it has no entry.
  ///
  /// Parameters:
  ///
  /// * [String] contentType (required):
  ///   `apiId` of the content type.
  ///
  /// * [String] locale:
  ///   Locale to resolve localized fields in. Defaults to the project default locale. `*` returns every localized field as its raw `{ <locale>: value }` map with no fallback applied, and the entry `locale` is then `*`. Any other value that is not a project locale is a 422 `UNKNOWN_LOCALE`.
  ///
  /// * [String] fallback:
  ///   Disables the fallback chain: a localized field missing in `locale` is returned as `null`.
  ///
  /// * [String] fields:
  ///   Comma-separated fields to return besides the system fields. A dot path keeps its first segment.
  ///
  /// * [String] populate:
  ///   Comma-separated relation and asset fields to expand into objects. Dot paths expand inside populated entries, up to 3 levels deep.
  ///
  /// * [Map<String, Map<String, String>>] filter:
  ///   Filters as `filter[<field>][<operator>]=<value>`, combined with AND. Operators: `eq`, `ne`, `in`, `nin`, `lt`, `lte`, `gt`, `gte`, `contains`, `startsWith`, `exists`; `in` and `nin` take comma-separated values. `<field>` is a field of the content type or `id`, `publishedAt`, `updatedAt`, `createdAt`. Localized fields are matched in `locale` (the project default locale when `locale=*`); relations match the related entry id. An unknown or `private` field is a 422 `UNKNOWN_FIELD`, an unknown operator a 422 `UNKNOWN_OPERATOR`.
  ///
  /// * [String] sort:
  ///   Comma-separated sort keys, applied in order, each prefixed with `-` for descending: `id`, `publishedAt`, `updatedAt`, `createdAt` or a field of the content type. Localized fields sort on `locale` (the project default locale when `locale=*`), without fallback; entries missing a field value sort last. Ties are broken by `id`. Defaults to `-publishedAt`. An unknown or `private` field is a 422 `UNKNOWN_FIELD` naming the field.
  ///
  /// * [String] q:
  ///   Full-text search over the entry content.
  ///
  /// * [int] skip:
  ///   Entries to skip.
  ///
  /// * [int] take:
  ///   Page size, at most 100.
  Future<ListDeliveryEntries200Response?> listDeliveryEntries(
    String contentType, {
    String? locale,
    String? fallback,
    String? fields,
    String? populate,
    Map<String, Map<String, String>>? filter,
    String? sort,
    String? q,
    int? skip,
    int? take,
  }) async {
    final response = await listDeliveryEntriesWithHttpInfo(
      contentType,
      locale: locale,
      fallback: fallback,
      fields: fields,
      populate: populate,
      filter: filter,
      sort: sort,
      q: q,
      skip: skip,
      take: take,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'ListDeliveryEntries200Response',
      ) as ListDeliveryEntries200Response;
    }
    return null;
  }
}
