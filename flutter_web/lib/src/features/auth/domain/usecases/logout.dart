import '../../../../core/usecase/usecase.dart';
import '../repositories/auth_repository.dart';

class Logout extends UseCase<void, NoParams> {
  final AuthRepository repository;

  Logout(this.repository);

  @override
  Future<void> call(NoParams params) {
    return repository.logout();
  }
}
