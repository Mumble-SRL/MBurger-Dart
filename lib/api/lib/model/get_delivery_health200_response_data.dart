//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class GetDeliveryHealth200ResponseData {
  /// Returns a new [GetDeliveryHealth200ResponseData] instance.
  GetDeliveryHealth200ResponseData({
    required this.status,
    required this.stage,
  });

  GetDeliveryHealth200ResponseDataStatusEnum status;

  String stage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetDeliveryHealth200ResponseData &&
          other.status == status &&
          other.stage == stage;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (status.hashCode) + (stage.hashCode);

  @override
  String toString() =>
      'GetDeliveryHealth200ResponseData[status=$status, stage=$stage]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'status'] = this.status;
    json[r'stage'] = this.stage;
    return json;
  }

  /// Returns a new [GetDeliveryHealth200ResponseData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static GetDeliveryHealth200ResponseData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "GetDeliveryHealth200ResponseData[$key]" is missing from JSON.');
        });
        return true;
      }());

      return GetDeliveryHealth200ResponseData(
        status: GetDeliveryHealth200ResponseDataStatusEnum.fromJson(
            json[r'status'])!,
        stage: mapValueOfType<String>(json, r'stage')!,
      );
    }
    return null;
  }

  static List<GetDeliveryHealth200ResponseData> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <GetDeliveryHealth200ResponseData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = GetDeliveryHealth200ResponseData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, GetDeliveryHealth200ResponseData> mapFromJson(
      dynamic json) {
    final map = <String, GetDeliveryHealth200ResponseData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = GetDeliveryHealth200ResponseData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of GetDeliveryHealth200ResponseData-objects as value to a dart map
  static Map<String, List<GetDeliveryHealth200ResponseData>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<GetDeliveryHealth200ResponseData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = GetDeliveryHealth200ResponseData.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'status',
    'stage',
  };
}

class GetDeliveryHealth200ResponseDataStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const GetDeliveryHealth200ResponseDataStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const ok = GetDeliveryHealth200ResponseDataStatusEnum._(r'ok');

  /// List of all possible values in this [enum][GetDeliveryHealth200ResponseDataStatusEnum].
  static const values = <GetDeliveryHealth200ResponseDataStatusEnum>[
    ok,
  ];

  static GetDeliveryHealth200ResponseDataStatusEnum? fromJson(dynamic value) =>
      GetDeliveryHealth200ResponseDataStatusEnumTypeTransformer().decode(value);

  static List<GetDeliveryHealth200ResponseDataStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <GetDeliveryHealth200ResponseDataStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = GetDeliveryHealth200ResponseDataStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [GetDeliveryHealth200ResponseDataStatusEnum] to String,
/// and [decode] dynamic data back to [GetDeliveryHealth200ResponseDataStatusEnum].
class GetDeliveryHealth200ResponseDataStatusEnumTypeTransformer {
  factory GetDeliveryHealth200ResponseDataStatusEnumTypeTransformer() =>
      _instance ??=
          const GetDeliveryHealth200ResponseDataStatusEnumTypeTransformer._();

  const GetDeliveryHealth200ResponseDataStatusEnumTypeTransformer._();

  String encode(GetDeliveryHealth200ResponseDataStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a GetDeliveryHealth200ResponseDataStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  GetDeliveryHealth200ResponseDataStatusEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'ok':
          return GetDeliveryHealth200ResponseDataStatusEnum.ok;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [GetDeliveryHealth200ResponseDataStatusEnumTypeTransformer] instance.
  static GetDeliveryHealth200ResponseDataStatusEnumTypeTransformer? _instance;
}
