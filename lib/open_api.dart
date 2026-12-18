import 'package:openapi_generator_annotations/openapi_generator_annotations.dart';
export 'api/lib/api.dart';

/// Generates the Delivery API client into `lib/api`.
///
/// Do not run build_runner directly: run `fvm dart run tool/generate_api.dart`,
/// which regenerates the client and applies the fixes the Dart generator
/// cannot produce on its own.
@Openapi(
  inputSpec: InputSpec(path: 'assets/MBurger v2.openapi.json'),
  generatorName: Generator.dart,
  outputDirectory: 'lib/api',
  // Start from a clean folder so models removed from the spec do not linger.
  cleanOutputDirectory: true,
  // The client is part of this package: its dependencies are declared in the
  // root pubspec.yaml, so no `pub get` or build_runner inside lib/api.
  fetchDependencies: false,
  runSourceGenOnOutput: false,
)
class OpenApi {}
