import 'package:course_php/core/constants/app_links.dart';
import 'package:course_php/core/network/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Handles all auth-related API calls and session persistence.
class AuthService {
  final ApiClient _api = ApiClient();

  // ─── Login ──────────────────────────────────────────────
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _api.postRequest(kLinkLogin, {
      'email': email,
      'password': password,
    });

    if (response != null && response['status'] == 'success') {
      // Persist session data
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('id', response['data']['id'].toString());
      await prefs.setString('username', response['data']['username']);
      await prefs.setString('email', response['data']['email']);
    }

    return response ?? {'status': 'fail'};
  }

  // ─── Sign Up ─────────────────────────────────────────────
  Future<Map<String, dynamic>> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    final response = await _api.postRequest(kLinkSignUp, {
      'username': username,
      'email': email,
      'password': password,
    });
    return response ?? {'status': 'fail'};
  }

  // ─── Logout ──────────────────────────────────────────────
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // ─── Session ─────────────────────────────────────────────
  Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('id');
  }
}
