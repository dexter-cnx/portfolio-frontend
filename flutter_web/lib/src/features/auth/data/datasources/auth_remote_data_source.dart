import '../../../../core/network/api_client.dart';
import '../models/auth_user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthUserModel> login(String email, String password);
  Future<AuthUserModel> register(String email, String password);
  Future<void> logout();
  Future<AuthUserModel?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient client;

  AuthRemoteDataSourceImpl(this.client);

  AuthUserModel? _cachedUser;

  @override
  Future<AuthUserModel> login(String email, String password) async {
    // backend: POST /api/auth/login
    final res = await client.postPublic<Map<String, dynamic>>(
      '/auth/login',
      {'email': email, 'password': password},
    );

    final data = res.data ?? {};
    final token = data['token'] as String?;
    final userJson = data['user'] as Map<String, dynamic>?;

    if (token == null || userJson == null) {
      throw Exception('Invalid login response');
    }

    client.setAuthToken(token);
    final user = AuthUserModel.fromJson(userJson);
    _cachedUser = user;
    return user;
  }

  @override
  Future<AuthUserModel> register(String email, String password) async {
    // backend: POST /api/auth/register
    final res = await client.postPublic<Map<String, dynamic>>(
      '/auth/register',
      {'email': email, 'password': password},
    );

    final data = res.data ?? {};
    final token = data['token'] as String?;
    final userJson = data['user'] as Map<String, dynamic>?;

    if (token == null || userJson == null) {
      throw Exception('Invalid register response');
    }

    client.setAuthToken(token);
    final user = AuthUserModel.fromJson(userJson);
    _cachedUser = user;
    return user;
  }

  @override
  Future<void> logout() async {
    try {
      await client.postAuthed<Map<String, dynamic>>('/auth/logout', {});
    } catch (_) {
      // ignore error
    }
    client.setAuthToken(null);
    _cachedUser = null;
  }

  @override
  Future<AuthUserModel?> getCurrentUser() async {
    // ตอนนี้ใช้ cache ใน memory เฉย ๆ (refresh page จะหาย)
    return _cachedUser;
  }
}
