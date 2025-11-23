import '../../../../core/usecase/usecase.dart';
import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class RegisterParams {
  final String email;
  final String password;

  RegisterParams(this.email, this.password);
}

class Register extends UseCase<AuthUser, RegisterParams> {
  final AuthRepository repository;

  Register(this.repository);

  @override
  Future<AuthUser> call(RegisterParams params) {
    return repository.register(params.email, params.password);
  }
}
