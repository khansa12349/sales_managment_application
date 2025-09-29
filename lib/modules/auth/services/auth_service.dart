import 'package:sales_management_application/modules/auth/services/user_model.dart';
import 'package:sales_management_application/shared/api_networking_layer.dart';

class AuthService {
  final ApiNetworkingLayer _api = ApiNetworkingLayer();

  AuthService();

  Future<UserModel> login(String id, String password) async {
    try {
      final response = await _api.post(
        '/login',
        data: {
          "id": id,
          "password": password,
        },
      );

      final userData = response.data['user'];
      final token = response.data['token'];

      // Save token securely
      await _api.saveToken(token);

      return UserModel.fromJson({
        "id": userData['id'],
        "name": userData['name'],
        "password": password, // optional
        "token": token,
        "message": response.data['message'],
      });
    } catch (e) {
      throw Exception("Login failed: $e");
    }
  }
}
