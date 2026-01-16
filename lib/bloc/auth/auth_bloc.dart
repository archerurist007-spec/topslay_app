import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // Добавьте импорт

// Определяем абстрактный базовый класс состояния
abstract class AuthState {}

// Конкретные состояния
class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String token;
  AuthSuccess(this.token);
}

class AuthError extends AuthState {
  final String errorMessage;
  AuthError(this.errorMessage);
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  // Добавляем явный конструктор
  AuthBloc() : super(AuthInitial());

  @override
  AuthState get initialState => AuthInitial();

  @override
  Stream<AuthState> mapEventToState(AuthEvent event) async* {
    if (event is LoginEvent) {
      yield AuthLoading();

      try {
        // Логика авторизации
        final token = await _login(event.email, event.password);
        yield AuthSuccess(token);
      } catch (e) {
        yield AuthError('Ошибка авторизации');
      }
    }
  }

  // Добавляем приватный метод для авторизации
  Future<String> _login(String email, String password) async {
    // Здесь реализуйте вашу логику авторизации
    // Например:
    // final response = await apiService.login(email, password);
    // return response.token;
    return Future.value('your_token_here');
  }
}

// Пример события
abstract class AuthEvent {}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;
  LoginEvent(this.email, this.password);
}
