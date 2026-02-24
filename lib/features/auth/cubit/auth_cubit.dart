import 'package:course_php/features/auth/data/auth_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

/// Manages authentication state for login and sign-up flows.
class AuthCubit extends Cubit<AuthState> {
  final _authService = AuthService();

  AuthCubit() : super(AuthInitial());

  // ─── Login ──────────────────────────────────────────────
  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    final response = await _authService.login(
      email: email,
      password: password,
    );

    if (response['status'] == 'success') {
      emit(AuthSuccess());
    } else {
      emit(AuthError(
          'البريد الإلكتروني أو كلمة المرور خطأ او الحساب غير موجود.'));
    }
  }

  // ─── Sign Up ─────────────────────────────────────────────
  Future<void> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    final response = await _authService.signUp(
      username: username,
      email: email,
      password: password,
    );

    if (response['status'] == 'success') {
      emit(AuthSuccess());
    } else {
      emit(AuthError('فشل إنشاء الحساب'));
    }
  }

  // ─── Logout ──────────────────────────────────────────────
  Future<void> logout() async {
    await _authService.logout();
  }
}
