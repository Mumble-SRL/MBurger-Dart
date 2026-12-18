//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ListDeliveryEntries200ResponseAnyOf1 {
  /// Returns a new [ListDeliveryEntries200ResponseAnyOf1] instance.
  ListDeliveryEntries200ResponseAnyOf1({
    required this.data,
  });

  DeliveryEntry data;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ListDeliveryEntries200ResponseAnyOf1 && other.data == data;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (data.hashCode);

  @override
  String toString() => 'ListDeliveryEntries200ResponseAnyOf1[data=$data]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'data'] = this.data;
    return json;
  }

  /// Returns a new [ListDeliveryEntries200ResponseAnyOf1] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ListDeliveryEntries200ResponseAnyOf1? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ListDeliveryEntries200ResponseAnyOf1[$key]" is missing from JSON.');
        });
        return true;
      }());

      return ListDeliveryEntries200ResponseAnyOf1(
        data: DeliveryEntry.fromJson(json[r'data'])!,
      );
    }
    return null;
  }

  static List<ListDeliveryEntries200ResponseAnyOf1> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ListDeliveryEntries200ResponseAnyOf1>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ListDeliveryEntries200ResponseAnyOf1.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ListDeliveryEntries200ResponseAnyOf1> mapFromJson(
      dynamic json) {
    final map = <String, ListDeliveryEntries200ResponseAnyOf1>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value =
            ListDeliveryEntries200ResponseAnyOf1.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ListDeliveryEntries200ResponseAnyOf1-objects as value to a dart map
  static Map<String, List<ListDeliveryEntries200ResponseAnyOf1>>
      mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ListDeliveryEntries200ResponseAnyOf1>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ListDeliveryEntries200ResponseAnyOf1.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'data',
  };
}
