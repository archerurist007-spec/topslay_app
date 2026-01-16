// lib/config/environment.dart
class Environment {
  static void init() {
    // Здесь можно добавить инициализацию окружения
    // Например:
    // _loadConfig();
    // _setupLogging();
  }
}

class AppConfig {
  static final current = AppConfig._();

  factory AppConfig._() {
    return AppConfig._();
  }

  final String name = 'development';
  final String version = '1.0.0';
  final String apiUrl = 'https://api.example.com';
  final bool debugMode = true;
}
