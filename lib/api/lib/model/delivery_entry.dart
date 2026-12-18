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
