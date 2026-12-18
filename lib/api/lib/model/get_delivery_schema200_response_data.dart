//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class GetDeliverySchema200ResponseData {
  /// Returns a new [GetDeliverySchema200ResponseData] instance.
  GetDeliverySchema200ResponseData({
    this.contentTypes = const [],
    this.components = const [],
  });

  List<DeliveryContentType> contentTypes;

  List<DeliveryComponent> components;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetDeliverySchema200ResponseData &&
          _deepEquality.equals(other.contentTypes, contentTypes) &&
          _deepEquality.equals(other.components, components);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (contentTypes.hashCode) + (components.hashCode);

  @override
  String toString() =>
      'GetDeliverySchema200ResponseData[contentTypes=$contentTypes, components=$components]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'contentTypes'] = this.contentTypes;
    json[r'components'] = this.components;
    return json;
  }

  /// Returns a new [GetDeliverySchema200ResponseData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static GetDeliverySchema200ResponseData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "GetDeliverySchema200ResponseData[$key]" is missing from JSON.');
        });
        return true;
      }());

      return GetDeliverySchema200ResponseData(
        contentTypes: DeliveryContentType.listFromJson(json[r'contentTypes']),
        components: DeliveryComponent.listFromJson(json[r'components']),
      );
    }
    return null;
  }

  static List<GetDeliverySchema200ResponseData> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <GetDeliverySchema200ResponseData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = GetDeliverySchema200ResponseData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, GetDeliverySchema200ResponseData> mapFromJson(
      dynamic json) {
    final map = <String, GetDeliverySchema200ResponseData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = GetDeliverySchema200ResponseData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of GetDeliverySchema200ResponseData-objects as value to a dart map
  static Map<String, List<GetDeliverySchema200ResponseData>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<GetDeliverySchema200ResponseData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = GetDeliverySchema200ResponseData.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'contentTypes',
    'components',
  };
}
