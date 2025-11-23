import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<AuthUser> login(String email, String password) {
    return remote.login(email, password);
  }

  @override
  Future<AuthUser> register(String email, String password) {
    return remote.register(email, password);
  }

  @override
  Future<void> logout() {
    return remote.logout();
  }

  @override
  Future<AuthUser?> getCurrentUser() {
    return remote.getCurrentUser();
  }
}
