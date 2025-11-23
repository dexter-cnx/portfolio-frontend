import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio;
  String? _authToken;

  ApiClient(String baseUrl)
      : _dio = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 20),
          ),
        );

  void setAuthToken(String? token) {
    _authToken = token;
  }

  // Public requests (no auth)
  Future<Response<T>> getPublic<T>(String path) {
    return _dio.get<T>(path);
  }

  Future<Response<T>> postPublic<T>(String path, Map<String, dynamic> body) {
    return _dio.post<T>(path, data: body);
  }

  // Authenticated requests using backend-issued token (not Supabase)
  Future<Response<T>> getAuthed<T>(String path) {
    if (_authToken == null) {
      throw Exception('Not logged in');
    }
    return _dio.get<T>(
      path,
      options: Options(
        headers: {'Authorization': 'Bearer $_authToken'},
      ),
    );
  }

  Future<Response<T>> postAuthed<T>(String path, Map<String, dynamic> body) {
    if (_authToken == null) {
      throw Exception('Not logged in');
    }
    return _dio.post<T>(
      path,
      data: body,
      options: Options(
        headers: {'Authorization': 'Bearer $_authToken'},
      ),
    );
  }

  Future<Response<T>> putAuthed<T>(String path, Map<String, dynamic> body) {
    if (_authToken == null) {
      throw Exception('Not logged in');
    }
    return _dio.put<T>(
      path,
      data: body,
      options: Options(
        headers: {'Authorization': 'Bearer $_authToken'},
      ),
    );
  }
}
