import 'package:dio/dio.dart';
import '../types/user_model.dart';
import '../../../core/api/api_client.dart';

class AuthRepository {
  final ApiClient apiClient;

  AuthRepository(this.apiClient);

  Future<String> login(String phone, String password) async {
    try {
      final response = await apiClient.dio.post(
        '/auth/login',
        data: {'phone': phone, 'password': password},
      );
      final token = response.data['access_token'];
      await apiClient.prefs.setString('access_token', token);
      return token;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<User> getUserProfile() async {
    try {
      final response = await apiClient.dio.get('/users/me');
      return User.fromJson(response.data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> logout() async {
    await apiClient.prefs.remove('access_token');
  }

  Future<User> register(String phone, String password) async {
    try {
      final response = await apiClient.dio.post(
        '/auth/register',
        data: {'phone': phone, 'password': password},
      );
      return User.fromJson(response.data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(dynamic e) {
    if (e is DioException) {
      if (e.response != null) {
        return e.response?.data['message'] ?? 'An error occurred';
      }
      return 'Connection error';
    }
    return e.toString();
  }

  bool get isAuthenticated => apiClient.prefs.containsKey('access_token');
}
