import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiNetworkingLayer {
  final Dio _dio;
  final _storage = const FlutterSecureStorage(); // Secure token storage

  ApiNetworkingLayer({String? baseUrl})
      : _dio = Dio(
          BaseOptions(
            baseUrl:
                baseUrl ?? "http://192.168.0.106:5000/api", // 👈 Your backend
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        ) {
    //  Attach token to every request if available
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _storage.read(key: "auth_token");
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          // Optional: Handle unauthorized (401) errors
          if (e.response?.statusCode == 401) {
            print("⚠️ Unauthorized! Token might be expired.");
            // You can clear token or trigger logout here if needed
          }
          return handler.next(e);
        },
      ),
    );

    //  Logging interceptor for debugging
    _dio.interceptors.add(LogInterceptor(
      request: true,
      requestBody: true,
      responseBody: true,
    ));
  }

  //  General GET method
  Future<Response> get(String endpoint,
      {Map<String, dynamic>? queryParams}) async {
    try {
      return await _dio.get(endpoint, queryParameters: queryParams);
    } on DioException catch (e) {
      throw Exception("GET $endpoint failed: ${e.message}");
    }
  }

  //  General POST method
  Future<Response> post(String endpoint, {dynamic data}) async {
    try {
      return await _dio.post(endpoint, data: data);
    } on DioException catch (e) {
      throw Exception("POST $endpoint failed: ${e.message}");
    }
  }

  // General DELETE method
  Future<Response> delete(String endpoint, {dynamic data}) async {
    try {
      return await _dio.delete(endpoint, data: data);
    } on DioException catch (e) {
      throw Exception("DELETE $endpoint failed: ${e.message}");
    }
  }

  //  Save token securely after login
  Future<void> saveToken(String token) async {
    await _storage.write(key: "auth_token", value: token);
  }

  //  Clear token (for logout)
  Future<void> clearToken() async {
    await _storage.delete(key: "auth_token");
  }

  //  Optional: Read token
  Future<String?> getToken() async {
    return await _storage.read(key: "auth_token");
  }
}
