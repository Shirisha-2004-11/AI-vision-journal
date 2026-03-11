import '../services/auth_service.dart';
// import '../models/user_model.dart';

/// 🗄️ Auth Repository - Bridge between UI and AuthService
class AuthRepository {
  final AuthService _authService;

  AuthRepository(this._authService);

  Future<AuthResult> login({
    required String email,
    required String password,
  }) =>
      _authService.login(email: email, password: password);

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) =>
      _authService.register(name: name, email: email, password: password);

  Future<void> logout() => _authService.logout();

  Future<AuthResult> forgotPassword(String email) =>
      _authService.forgotPassword(email);

  Future<AuthResult> verifyOtp({
    required String email,
    required String otp,
  }) =>
      _authService.verifyOtp(email: email, otp: otp);

  Future<AuthResult> resendOtp(String email) => _authService.resendOtp(email);

  Future<bool> get isLoggedIn => _authService.isLoggedIn;
}
