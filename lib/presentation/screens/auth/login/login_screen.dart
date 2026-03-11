import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_vision_journal/core/constants/app_colors.dart';
import 'package:ai_vision_journal/core/constants/app_text_styles.dart';
import 'package:ai_vision_journal/core/config/app_routes.dart';
import 'package:ai_vision_journal/presentation/common/buttons/app_buttons.dart';
import 'package:ai_vision_journal/presentation/common/inputs/app_inputs.dart';
import 'package:ai_vision_journal/presentation/common/widgets/animated_orb_background.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _isLoading = false;
  String? _emailError;
  String? _passwordError;
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _validateAndLogin() {
    setState(() {
      _emailError = null;
      _passwordError = null;
    });

    bool hasError = false;

    if (_emailController.text.isEmpty) {
      setState(() => _emailError = 'Email is required');
      hasError = true;
    } else if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(_emailController.text)) {
      setState(() => _emailError = 'Enter a valid email address');
      hasError = true;
    }

    if (_passwordController.text.isEmpty) {
      setState(() => _passwordError = 'Password is required');
      hasError = true;
    } else if (_passwordController.text.length < 8) {
      setState(() => _passwordError = 'Password must be at least 8 characters');
      hasError = true;
    }

    if (!hasError) {
      setState(() => _isLoading = true);
      // Simulate API call
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() => _isLoading = false);
          context.go(AppRoutes.home);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 🌌 Animated 3D Orb Background
          const AnimatedOrbBackground(),

          // 📱 Main Content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60),

                  // ─── Logo / Branding ─────────────────────────
                  _buildBranding(),
                  const SizedBox(height: 48),

                  // ─── Login Form ───────────────────────────────
                  _buildLoginForm(),
                  const SizedBox(height: 24),

                  // ─── Divider ──────────────────────────────────
                  _buildDivider(),
                  const SizedBox(height: 24),

                  // ─── Social Buttons ───────────────────────────
                  _buildSocialButtons(),
                  const SizedBox(height: 32),

                  // ─── Sign Up Link ─────────────────────────────
                  _buildSignUpLink(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBranding() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Animated logo orb
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primary, AppColors.secondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.5),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(Icons.auto_awesome, color: Colors.white, size: 32),
        )
            .animate()
            .fadeIn(duration: 600.ms)
            .scale(begin: const Offset(0.5, 0.5), curve: Curves.elasticOut),

        const SizedBox(height: 24),

        Text(
          'Welcome\nBack ✨',
          style: AppTextStyles.displayLarge,
        ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.2, end: 0),

        const SizedBox(height: 12),

        Text(
          'Sign in to continue your\nAI-powered journal journey',
          style: AppTextStyles.bodyLarge,
        ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.2, end: 0),
      ],
    );
  }

  Widget _buildLoginForm() {
    return Column(
      children: [
        // Email Field
        AppEmailField(
          controller: _emailController,
          focusNode: _emailFocus,
          errorText: _emailError,
          onChanged: (_) => setState(() => _emailError = null),
          onSubmitted: (_) => _passwordFocus.requestFocus(),
        ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 16),

        // Password Field
        AppPasswordField(
          label: 'Password',
          controller: _passwordController,
          focusNode: _passwordFocus,
          errorText: _passwordError,
          onChanged: (_) => setState(() => _passwordError = null),
          onSubmitted: (_) => _validateAndLogin(),
        ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 16),

        // Remember me + Forgot Password row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () => setState(() => _rememberMe = !_rememberMe),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: _rememberMe
                          ? AppColors.primary
                          : Colors.transparent,
                      border: Border.all(
                        color: _rememberMe
                            ? AppColors.primary
                            : AppColors.border,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: _rememberMe
                        ? const Icon(Icons.check, color: Colors.white, size: 14)
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Text('Remember me', style: AppTextStyles.bodySmall),
                ],
              ),
            ),
            TextLinkButton(
              label: 'Forgot Password?',
              onPressed: () => context.push(AppRoutes.forgotPassword),
            ),
          ],
        ).animate().fadeIn(delay: 550.ms),

        const SizedBox(height: 28),

        // Login Button
        PrimaryButton(
          label: 'Sign In',
          onPressed: _validateAndLogin,
          isLoading: _isLoading,
        ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2, end: 0),
      ],
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: AppColors.divider)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'or continue with',
            style: AppTextStyles.caption,
          ),
        ),
        Expanded(child: Container(height: 1, color: AppColors.divider)),
      ],
    ).animate().fadeIn(delay: 650.ms);
  }

  Widget _buildSocialButtons() {
    return Column(
      children: [
        // Google
        GestureDetector(
          onTap: () {},
          child: Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.surfaceGlass,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border, width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.g_mobiledata, color: Colors.white, size: 28),
                const SizedBox(width: 12),
                Text(
                  'Continue with Google',
                  style: AppTextStyles.buttonLarge
                      .copyWith(color: AppColors.textPrimary),
                ),
              ],
            ),
          ),
        ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 12),

        // Apple
        GestureDetector(
          onTap: () {},
          child: Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.surfaceGlass,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border, width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.apple, color: Colors.white, size: 24),
                const SizedBox(width: 12),
                Text(
                  'Continue with Apple',
                  style: AppTextStyles.buttonLarge
                      .copyWith(color: AppColors.textPrimary),
                ),
              ],
            ),
          ),
        ).animate().fadeIn(delay: 750.ms).slideY(begin: 0.2, end: 0),
      ],
    );
  }

  Widget _buildSignUpLink() {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Don't have an account? ", style: AppTextStyles.bodyMedium),
          TextLinkButton(
            label: 'Sign Up',
            onPressed: () => context.push(AppRoutes.signup),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 800.ms);
  }
}
