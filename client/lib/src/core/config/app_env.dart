import 'package:flutter_dotenv/flutter_dotenv.dart';

final class AppEnv {
  const AppEnv._();

  static String get appName => _read('APP_NAME', fallback: 'ProovIt');

  static String get apiBaseUrl =>
      _read('API_BASE_URL', fallback: 'https://api.example.com');

  static String _read(String key, {required String fallback}) {
    if (!dotenv.isInitialized) {
      return fallback;
    }

    return dotenv.env[key] ?? fallback;
  }
}
