import '../../../../core/usecase/usecase.dart';
import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class LoginParams {
  final String email;
  final String password;

  LoginParams(this.email, this.password);
}

class Login extends UseCase<AuthUser, LoginParams> {
  final AuthRepository repository;

  Login(this.repository);

  @override
  Future<AuthUser> call(LoginParams params) {
    return repository.login(params.email, params.password);
  }
}
