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
