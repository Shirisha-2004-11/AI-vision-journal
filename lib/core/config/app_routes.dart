import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/auth/login/login_screen.dart';
import '../../presentation/screens/auth/signup/signup_screen.dart';
import '../../presentation/screens/auth/forgot_password/forgot_password_screen.dart';
import '../../presentation/screens/auth/otp/otp_screen.dart';
import '../../presentation/screens/auth/verification/verification_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/journal/journal_create_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';

/// 🧭 AI Vision Journal - App Routes
class AppRoutes {
  AppRoutes._();

  // ─── ROUTE NAMES ─────────────────────────────────────────────────
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp';
  static const String emailVerification = '/email-verification';
  static const String resetPassword = '/reset-password';
  static const String home = '/home';
  static const String journalCreate = '/journal/create';
  static const String journalDetail = '/journal/detail';
  static const String profile = '/profile';
  static const String settings = '/settings';

  // ─── ROUTER CONFIGURATION ────────────────────────────────────────
  static final GoRouter router = GoRouter(
    initialLocation: login,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: login,
        name: 'login',
        pageBuilder: (context, state) => _buildPage(
          state: state,
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: signup,
        name: 'signup',
        pageBuilder: (context, state) => _buildPage(
          state: state,
          child: const SignupScreen(),
        ),
      ),
      GoRoute(
        path: forgotPassword,
        name: 'forgotPassword',
        pageBuilder: (context, state) => _buildPage(
          state: state,
          child: const ForgotPasswordScreen(),
        ),
      ),
      GoRoute(
        path: otpVerification,
        name: 'otp',
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return _buildPage(
            state: state,
            child: OtpScreen(
              email: extra?['email'] ?? '',
              type: extra?['type'] ?? 'verification',
            ),
          );
        },
      ),
      GoRoute(
        path: emailVerification,
        name: 'emailVerification',
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return _buildPage(
            state: state,
            child: VerificationScreen(
              email: extra?['email'] ?? '',
            ),
          );
        },
      ),
      GoRoute(
        path: home,
        name: 'home',
        pageBuilder: (context, state) => _buildPage(
          state: state,
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        path: journalCreate,
        name: 'journalCreate',
        pageBuilder: (context, state) => _buildPage(
          state: state,
          child: const JournalCreateScreen(),
        ),
      ),
      GoRoute(
        path: profile,
        name: 'profile',
        pageBuilder: (context, state) => _buildPage(
          state: state,
          child: const ProfileScreen(),
        ),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Route not found: ${state.uri}'),
      ),
    ),
  );

  // ─── PAGE TRANSITION ─────────────────────────────────────────────
  static CustomTransitionPage _buildPage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 400),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          ),
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.05, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            )),
            child: child,
          ),
        );
      },
    );
  }
}
