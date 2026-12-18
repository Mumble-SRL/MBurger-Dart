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
//   6. Removes the debug asserts that reject null values of required keys:
//      they also fire for required keys the spec marks nullable, such as
//      `DeliveryEntry.publishedAt` of an unpublished entry. Fails if any
//      model still refers to `ModelNull`.
//   7. Fixes api_client.dart: awaits the streamed responses returned inside
//      `try`, so their network errors become an ApiException like every other
//      request's, and renames the generator's outdated
//      `deprecated_member_use_from_same_package` ignores.
//   8. Analyzes the client and fails on any issue, infos included.
//   9. Checks that every dependency of the generated client is declared in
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

    _step('Fixing null asserts');
    _fixModels();

    _step('Fixing api_client.dart');
    _fixApiClient();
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
