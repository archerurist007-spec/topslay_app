// config/app_config.dart
class AppConfig {
  // Базовые настройки приложения
  static const String appName = 'Topslay App';
  static const String appDescription = 'Описание приложения';
  static const bool debugMode = true;

  // Дополнительные параметры конфигурации
  final String environment;
  final int version;
  final String defaultLanguage;

  // API конфигурация
  final String apiUrl;
  final String apiKey;

  AppConfig({
    required this.apiUrl,
    required this.apiKey,
    this.environment = 'development',
    this.version = 1,
    this.defaultLanguage = 'ru',
  });

  factory AppConfig.fromJson(Map<String, dynamic> json) {
    return AppConfig(
      apiUrl: json['apiUrl'],
      apiKey: json['apiKey'],
      environment: json['environment'],
      version: json['version'],
      defaultLanguage: json['defaultLanguage'],
    );
  }
}
