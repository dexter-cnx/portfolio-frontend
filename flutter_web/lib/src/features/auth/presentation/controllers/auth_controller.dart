import 'package:flutter/foundation.dart';

import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/usecases/get_current_user.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/register.dart';
import '../state/auth_state.dart';

class AuthController extends ChangeNotifier {
  final Login loginUseCase;
  final Register registerUseCase;
  final GetCurrentUser getCurrentUserUseCase;
  final Logout logoutUseCase;

  AuthState _state = const AuthState(status: AuthStatus.initial);
  AuthState get state => _state;

  AuthController({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.getCurrentUserUseCase,
    required this.logoutUseCase,
  });

  Future<void> init() async {
    _state = _state.copyWith(status: AuthStatus.loading);
    notifyListeners();

    try {
      final user = await getCurrentUserUseCase(const NoParams());
      if (user != null) {
        _state = _state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
        );
      } else {
        _state = _state.copyWith(status: AuthStatus.unauthenticated);
      }
    } catch (e) {
      _state = _state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString(),
      );
    }
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    _state = _state.copyWith(status: AuthStatus.loading);
    notifyListeners();

    try {
      final user = await loginUseCase(LoginParams(email, password));
      _state = _state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
        errorMessage: null,
      );
    } catch (e) {
      _state = _state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString(),
      );
    }
    notifyListeners();
  }

  Future<void> register(String email, String password) async {
    _state = _state.copyWith(status: AuthStatus.loading);
    notifyListeners();

    try {
      final user = await registerUseCase(RegisterParams(email, password));
      _state = _state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
        errorMessage: null,
      );
    } catch (e) {
      _state = _state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString(),
      );
    }
    notifyListeners();
  }

  Future<void> logout() async {
    await logoutUseCase(const NoParams());
    _state = const AuthState(status: AuthStatus.unauthenticated);
    notifyListeners();
  }
}
