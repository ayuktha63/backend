import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show Platform;

/// Where `Doctrip-backend` (Story 1's auth API) is reachable from this build.
///
/// Override at build/run time, e.g. `flutter run --dart-define=API_BASE_URL=https://api.doctrip.example`.
/// Left unset, each platform gets the address that actually reaches a `mvn spring-boot:run` on
/// this machine during development: `10.0.2.2` is the Android emulator's alias for the host
/// machine's `localhost`; iOS simulators and desktop/web share the host's real `localhost`.
abstract final class ApiConfig {
  static const _override = String.fromEnvironment('API_BASE_URL');

  static String get baseUrl {
    if (_override.isNotEmpty) return _override;
    if (!kIsWeb && Platform.isAndroid) return 'http://10.0.2.2:8081';
    return 'http://localhost:8081';
  }
}
