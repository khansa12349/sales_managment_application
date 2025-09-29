import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sales_management_application/modules/auth/services/auth_service.dart';
import 'package:sales_management_application/modules/auth/services/token_storage.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService;

  AuthCubit(this._authService) : super(AuthInitial());

  Future<void> login(
    String id,
    String password,
  ) async {
    emit(AuthLoading());
    try {
      final user = await _authService.login(
        id,
        password,
      );

      // Store token securely
      if (user.token != null) {
        await TokenStorage.saveToken(user.token!);
      }

      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure("Login failed: $e"));
    }
  }
}
