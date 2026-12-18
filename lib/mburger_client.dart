import 'package:http/http.dart' as http;
import 'package:mburger/api/lib/api.dart';
import 'package:mburger/mburger_content_api.dart';

/// The MBurger environments the client can talk to.
enum MBurgerEnvironment {
  /// The development environment.
  develop('https://content-dev.mburger.app'),

  /// The production environment.
  ///
  /// Temporarily the same host as [develop], until production is live.
  // TODO(LO): Update the production URL when the production environment is live
  production('https://content-dev.mburger.app');

  const MBurgerEnvironment(this.baseUrl);

  /// The base URL every Delivery API path is appended to.
  final String baseUrl;
}

/// Entry point to the MBurger Delivery API.
///
/// Configures the generated [ApiClient] for an [environment] and a delivery
/// or preview token, and exposes the generated APIs:
///
/// ```dart
/// final mburger = MBurgerClient(token: deliveryToken);
/// final page = await mburger.content.listDeliveryEntries('bottle');
/// ```
class MBurgerClient {
  /// Creates a client for [environment] that authenticates with [token], a
  /// `mb_delivery_*` or `mb_preview_*` token.
  ///
  /// [httpClient] replaces the default HTTP client, for example to add
  /// logging or to mock responses in tests.
  MBurgerClient({
    required String token,
    this.environment = MBurgerEnvironment.production,
    http.Client? httpClient,
  }) : apiClient = ApiClient(
          basePath: environment.baseUrl,
          authentication: HttpBearerAuth()..accessToken = token,
        ) {
    if (token.trim().isEmpty) {
      throw ArgumentError.value(token, 'token', 'must not be empty');
    }
    if (httpClient != null) {
      apiClient.client = httpClient;
    }
  }

  /// The environment this client talks to.
  final MBurgerEnvironment environment;

  /// The generated client every API below sends its requests through.
  final ApiClient apiClient;

  /// Entries of the content types.
  late final MBurgerContentApi content =
      MBurgerContentApi(ContentApi(apiClient));

  /// The content model of the project.
  late final SchemaApi schema = SchemaApi(apiClient);

  /// Health of the service.
  late final SystemApi system = SystemApi(apiClient);
}
