/// ⚙️ AI Vision Journal - App Configuration
/// Environment and feature flag configuration
library;

enum Environment { development, staging, production }

class AppConfig {
  AppConfig._();

  // ─── CURRENT ENVIRONMENT ─────────────────────────────────────────
  static Environment currentEnv = Environment.development;

  // ─── APP INFO ────────────────────────────────────────────────────
  static const String appName = 'AI Vision Journal';
  static const String appVersion = '1.0.0';
  static const int buildNumber = 1;
  static const String packageName = 'com.aivisionjournal.app';

  // ─── API KEYS (replace with actual keys in .env) ─────────────────
  static const String geminiApiKey = 'YOUR_GEMINI_API_KEY_HERE';
  static const String firebaseProjectId = 'ai-vision-journal';

  // ─── FEATURE FLAGS ───────────────────────────────────────────────
  static const bool enableAnalytics = true;
  static const bool enableCrashReporting = true;
  static const bool enablePushNotifications = true;
  static const bool enableBiometricAuth = true;
  static const bool enableAiInsights = true;
  static const bool enableMoodTracking = true;
  static const bool enableImageAnalysis = true;

  // ─── PAGINATION ──────────────────────────────────────────────────
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // ─── CACHE SETTINGS ──────────────────────────────────────────────
  static const Duration cacheExpiry = Duration(hours: 24);
  static const int maxCacheSize = 50; // MB

  // ─── OTP SETTINGS ────────────────────────────────────────────────
  static const int otpLength = 6;
  static const int otpExpirySeconds = 120; // 2 minutes
  static const int maxOtpRetries = 3;

  // ─── AUTH SETTINGS ───────────────────────────────────────────────
  static const int passwordMinLength = 8;
  static const int passwordMaxLength = 32;
  static const int sessionExpiryDays = 30;
  static const int maxLoginAttempts = 5;
  static const Duration lockoutDuration = Duration(minutes: 15);

  // ─── ANIMATION DURATIONS ─────────────────────────────────────────
  static const Duration animFast = Duration(milliseconds: 200);
  static const Duration animNormal = Duration(milliseconds: 350);
  static const Duration animSlow = Duration(milliseconds: 600);
  static const Duration animVerySlow = Duration(milliseconds: 1000);

  // ─── IMAGE SETTINGS ──────────────────────────────────────────────
  static const int maxImageSizeMB = 10;
  static const int imageQuality = 85;
  static const double avatarSizeLimit = 5.0; // MB

  // ─── STORAGE KEYS ────────────────────────────────────────────────
  static const String keyAccessToken = 'access_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyUserId = 'user_id';
  static const String keyUserEmail = 'user_email';
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyIsFirstLaunch = 'is_first_launch';
  static const String keyThemeMode = 'theme_mode';
  static const String keyNotificationsEnabled = 'notifications_enabled';
  static const String keyBiometricEnabled = 'biometric_enabled';
  static const String keySelectedLanguage = 'selected_language';

  // ─── DEEP LINKS ──────────────────────────────────────────────────
  static const String deepLinkScheme = 'aivisionjournal';
  static const String deepLinkHost = 'app.aivisionjournal.com';

  // ─── SOCIAL LINKS ────────────────────────────────────────────────
  static const String privacyPolicyUrl = 'https://aivisionjournal.com/privacy';
  static const String termsOfServiceUrl = 'https://aivisionjournal.com/terms';
  static const String supportEmail = 'support@aivisionjournal.com';
  static const String websiteUrl = 'https://aivisionjournal.com';

  // ─── HELPER METHODS ──────────────────────────────────────────────
  static bool get isDevelopment => currentEnv == Environment.development;
  static bool get isStaging => currentEnv == Environment.staging;
  static bool get isProduction => currentEnv == Environment.production;

  static String get baseUrl {
    switch (currentEnv) {
      case Environment.development:
        return 'https://dev-api.aivisionjournal.com/v1';
      case Environment.staging:
        return 'https://staging-api.aivisionjournal.com/v1';
      case Environment.production:
        return 'https://api.aivisionjournal.com/v1';
    }
  }
}
