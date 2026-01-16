// lib/utils/validation_utils.dart
class ValidationUtils {
  static bool isValidEmail(String email) {
    return RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+.[a-zA-Z]{2,6}$",
    ).hasMatch(email);
  }

  static bool isValidPhone(String phone) {
    return RegExp(r'^\+?[0-9]{10,16}$').hasMatch(phone);
  }

  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  // Можно добавить дополнительные методы валидации:
  static bool isValidName(String name) {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(name);
  }

  static bool isValidUrl(String url) {
    return RegExp(
      r"^(https?|ftp):\/\/[^\s/$.?#].[^\s]*$",
      caseSensitive: false,
    ).hasMatch(url);
  }
}
