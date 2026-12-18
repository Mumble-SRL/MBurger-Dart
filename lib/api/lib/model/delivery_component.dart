//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DeliveryComponent {
  /// Returns a new [DeliveryComponent] instance.
  DeliveryComponent({
    required this.apiId,
    this.fields = const [],
  });

  String apiId;

  List<DeliveryFieldDefinition> fields;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeliveryComponent &&
          other.apiId == apiId &&
          _deepEquality.equals(other.fields, fields);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (apiId.hashCode) + (fields.hashCode);

  @override
  String toString() => 'DeliveryComponent[apiId=$apiId, fields=$fields]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'apiId'] = this.apiId;
    json[r'fields'] = this.fields;
    return json;
  }

  /// Returns a new [DeliveryComponent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DeliveryComponent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "DeliveryComponent[$key]" is missing from JSON.');
        });
        return true;
      }());

      return DeliveryComponent(
        apiId: mapValueOfType<String>(json, r'apiId')!,
        fields: DeliveryFieldDefinition.listFromJson(json[r'fields']),
      );
    }
    return null;
  }

  static List<DeliveryComponent> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <DeliveryComponent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DeliveryComponent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DeliveryComponent> mapFromJson(dynamic json) {
    final map = <String, DeliveryComponent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DeliveryComponent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DeliveryComponent-objects as value to a dart map
  static Map<String, List<DeliveryComponent>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<DeliveryComponent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DeliveryComponent.listFromJson(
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
    'fields',
  };
}
