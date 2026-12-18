//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

library openapi.api;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'api_client.dart';
part 'api_helper.dart';
part 'api_exception.dart';
part 'auth/authentication.dart';
part 'auth/api_key_auth.dart';
part 'auth/oauth.dart';
part 'auth/http_basic_auth.dart';
part 'auth/http_bearer_auth.dart';

part 'api/content_api.dart';
part 'api/schema_api.dart';
part 'api/system_api.dart';

part 'model/delivery_component.dart';
part 'model/delivery_content_type.dart';
part 'model/delivery_entry.dart';
part 'model/delivery_field_definition.dart';
part 'model/error_envelope.dart';
part 'model/error_item.dart';
part 'model/get_delivery_health200_response.dart';
part 'model/get_delivery_health200_response_data.dart';
part 'model/get_delivery_schema200_response.dart';
part 'model/get_delivery_schema200_response_data.dart';
part 'model/list_delivery_entries200_response.dart';
part 'model/list_delivery_entries200_response_any_of.dart';
part 'model/list_delivery_entries200_response_any_of1.dart';
part 'model/pagination_meta.dart';

/// An [ApiClient] instance that uses the default values obtained from
/// the OpenAPI specification file.
var defaultApiClient = ApiClient();

const _delimiters = {'csv': ',', 'ssv': ' ', 'tsv': '\t', 'pipes': '|'};
const _dateEpochMarker = 'epoch';
const _deepEquality = DeepCollectionEquality();
final _dateFormatter = DateFormat('yyyy-MM-dd');
final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

bool _isEpochMarker(String? pattern) =>
    pattern == _dateEpochMarker || pattern == '/$_dateEpochMarker/';
