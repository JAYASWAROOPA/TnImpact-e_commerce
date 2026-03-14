import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../utils/constants.dart';

class AuthApi {
  Future<User> login(String username, String password) async {
    try {
      // FakestoreAPI auth endpoint
      final response = await http.post(
        Uri.parse('${AppConstants.baseUrl}/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'username': username, 'password': password}),
      ).timeout(const Duration(seconds: AppConstants.apiTimeout));

      if (response.statusCode == 200) {
        final data = json.decode(utf8.decode(response.bodyBytes));
        return User(
          id: '1', // Fakestore returns token only usually
          username: username,
          email: '$username@example.com',
          token: data['token'],
        );
      } else {
        throw Exception('Login failed. Please check credentials.');
      }
    } catch (e) {
      throw Exception('Network error during login: $e');
    }
  }
}
