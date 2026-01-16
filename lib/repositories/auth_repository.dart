// lib/repositories/auth_repository.dart

/// Абстрактный класс репозитории для работы с аутентификацией
abstract class AuthRepository {
  /// Метод для входа пользователя
  Future<bool> login({required String email, required String password});

  /// Метод для регистрации нового пользователя
  Future<bool> register({
    required String email,
    required String password,
    required String confirmPassword,
  });

  /// Метод для выхода пользователя
  Future<void> logout();

  /// Метод для проверки статуса авторизации
  Future<bool> isAuthenticated();

  /// Метод для восстановления пароля
  Future<void> resetPassword({required String email});
}
