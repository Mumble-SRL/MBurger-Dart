// Regenerates the Delivery API client in lib/api and fixes what the Dart
// OpenAPI generator gets wrong.
//
// Usage, from the package root:
//
//   fvm dart run tool/generate_api.dart
//
// Steps:
//   1. Rewrites `type: "null"` schemas in the spec as `nullable: true`.
//      `null` is not a type in OpenAPI 3.0: the generator maps it to a
//      `ModelNull` class it never writes, and the client does not compile.
//   2. Runs build_runner from a clean cache, so the generator always runs.
//   3. Checks that the generator actually wrote the client: it logs its own
//      failures without failing the build.
//   4. Deletes the generated test stubs in lib/api/test.
//   5. Replaces the model of `GET /api/v1/content/{contentType}`, whose
//      `anyOf` response the generator cannot represent, after checking that
//      the spec still has the shape the replacement handles.
//   6. Replaces the DeliveryEntry model, which drops the content fields the
//      spec allows as `additionalProperties`, after checking that the spec
//      still has the system fields the replacement declares.
//   7. Removes the debug asserts that reject null values of required keys:
//      they also fire for required keys the spec marks nullable, such as
//      `DeliveryEntry.publishedAt` of an unpublished entry. Fails if any
//      model still refers to `ModelNull`.
//   8. Fixes api_client.dart: awaits the streamed responses returned inside
//      `try`, so their network errors become an ApiException like every other
//      request's, and renames the generator's outdated
//      `deprecated_member_use_from_same_package` ignores.
//   9. Replaces ApiException, which keeps the raw response body as its
//      message, with one that reads the `ErrorEnvelope` of the body: its
//      `message` is the text of the errors, fit to show to a user.
//  10. Analyzes the client and fails on any issue, infos included.
//  11. Checks that every dependency of the generated client is declared in
//      the root pubspec.yaml.
//
// It exits with a non-zero code, and a message, at the first step that fails.

import 'dart:convert';
import 'dart:io';

import 'package:yaml/yaml.dart';

const String _specPath = 'assets/MBurger v2.openapi.json';
const String _clientDir = 'lib/api';
const String _modelDir = '$_clientDir/lib/model';
const String _listResponsePath =
    '$_modelDir/list_delivery_entries200_response.dart';
const String _entryPath = '$_modelDir/delivery_entry.dart';
const String _apiExceptionPath = '$_clientDir/lib/api_exception.dart';

Future<void> main() async {
  try {
    _step('Fixing null types in the spec');
    _fixNullTypesInSpec();

    final startedAt = DateTime.now();

    _step('Running build_runner');
    await _dart(<String>['run', 'build_runner', 'clean']);
    await _dart(<String>[
      'run',
      'build_runner',
      'build',
      '--delete-conflicting-outputs',
    ]);
    _checkClientWasGenerated(startedAt);

    final generatedTests = Directory('$_clientDir/test');
    if (generatedTests.existsSync()) {
      generatedTests.deleteSync(recursive: true);
    }

    _step('Fixing the list entries response');
    _checkListResponseSpec();
    File(_listResponsePath).writeAsStringSync(_listResponseModel);

    _step('Fixing the entry model');
    _checkEntrySpec();
    File(_entryPath).writeAsStringSync(_entryModel);

    _step('Fixing null asserts');
    _fixModels();

    _step('Fixing api_client.dart');
    _fixApiClient();

    _step('Replacing ApiException');
    _checkErrorSpec();
    File(_apiExceptionPath).writeAsStringSync(_apiExceptionModel);
    await _dart(<String>['format', '$_clientDir/lib']);

    _step('Analyzing the client');
    await _dart(<String>['analyze', '--fatal-infos', '$_clientDir/lib']);

    _step('Checking dependencies');
    _checkDependencies();

    _step('Done');
  } on _GenerationException catch (e) {
    stderr.writeln('\nERROR: ${e.message}');
    exitCode = 1;
  }
}

void _checkClientWasGenerated(DateTime startedAt) {
  final library = File('$_clientDir/lib/api.dart');
  if (!library.existsSync() || library.lastModifiedSync().isBefore(startedAt)) {
    throw const _GenerationException(
      'The generator did not write $_clientDir/lib/api.dart. '
      'Read the build_runner output above for the cause.',
    );
  }
  if (!File(_listResponsePath).existsSync()) {
    throw const _GenerationException(
      '$_listResponsePath was not generated: the list response schema was '
      'renamed or removed. Update tool/generate_api.dart.',
    );
  }
  if (!File(_entryPath).existsSync()) {
    throw const _GenerationException(
      '$_entryPath was not generated: the DeliveryEntry schema was renamed '
      'or removed. Update tool/generate_api.dart.',
    );
  }
}

/// Fails unless `DeliveryEntry` still has the system fields and required
/// keys [_entryModel] declares, and still allows additional properties: the
/// content fields that the generator drops and [_entryModel] keeps.
void _checkEntrySpec() {
  final spec =
      jsonDecode(File(_specPath).readAsStringSync()) as Map<String, dynamic>;
  final schema = _at(spec, <String>['components', 'schemas', 'DeliveryEntry']);

  const expectedFields = <String>[
    'id',
    'contentType',
    'locale',
    'locales',
    'publishedAt',
    'updatedAt',
  ];
  final properties = _at(schema, <String>['properties']);
  final required = _at(schema, <String>['required']);
  final additional = _at(schema, <String>['additionalProperties']);

  if (properties is! Map ||
      jsonEncode(properties.keys.toList()) != jsonEncode(expectedFields) ||
      jsonEncode(required) != jsonEncode(expectedFields) ||
      additional == null ||
      additional == false) {
    throw const _GenerationException(
      'The DeliveryEntry schema changed in the spec. Review _entryModel and '
      '_checkEntrySpec in tool/generate_api.dart before regenerating.',
    );
  }
}

/// Fails unless `ErrorEnvelope` still has the required `errors` list of
/// `ErrorItem`, each with a required string `message`: the shape
/// [_apiExceptionModel] reads.
void _checkErrorSpec() {
  final spec =
      jsonDecode(File(_specPath).readAsStringSync()) as Map<String, dynamic>;
  final schemas = _at(spec, <String>['components', 'schemas']);

  final errors =
      _at(schemas, <String>['ErrorEnvelope', 'properties', 'errors']);
  final envelopeRequired = _at(schemas, <String>['ErrorEnvelope', 'required']);
  final message = _at(schemas, <String>['ErrorItem', 'properties', 'message']);
  final itemRequired = _at(schemas, <String>['ErrorItem', 'required']);

  final isExpected = errors is Map &&
      errors['type'] == 'array' &&
      _at(errors, <String>['items', r'$ref']) ==
          '#/components/schemas/ErrorItem' &&
      envelopeRequired is List &&
      envelopeRequired.contains('errors') &&
      message is Map &&
      message['type'] == 'string' &&
      itemRequired is List &&
      itemRequired.contains('message');
  if (!isExpected) {
    throw const _GenerationException(
      'The ErrorEnvelope or ErrorItem schema changed in the spec. Review '
      '_apiExceptionModel and _checkErrorSpec in tool/generate_api.dart '
      'before regenerating.',
    );
  }
}

/// Fails unless the 200 response of the list endpoint is still `anyOf` a page
/// (`data` list plus `meta`) or a single entry (`data` object), the two
/// shapes [_listResponseModel] handles.
void _checkListResponseSpec() {
  final spec =
      jsonDecode(File(_specPath).readAsStringSync()) as Map<String, dynamic>;

  final schema = _at(spec, <String>[
    'paths',
    '/api/v1/content/{contentType}',
    'get',
    'responses',
    '200',
    'content',
    'application/json',
    'schema',
  ]);

  const entryRef = '#/components/schemas/DeliveryEntry';
  const metaRef = '#/components/schemas/PaginationMeta';
  const Object expectedVariants = <Object>[
    <String, Object>{
      'type': 'object',
      'properties': <String, Object>{
        'data': <String, Object>{
          'type': 'array',
          'items': <String, Object>{r'$ref': entryRef},
        },
        'meta': <String, Object>{r'$ref': metaRef},
      },
      'required': <String>['data', 'meta'],
    },
    <String, Object>{
      'type': 'object',
      'properties': <String, Object>{
        'data': <String, Object>{r'$ref': entryRef},
      },
      'required': <String>['data'],
    },
  ];

  final variants = _at(schema, <String>['anyOf']);
  if (jsonEncode(variants) != jsonEncode(expectedVariants)) {
    throw const _GenerationException(
      'The 200 response of GET /api/v1/content/{contentType} changed in the '
      'spec. Review _listResponseModel and _checkListResponseSpec in '
      'tool/generate_api.dart before regenerating.',
    );
  }
}

/// Fixes the generator's ApiClient. A fix whose code the generator no longer
/// emits is skipped: the analysis that follows reports anything left.
void _fixApiClient() {
  final file = File('$_clientDir/lib/api_client.dart');
  final fixed = file
      .readAsStringSync()
      // Without `await`, an error of the response stream escapes the
      // `on SocketException`/`on ClientException` handlers around it.
      .replaceAll(
        'return Response.fromStream(response);',
        'return await Response.fromStream(response);',
      )
      // Current Dart reports deprecated members of the same package under
      // `deprecated_member_use`.
      .replaceAll(
        '// ignore: deprecated_member_use_from_same_package',
        '// ignore: deprecated_member_use',
      );
  file.writeAsStringSync(fixed);
}

/// Rewrites every `{"type": "null"}` schema of the spec as
/// `{"nullable": true}`, the OpenAPI 3.0 form of "always null", which the
/// generator maps to `Object?`. The file is written back only if it changed,
/// in its own format: JSON indented by two spaces.
void _fixNullTypesInSpec() {
  final file = File(_specPath);
  final spec = jsonDecode(file.readAsStringSync());

  var fixes = 0;
  void visit(Object? node) {
    if (node is Map<String, dynamic>) {
      if (node['type'] == 'null') {
        node
          ..remove('type')
          ..['nullable'] = true;
        fixes++;
      }
      node.values.forEach(visit);
    } else if (node is List) {
      node.forEach(visit);
    }
  }

  visit(spec);
  if (fixes > 0) {
    file.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(spec));
  }
  stdout.writeln('$fixes schema(s) fixed.');
}

/// Applies the fixes that hold for every model, then checks that no
/// reference to the missing `ModelNull` class is left.
void _fixModels() {
  final models = Directory(_modelDir)
      .listSync()
      .whereType<File>()
      .where((file) => file.path.endsWith('.dart'));

  for (final model in models) {
    final source = model.readAsStringSync();
    var fixed = source;

    // The presence check of required keys stays; the non-null check goes.
    fixed = fixed.replaceAll(
      RegExp(
        r'\n *assert\(json\[key\] != null,'
        r'''\s*'Required key "\w+\[\$key\]" has a null value in JSON\.'\);''',
      ),
      '',
    );

    if (fixed.contains('ModelNull')) {
      throw _GenerationException(
        '${model.path} uses the missing ModelNull class: a `null` type '
        'reached the generator in a form _fixNullTypesInSpec does not fix.',
      );
    }
    if (fixed != source) {
      model.writeAsStringSync(fixed);
    }
  }
}

/// The value at [path] inside nested JSON maps, or null if any key is missing.
Object? _at(Object? json, List<String> path) {
  var node = json;
  for (final key in path) {
    if (node is! Map) return null;
    node = node[key];
  }
  return node;
}

/// Fails if the generated client imports a package that the root
/// pubspec.yaml does not declare under `dependencies`.
void _checkDependencies() {
  final clientPubspec =
      loadYaml(File('$_clientDir/pubspec.yaml').readAsStringSync()) as YamlMap;
  final rootPubspec =
      loadYaml(File('pubspec.yaml').readAsStringSync()) as YamlMap;

  final required = (clientPubspec['dependencies'] as YamlMap? ?? YamlMap())
      .keys
      .cast<String>();
  final declared = (rootPubspec['dependencies'] as YamlMap? ?? YamlMap())
      .keys
      .cast<String>()
      .toSet();

  final missing = required.where((name) => !declared.contains(name)).toList();
  if (missing.isNotEmpty) {
    throw _GenerationException(
      'The generated client needs packages missing from pubspec.yaml: '
      '${missing.join(', ')}. Add them with '
      '`fvm flutter pub add ${missing.join(' ')}`.',
    );
  }
}

Future<void> _dart(List<String> arguments) =>
    _run(Platform.resolvedExecutable, arguments);

Future<void> _run(String executable, List<String> arguments) async {
  final process = await Process.start(
    executable,
    arguments,
    mode: ProcessStartMode.inheritStdio,
  );
  final code = await process.exitCode;
  if (code != 0) {
    throw _GenerationException(
      '`$executable ${arguments.join(' ')}` exited with code $code.',
    );
  }
}

void _step(String message) => stdout.writeln('\n==> $message');

class _GenerationException implements Exception {
  const _GenerationException(this.message);

  final String message;
}

/// Replaces the generated `ListDeliveryEntries200Response`.
///
/// The spec returns either a page or, for a `single` content type, one entry.
/// The generator keeps only the first variant's `meta` and the second
/// variant's `data`, so it reads a page's list as one entry and fails. Here
/// `data` is always a list and `meta` is null for a `single` content type.
const String _listResponseModel = r'''
//
// AUTO-GENERATED FILE, DO NOT MODIFY!
// Replaced by tool/generate_api.dart: edit it there.
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// A page of entries, or the entry of a `single` content type.
class ListDeliveryEntries200Response {
  /// Returns a new [ListDeliveryEntries200Response] instance.
  ListDeliveryEntries200Response({
    this.data = const [],
    this.meta,
  });

  /// The entries of the page, or the only entry of a `single` content type.
  List<DeliveryEntry> data;

  /// Pagination of the page; null for a `single` content type.
  PaginationMeta? meta;

  /// Whether this is the entry of a `single` content type rather than a page.
  bool get isSingle => meta == null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ListDeliveryEntries200Response &&
          _deepEquality.equals(other.data, data) &&
          other.meta == meta;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (data.hashCode) + (meta == null ? 0 : meta!.hashCode);

  @override
  String toString() => 'ListDeliveryEntries200Response[data=$data, meta=$meta]';

  /// Serializes back to the shape the API returned.
  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (isSingle && data.length == 1) {
      json[r'data'] = data.first;
    } else {
      json[r'data'] = data;
      json[r'meta'] = meta;
    }
    return json;
  }

  /// Returns a new [ListDeliveryEntries200Response] instance and imports its values from
  /// [value] if it's a [Map] whose `data` is a list or an object, null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ListDeliveryEntries200Response? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ListDeliveryEntries200Response[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ListDeliveryEntries200Response[$key]" has a null value in JSON.');
        });
        return true;
      }());

      final Object? rawData = json[r'data'];
      if (rawData is List) {
        return ListDeliveryEntries200Response(
          data: DeliveryEntry.listFromJson(rawData, growable: true),
          meta: PaginationMeta.fromJson(json[r'meta']),
        );
      }
      if (rawData is Map) {
        final DeliveryEntry? entry = DeliveryEntry.fromJson(rawData);
        return ListDeliveryEntries200Response(
          data: [if (entry != null) entry],
        );
      }
    }
    return null;
  }

  static List<ListDeliveryEntries200Response> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ListDeliveryEntries200Response>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ListDeliveryEntries200Response.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ListDeliveryEntries200Response> mapFromJson(dynamic json) {
    final map = <String, ListDeliveryEntries200Response>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ListDeliveryEntries200Response.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ListDeliveryEntries200Response-objects as value to a dart map
  static Map<String, List<ListDeliveryEntries200Response>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ListDeliveryEntries200Response>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ListDeliveryEntries200Response.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  /// `meta` is present only for a page.
  static const requiredKeys = <String>{
    'data',
  };
}
''';

/// Replaces the generated `DeliveryEntry`.
///
/// The spec returns the system fields plus the fields of the content type at
/// top level (`additionalProperties`). The generator ignores
/// `additionalProperties` and drops the content fields; here they are kept
/// in `DeliveryEntry.fields`.
const String _entryModel = r'''
//
// AUTO-GENERATED FILE, DO NOT MODIFY!
// Replaced by tool/generate_api.dart: edit it there.
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// An entry: its system fields, plus the fields of its content type in
/// [fields].
class DeliveryEntry {
  /// Returns a new [DeliveryEntry] instance.
  DeliveryEntry({
    required this.id,
    required this.contentType,
    required this.locale,
    this.locales = const [],
    required this.publishedAt,
    required this.updatedAt,
    this.fields = const {},
  });

  String id;

  /// `apiId` of the content type.
  String contentType;

  /// Locale the values were resolved in, or `*` when the request asked for `locale=*` and localized fields are raw maps.
  String locale;

  /// Project locales in which every required field of the entry has a value. A required non-localized field with a value counts for every locale; an entry without required fields lists every project locale.
  List<String> locales;

  String? publishedAt;

  String updatedAt;

  /// The fields of the content type, keyed by field `apiId`, as the API
  /// returned them: every key of the entry that is not a system field.
  ///
  /// Localized fields hold the value of the requested locale, or the
  /// `{ <locale>: value }` map with `locale=*`. Relations are entry ids and
  /// assets `{ id, focalPoint?, crop? }`, unless listed in `populate`, which
  /// replaces them with the related entry or the asset object.
  Map<String, dynamic> fields;

  /// The value of the content type field [key], or null if the entry does
  /// not have it.
  dynamic operator [](String key) => fields[key];

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeliveryEntry &&
          other.id == id &&
          other.contentType == contentType &&
          other.locale == locale &&
          _deepEquality.equals(other.locales, locales) &&
          other.publishedAt == publishedAt &&
          other.updatedAt == updatedAt &&
          _deepEquality.equals(other.fields, fields);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (contentType.hashCode) +
      (locale.hashCode) +
      _deepEquality.hash(locales) +
      (publishedAt == null ? 0 : publishedAt!.hashCode) +
      (updatedAt.hashCode) +
      _deepEquality.hash(fields);

  @override
  String toString() =>
      'DeliveryEntry[id=$id, contentType=$contentType, locale=$locale, locales=$locales, publishedAt=$publishedAt, updatedAt=$updatedAt, fields=$fields]';

  /// Serializes back to the shape the API returned, content fields at top
  /// level.
  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{...fields};
    json[r'id'] = id;
    json[r'contentType'] = contentType;
    json[r'locale'] = locale;
    json[r'locales'] = locales;
    json[r'publishedAt'] = publishedAt;
    json[r'updatedAt'] = updatedAt;
    return json;
  }

  /// Returns a new [DeliveryEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DeliveryEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "DeliveryEntry[$key]" is missing from JSON.');
        });
        return true;
      }());

      return DeliveryEntry(
        id: mapValueOfType<String>(json, r'id')!,
        contentType: mapValueOfType<String>(json, r'contentType')!,
        locale: mapValueOfType<String>(json, r'locale')!,
        locales: json[r'locales'] is Iterable
            ? (json[r'locales'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        publishedAt: mapValueOfType<String>(json, r'publishedAt'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt')!,
        fields: Map<String, dynamic>.unmodifiable(<String, dynamic>{
          for (final entry in json.entries)
            if (!requiredKeys.contains(entry.key)) entry.key: entry.value,
        }),
      );
    }
    return null;
  }

  static List<DeliveryEntry> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <DeliveryEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DeliveryEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DeliveryEntry> mapFromJson(dynamic json) {
    final map = <String, DeliveryEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DeliveryEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DeliveryEntry-objects as value to a dart map
  static Map<String, List<DeliveryEntry>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<DeliveryEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DeliveryEntry.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The system keys: required in every entry, and never content fields.
  static const requiredKeys = <String>{
    'id',
    'contentType',
    'locale',
    'locales',
    'publishedAt',
    'updatedAt',
  };
}
''';

/// Replaces the generated `ApiException`.
///
/// The generated one keeps the raw response body as its `message`, so the
/// error text sits inside the JSON of an `ErrorEnvelope`. This one keeps the
/// body in `body` and makes `message` the text of the envelope's errors.
const String _apiExceptionModel = r'''
//
// AUTO-GENERATED FILE, DO NOT MODIFY!
// Replaced by tool/generate_api.dart: edit it there.
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// A failed request: an error response of the API, or a request that never
/// got one.
class ApiException implements Exception {
  /// Builds the exception of a response with status [code].
  ///
  /// [body] is the response body, or the client's own description of the
  /// failure. When it is an `ErrorEnvelope`, [message] is the text of its
  /// errors and [errors] holds them.
  ApiException(this.code, String? body)
      : body = body,
        innerException = null,
        stackTrace = null,
        errors = _errorsOf(body),
        message = _messageOf(code, body);

  /// Builds the exception of a request that failed with [innerException].
  ApiException.withInner(
    this.code,
    String? body,
    this.innerException,
    this.stackTrace,
  )   : body = body,
        errors = _errorsOf(body),
        message = _messageOf(code, body);

  /// The HTTP status of the response; 400 when no response arrived.
  final int code;

  /// Text that can be shown to the user, never empty: the messages of the
  /// API's errors, one per line; else a short plain-text body, such as the
  /// client's own description of the failure; else a description of [code].
  final String message;

  /// The raw response body, or the client's own description of the failure.
  final String? body;

  /// The errors of the API's `ErrorEnvelope`; empty when the body is not one.
  final List<ErrorItem> errors;

  /// The error that stopped the request, when it never got a response.
  final Exception? innerException;

  /// Where [innerException] was thrown.
  final StackTrace? stackTrace;

  @override
  String toString() => innerException == null
      ? 'ApiException $code: $message'
      : 'ApiException $code: $message (Inner exception: $innerException)';

  /// The longest body [message] shows as it is.
  static const int _maxPlainTextLength = 300;

  /// The `errors` list of [body], or null when [body] is not JSON with one.
  static List<dynamic>? _rawErrorsOf(String? body) {
    if (body == null || body.isEmpty) {
      return null;
    }
    final Object? json;
    try {
      json = jsonDecode(body);
    } on FormatException {
      return null;
    }
    if (json is! Map) {
      return null;
    }
    final errors = json['errors'];
    return errors is List ? errors : null;
  }

  static List<ErrorItem> _errorsOf(String? body) {
    final rawErrors = _rawErrorsOf(body) ?? const <dynamic>[];
    return <ErrorItem>[
      for (final raw in rawErrors)
        // ErrorItem.fromJson throws on a missing message or an unknown code.
        if (raw is Map &&
            raw['message'] is String &&
            ErrorItemCodeEnum.fromJson(raw['code']) != null)
          ErrorItem.fromJson(raw)!,
    ];
  }

  static String _messageOf(int code, String? body) {
    final messages = <String>[
      for (final raw in _rawErrorsOf(body) ?? const <dynamic>[])
        if (raw is Map && raw['message'] is String)
          (raw['message'] as String).trim(),
    ]..removeWhere((message) => message.isEmpty);
    if (messages.isNotEmpty) {
      return messages.join('\n');
    }
    final text = body?.trim() ?? '';
    if (_isPlainText(text)) {
      return text;
    }
    return _statusMessage(code);
  }

  /// Whether [text] reads as a message: not empty, not too long, and neither
  /// JSON nor markup, such as the HTML error page of a proxy.
  static bool _isPlainText(String text) =>
      text.isNotEmpty &&
      text.length <= _maxPlainTextLength &&
      !text.startsWith('{') &&
      !text.startsWith('[') &&
      !text.startsWith('<');

  static String _statusMessage(int code) {
    switch (code) {
      case HttpStatus.badRequest:
        return 'The request is not valid.';
      case HttpStatus.unauthorized:
        return 'Authentication required.';
      case HttpStatus.forbidden:
        return 'Access denied.';
      case HttpStatus.notFound:
        return 'Not found.';
      case HttpStatus.requestTimeout:
      case HttpStatus.gatewayTimeout:
        return 'The server took too long to respond.';
      case HttpStatus.unprocessableEntity:
        return 'The request is not valid.';
      case HttpStatus.tooManyRequests:
        return 'Too many requests. Try again later.';
      case HttpStatus.badGateway:
      case HttpStatus.serviceUnavailable:
        return 'The service is unavailable. Try again later.';
    }
    if (code >= HttpStatus.internalServerError) {
      return 'The server ran into an error. Try again later.';
    }
    return 'The request failed with status $code.';
  }
}
''';
