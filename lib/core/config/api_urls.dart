/// 🌐 AI Vision Journal - API Configuration
/// All API endpoints and URL constants
library;

class ApiUrls {
  ApiUrls._();

  // ─── BASE URLS ───────────────────────────────────────────────────
  static const String baseUrlDev = 'https://dev-api.aivisionjournal.com/v1';
  static const String baseUrlStaging = 'https://staging-api.aivisionjournal.com/v1';
  static const String baseUrlProd = 'https://api.aivisionjournal.com/v1';

  // ─── GEMINI AI ────────────────────────────────────────────────────
  static const String geminiBaseUrl = 'https://generativelanguage.googleapis.com/v1beta';
  static const String geminiModel = 'gemini-1.5-flash';

  // ─── AUTH ENDPOINTS ──────────────────────────────────────────────
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh-token';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String changePassword = '/auth/change-password';
  static const String verifyEmail = '/auth/verify-email';
  static const String resendEmailOtp = '/auth/resend-email-otp';

  // ─── OTP ENDPOINTS ───────────────────────────────────────────────
  static const String sendOtp = '/otp/send';
  static const String verifyOtp = '/otp/verify';
  static const String resendOtp = '/otp/resend';

  // ─── USER ENDPOINTS ──────────────────────────────────────────────
  static const String userProfile = '/user/profile';
  static const String updateProfile = '/user/profile/update';
  static const String uploadAvatar = '/user/avatar/upload';
  static const String deleteAccount = '/user/delete';
  static const String userPreferences = '/user/preferences';

  // ─── JOURNAL ENDPOINTS ───────────────────────────────────────────
  static const String journals = '/journals';
  static const String journalCreate = '/journals/create';
  static String journalById(String id) => '/journals/$id';
  static String journalUpdate(String id) => '/journals/$id/update';
  static String journalDelete(String id) => '/journals/$id/delete';
  static const String journalSearch = '/journals/search';
  static const String journalByMood = '/journals/mood';

  // ─── AI ENDPOINTS ────────────────────────────────────────────────
  static const String analyzeMood = '/ai/analyze-mood';
  static const String generateInsights = '/ai/insights';
  static const String moodHistory = '/ai/mood-history';
  static const String generateAffirmation = '/ai/affirmation';
  static const String analyzeImage = '/ai/analyze-image';

  // ─── MEDIA ENDPOINTS ─────────────────────────────────────────────
  static const String uploadImage = '/media/upload-image';
  static const String uploadAudio = '/media/upload-audio';
  static String mediaById(String id) => '/media/$id';

  // ─── NOTIFICATION ENDPOINTS ──────────────────────────────────────
  static const String notifications = '/notifications';
  static const String notificationSettings = '/notifications/settings';
  static const String markNotificationRead = '/notifications/read';
  static const String registerFcmToken = '/notifications/fcm-token';
}

/// 🔑 API Header Keys
class ApiHeaders {
  ApiHeaders._();

  static const String contentType = 'Content-Type';
  static const String authorization = 'Authorization';
  static const String accept = 'Accept';
  static const String apiKey = 'X-API-Key';
  static const String deviceId = 'X-Device-Id';
  static const String appVersion = 'X-App-Version';
  static const String platform = 'X-Platform';
  static const String acceptLanguage = 'Accept-Language';

  static const String contentTypeJson = 'application/json';
  static const String contentTypeMultipart = 'multipart/form-data';

  static String bearerToken(String token) => 'Bearer $token';
}

/// ⏱ Timeout Durations
class ApiTimeouts {
  ApiTimeouts._();

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 60);
  static const Duration sendTimeout = Duration(seconds: 60);
}

/// 🔄 HTTP Status Codes
class ApiStatusCodes {
  ApiStatusCodes._();

  static const int ok = 200;
  static const int created = 201;
  static const int accepted = 202;
  static const int noContent = 204;
  static const int badRequest = 400;
  static const int unauthorized = 401;
  static const int forbidden = 403;
  static const int notFound = 404;
  static const int conflict = 409;
  static const int unprocessableEntity = 422;
  static const int tooManyRequests = 429;
  static const int internalServerError = 500;
  static const int serviceUnavailable = 503;
}
