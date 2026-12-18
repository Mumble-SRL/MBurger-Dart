//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DeliveryContentType {
  /// Returns a new [DeliveryContentType] instance.
  DeliveryContentType({
    required this.apiId,
    required this.kind,
    this.name = const {},
    this.displayField,
    this.fields = const [],
  });

  String apiId;

  DeliveryContentTypeKindEnum kind;

  Map<String, String> name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? displayField;

  List<DeliveryFieldDefinition> fields;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeliveryContentType &&
          other.apiId == apiId &&
          other.kind == kind &&
          _deepEquality.equals(other.name, name) &&
          other.displayField == displayField &&
          _deepEquality.equals(other.fields, fields);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (apiId.hashCode) +
      (kind.hashCode) +
      (name.hashCode) +
      (displayField == null ? 0 : displayField!.hashCode) +
      (fields.hashCode);

  @override
  String toString() =>
      'DeliveryContentType[apiId=$apiId, kind=$kind, name=$name, displayField=$displayField, fields=$fields]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'apiId'] = this.apiId;
    json[r'kind'] = this.kind;
    json[r'name'] = this.name;
    if (this.displayField != null) {
      json[r'displayField'] = this.displayField;
    } else {
      json[r'displayField'] = null;
    }
    json[r'fields'] = this.fields;
    return json;
  }

  /// Returns a new [DeliveryContentType] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DeliveryContentType? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "DeliveryContentType[$key]" is missing from JSON.');
        });
        return true;
      }());

      return DeliveryContentType(
        apiId: mapValueOfType<String>(json, r'apiId')!,
        kind: DeliveryContentTypeKindEnum.fromJson(json[r'kind'])!,
        name: mapCastOfType<String, String>(json, r'name')!,
        displayField: mapValueOfType<String>(json, r'displayField'),
        fields: DeliveryFieldDefinition.listFromJson(json[r'fields']),
      );
    }
    return null;
  }

  static List<DeliveryContentType> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <DeliveryContentType>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DeliveryContentType.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DeliveryContentType> mapFromJson(dynamic json) {
    final map = <String, DeliveryContentType>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DeliveryContentType.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DeliveryContentType-objects as value to a dart map
  static Map<String, List<DeliveryContentType>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<DeliveryContentType>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DeliveryContentType.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'apiId',
    'kind',
    'name',
    'fields',
  };
}

class DeliveryContentTypeKindEnum {
  /// Instantiate a new enum with the provided [value].
  const DeliveryContentTypeKindEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const collection = DeliveryContentTypeKindEnum._(r'collection');
  static const single = DeliveryContentTypeKindEnum._(r'single');

  /// List of all possible values in this [enum][DeliveryContentTypeKindEnum].
  static const values = <DeliveryContentTypeKindEnum>[
    collection,
    single,
  ];

  static DeliveryContentTypeKindEnum? fromJson(dynamic value) =>
      DeliveryContentTypeKindEnumTypeTransformer().decode(value);

  static List<DeliveryContentTypeKindEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <DeliveryContentTypeKindEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DeliveryContentTypeKindEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [DeliveryContentTypeKindEnum] to String,
/// and [decode] dynamic data back to [DeliveryContentTypeKindEnum].
class DeliveryContentTypeKindEnumTypeTransformer {
  factory DeliveryContentTypeKindEnumTypeTransformer() =>
      _instance ??= const DeliveryContentTypeKindEnumTypeTransformer._();

  const DeliveryContentTypeKindEnumTypeTransformer._();

  String encode(DeliveryContentTypeKindEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a DeliveryContentTypeKindEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  DeliveryContentTypeKindEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'collection':
          return DeliveryContentTypeKindEnum.collection;
        case r'single':
          return DeliveryContentTypeKindEnum.single;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [DeliveryContentTypeKindEnumTypeTransformer] instance.
  static DeliveryContentTypeKindEnumTypeTransformer? _instance;
}
