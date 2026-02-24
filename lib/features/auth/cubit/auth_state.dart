part of 'auth_cubit.dart';

abstract class AuthState {}

/// Initial / idle state.
class AuthInitial extends AuthState {}

/// API call in progress.
class AuthLoading extends AuthState {}

/// Operation completed successfully.
class AuthSuccess extends AuthState {}

/// Operation failed.
class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}
