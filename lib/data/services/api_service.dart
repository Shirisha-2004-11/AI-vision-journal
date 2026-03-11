import 'package:dio/dio.dart';
import '../../core/config/api_urls.dart';
import '../../core/config/app_config.dart';

/// 🌐 API Service - Handles all HTTP requests via Dio
class ApiService {
  late final Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: ApiTimeouts.connectTimeout,
        receiveTimeout: ApiTimeouts.receiveTimeout,
        sendTimeout: ApiTimeouts.sendTimeout,
        headers: {
          ApiHeaders.contentType: ApiHeaders.contentTypeJson,
          ApiHeaders.accept: ApiHeaders.contentTypeJson,
        },
      ),
    );
    _setupInterceptors();
  }

  void _setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Add auth token if available
          final token = _getStoredToken();
          if (token != null) {
            options.headers[ApiHeaders.authorization] =
                ApiHeaders.bearerToken(token);
          }
          if (AppConfig.isDevelopment) {
            // ignore: avoid_print
            print('🌐 REQUEST [${options.method}] ${options.uri}');
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (AppConfig.isDevelopment) {
            // ignore: avoid_print
            print('✅ RESPONSE [${response.statusCode}] ${response.requestOptions.uri}');
          }
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          if (AppConfig.isDevelopment) {
            // ignore: avoid_print
            print('❌ ERROR [${e.response?.statusCode}] ${e.requestOptions.uri}: ${e.message}');
          }
          return handler.next(e);
        },
      ),
    );
  }

  String? _getStoredToken() {
    // In real app, get from FlutterSecureStorage
    return null;
  }

  // ─── AUTH ─────────────────────────────────────────────────────────
  Future<Response> login({
    required String email,
    required String password,
  }) async {
    return _dio.post(ApiUrls.login, data: {
      'email': email,
      'password': password,
    });
  }

  Future<Response> register({
    required String name,
    required String email,
    required String password,
  }) async {
    return _dio.post(ApiUrls.register, data: {
      'name': name,
      'email': email,
      'password': password,
    });
  }

  Future<Response> logout() async => _dio.post(ApiUrls.logout);

  Future<Response> forgotPassword(String email) async {
    return _dio.post(ApiUrls.forgotPassword, data: {'email': email});
  }

  Future<Response> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    return _dio.post(ApiUrls.resetPassword, data: {
      'token': token,
      'new_password': newPassword,
    });
  }

  // ─── OTP ──────────────────────────────────────────────────────────
  Future<Response> sendOtp(String email) async {
    return _dio.post(ApiUrls.sendOtp, data: {'email': email});
  }

  Future<Response> verifyOtp({
    required String email,
    required String otp,
  }) async {
    return _dio.post(ApiUrls.verifyOtp, data: {
      'email': email,
      'otp': otp,
    });
  }

  Future<Response> resendOtp(String email) async {
    return _dio.post(ApiUrls.resendOtp, data: {'email': email});
  }

  // ─── PROFILE ──────────────────────────────────────────────────────
  Future<Response> getProfile() async => _dio.get(ApiUrls.userProfile);

  Future<Response> updateProfile(Map<String, dynamic> data) async {
    return _dio.put(ApiUrls.updateProfile, data: data);
  }

  // ─── JOURNALS ─────────────────────────────────────────────────────
  Future<Response> getJournals({int page = 1, int limit = 20}) async {
    return _dio.get(ApiUrls.journals,
        queryParameters: {'page': page, 'limit': limit});
  }

  Future<Response> createJournal(Map<String, dynamic> data) async {
    return _dio.post(ApiUrls.journalCreate, data: data);
  }

  Future<Response> getJournalById(String id) async {
    return _dio.get(ApiUrls.journalById(id));
  }

  Future<Response> updateJournal(String id, Map<String, dynamic> data) async {
    return _dio.put(ApiUrls.journalUpdate(id), data: data);
  }

  Future<Response> deleteJournal(String id) async {
    return _dio.delete(ApiUrls.journalDelete(id));
  }

  // ─── AI ───────────────────────────────────────────────────────────
  Future<Response> analyzeMood(String text) async {
    return _dio.post(ApiUrls.analyzeMood, data: {'text': text});
  }

  Future<Response> generateInsights(String journalId) async {
    return _dio.post(ApiUrls.generateInsights, data: {'journal_id': journalId});
  }
}
