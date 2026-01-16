// lib/bloc/auth/auth_state.dart
import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitialState extends AuthState {}

class AuthLoading extends AuthState {}

class AuthLoggedIn extends AuthState {}

class AuthError extends Equatable {
  final String message;

  AuthError(this.message);

  @override
  List<Object> get props => [message];
}
