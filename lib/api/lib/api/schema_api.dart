//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SchemaApi {
  SchemaApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get the content model
  ///
  /// The content types and components of the token environment, without `private` fields. Use it to generate typed clients or to render content generically.
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> getDeliverySchemaWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/schema';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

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

  /// Get the content model
  ///
  /// The content types and components of the token environment, without `private` fields. Use it to generate typed clients or to render content generically.
  Future<GetDeliverySchema200Response?> getDeliverySchema() async {
    final response = await getDeliverySchemaWithHttpInfo();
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
        'GetDeliverySchema200Response',
      ) as GetDeliverySchema200Response;
    }
    return null;
  }
}
