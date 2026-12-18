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
