import 'package:shared_preferences/shared_preferences.dart';
import '../../core/config/app_config.dart';
import '../models/user_model.dart';
import 'api_service.dart';

/// 🔐 Auth Service - Handles all authentication logic
class AuthService {
  final ApiService _apiService;

  AuthService(this._apiService);

  // ─── LOGIN ────────────────────────────────────────────────────────
  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiService.login(
        email: email,
        password: password,
      );
      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        await _saveTokens(
          accessToken: data['access_token'] as String,
          refreshToken: data['refresh_token'] as String,
        );
        final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);
        return AuthResult.success(user: user);
      }
      return AuthResult.failure(message: 'Login failed. Please try again.');
    } catch (e) {
      return AuthResult.failure(message: _parseError(e));
    }
  }

  // ─── REGISTER ─────────────────────────────────────────────────────
  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiService.register(
        name: name,
        email: email,
        password: password,
      );
      if (response.statusCode == 201) {
        return AuthResult.success(
          message: 'Account created! Please verify your email.',
        );
      }
      return AuthResult.failure(message: 'Registration failed.');
    } catch (e) {
      return AuthResult.failure(message: _parseError(e));
    }
  }

  // ─── LOGOUT ───────────────────────────────────────────────────────
  Future<void> logout() async {
    try {
      await _apiService.logout();
    } catch (_) {}
    await _clearTokens();
  }

  // ─── FORGOT PASSWORD ──────────────────────────────────────────────
  Future<AuthResult> forgotPassword(String email) async {
    try {
      final response = await _apiService.forgotPassword(email);
      if (response.statusCode == 200) {
        return AuthResult.success(message: 'Reset link sent to $email');
      }
      return AuthResult.failure(message: 'Failed to send reset link.');
    } catch (e) {
      return AuthResult.failure(message: _parseError(e));
    }
  }

  // ─── VERIFY OTP ───────────────────────────────────────────────────
  Future<AuthResult> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final response = await _apiService.verifyOtp(email: email, otp: otp);
      if (response.statusCode == 200) {
        return AuthResult.success(message: 'OTP verified successfully!');
      }
      return AuthResult.failure(message: 'Invalid OTP. Please try again.');
    } catch (e) {
      return AuthResult.failure(message: _parseError(e));
    }
  }

  // ─── RESEND OTP ───────────────────────────────────────────────────
  Future<AuthResult> resendOtp(String email) async {
    try {
      final response = await _apiService.resendOtp(email);
      if (response.statusCode == 200) {
        return AuthResult.success(message: 'OTP resent successfully!');
      }
      return AuthResult.failure(message: 'Failed to resend OTP.');
    } catch (e) {
      return AuthResult.failure(message: _parseError(e));
    }
  }

  // ─── TOKEN MANAGEMENT ─────────────────────────────────────────────
  Future<void> _saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConfig.keyAccessToken, accessToken);
    await prefs.setString(AppConfig.keyRefreshToken, refreshToken);
    await prefs.setBool(AppConfig.keyIsLoggedIn, true);
  }

  Future<void> _clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConfig.keyAccessToken);
    await prefs.remove(AppConfig.keyRefreshToken);
    await prefs.setBool(AppConfig.keyIsLoggedIn, false);
  }

  Future<bool> get isLoggedIn async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(AppConfig.keyIsLoggedIn) ?? false;
  }

  Future<String?> get accessToken async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConfig.keyAccessToken);
  }

  // ─── ERROR PARSER ─────────────────────────────────────────────────
  String _parseError(dynamic error) {
    return error.toString().contains('SocketException')
        ? 'No internet connection. Please check your network.'
        : 'Something went wrong. Please try again.';
  }
}

/// 📦 Auth Result Wrapper
class AuthResult {
  final bool isSuccess;
  final String? message;
  final UserModel? user;

  const AuthResult._({
    required this.isSuccess,
    this.message,
    this.user,
  });

  factory AuthResult.success({String? message, UserModel? user}) =>
      AuthResult._(isSuccess: true, message: message, user: user);

  factory AuthResult.failure({required String message}) =>
      AuthResult._(isSuccess: false, message: message);
}
