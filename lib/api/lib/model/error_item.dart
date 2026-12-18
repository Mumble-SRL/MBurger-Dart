//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ErrorItem {
  /// Returns a new [ErrorItem] instance.
  ErrorItem({
    required this.message,
    required this.code,
    this.reason,
    this.field,
    this.locale,
  });

  String message;

  ErrorItemCodeEnum code;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? reason;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? field;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? locale;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ErrorItem &&
          other.message == message &&
          other.code == code &&
          other.reason == reason &&
          other.field == field &&
          other.locale == locale;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (message.hashCode) +
      (code.hashCode) +
      (reason == null ? 0 : reason!.hashCode) +
      (field == null ? 0 : field!.hashCode) +
      (locale == null ? 0 : locale!.hashCode);

  @override
  String toString() =>
      'ErrorItem[message=$message, code=$code, reason=$reason, field=$field, locale=$locale]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'message'] = this.message;
    json[r'code'] = this.code;
    if (this.reason != null) {
      json[r'reason'] = this.reason;
    } else {
      json[r'reason'] = null;
    }
    if (this.field != null) {
      json[r'field'] = this.field;
    } else {
      json[r'field'] = null;
    }
    if (this.locale != null) {
      json[r'locale'] = this.locale;
    } else {
      json[r'locale'] = null;
    }
    return json;
  }

  /// Returns a new [ErrorItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ErrorItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ErrorItem[$key]" is missing from JSON.');
        });
        return true;
      }());

      return ErrorItem(
        message: mapValueOfType<String>(json, r'message')!,
        code: ErrorItemCodeEnum.fromJson(json[r'code'])!,
        reason: mapValueOfType<String>(json, r'reason'),
        field: mapValueOfType<String>(json, r'field'),
        locale: mapValueOfType<String>(json, r'locale'),
      );
    }
    return null;
  }

  static List<ErrorItem> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ErrorItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ErrorItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ErrorItem> mapFromJson(dynamic json) {
    final map = <String, ErrorItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ErrorItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ErrorItem-objects as value to a dart map
  static Map<String, List<ErrorItem>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ErrorItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ErrorItem.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'message',
    'code',
  };
}

class ErrorItemCodeEnum {
  /// Instantiate a new enum with the provided [value].
  const ErrorItemCodeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const VALIDATION_ERROR = ErrorItemCodeEnum._(r'VALIDATION_ERROR');
  static const NOT_FOUND = ErrorItemCodeEnum._(r'NOT_FOUND');
  static const UNAUTHORIZED = ErrorItemCodeEnum._(r'UNAUTHORIZED');
  static const FORBIDDEN = ErrorItemCodeEnum._(r'FORBIDDEN');
  static const CONFLICT = ErrorItemCodeEnum._(r'CONFLICT');
  static const QUOTA_EXCEEDED = ErrorItemCodeEnum._(r'QUOTA_EXCEEDED');
  static const RATE_LIMITED = ErrorItemCodeEnum._(r'RATE_LIMITED');
  static const RESPONSE_TOO_LARGE = ErrorItemCodeEnum._(r'RESPONSE_TOO_LARGE');
  static const INTERNAL = ErrorItemCodeEnum._(r'INTERNAL');
  static const GONE = ErrorItemCodeEnum._(r'GONE');

  /// List of all possible values in this [enum][ErrorItemCodeEnum].
  static const values = <ErrorItemCodeEnum>[
    VALIDATION_ERROR,
    NOT_FOUND,
    UNAUTHORIZED,
    FORBIDDEN,
    CONFLICT,
    QUOTA_EXCEEDED,
    RATE_LIMITED,
    RESPONSE_TOO_LARGE,
    INTERNAL,
    GONE,
  ];

  static ErrorItemCodeEnum? fromJson(dynamic value) =>
      ErrorItemCodeEnumTypeTransformer().decode(value);

  static List<ErrorItemCodeEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ErrorItemCodeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ErrorItemCodeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ErrorItemCodeEnum] to String,
/// and [decode] dynamic data back to [ErrorItemCodeEnum].
class ErrorItemCodeEnumTypeTransformer {
  factory ErrorItemCodeEnumTypeTransformer() =>
      _instance ??= const ErrorItemCodeEnumTypeTransformer._();

  const ErrorItemCodeEnumTypeTransformer._();

  String encode(ErrorItemCodeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ErrorItemCodeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ErrorItemCodeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'VALIDATION_ERROR':
          return ErrorItemCodeEnum.VALIDATION_ERROR;
        case r'NOT_FOUND':
          return ErrorItemCodeEnum.NOT_FOUND;
        case r'UNAUTHORIZED':
          return ErrorItemCodeEnum.UNAUTHORIZED;
        case r'FORBIDDEN':
          return ErrorItemCodeEnum.FORBIDDEN;
        case r'CONFLICT':
          return ErrorItemCodeEnum.CONFLICT;
        case r'QUOTA_EXCEEDED':
          return ErrorItemCodeEnum.QUOTA_EXCEEDED;
        case r'RATE_LIMITED':
          return ErrorItemCodeEnum.RATE_LIMITED;
        case r'RESPONSE_TOO_LARGE':
          return ErrorItemCodeEnum.RESPONSE_TOO_LARGE;
        case r'INTERNAL':
          return ErrorItemCodeEnum.INTERNAL;
        case r'GONE':
          return ErrorItemCodeEnum.GONE;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ErrorItemCodeEnumTypeTransformer] instance.
  static ErrorItemCodeEnumTypeTransformer? _instance;
}
