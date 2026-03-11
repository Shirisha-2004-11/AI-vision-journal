import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_vision_journal/core/constants/app_colors.dart';
import 'package:ai_vision_journal/core/constants/app_text_styles.dart';
import 'package:ai_vision_journal/core/config/app_routes.dart';
import 'package:ai_vision_journal/presentation/common/buttons/app_buttons.dart';
import 'package:ai_vision_journal/presentation/common/inputs/app_inputs.dart';
import 'package:ai_vision_journal/presentation/common/widgets/animated_orb_background.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  bool _isLoading = false;
  bool _emailSent = false;
  String? _emailError;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _sendResetLink() {
    setState(() => _emailError = null);

    if (_emailController.text.isEmpty) {
      setState(() => _emailError = 'Email is required');
      return;
    }
    if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(_emailController.text)) {
      setState(() => _emailError = 'Enter a valid email address');
      return;
    }

    setState(() => _isLoading = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _emailSent = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          const AnimatedOrbBackground(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  AppBackButton(onPressed: () => context.pop()),
                  const SizedBox(height: 40),

                  Expanded(
                    child: _emailSent
                        ? _buildSuccessState()
                        : _buildFormState(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormState() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Illustration
        Center(
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  blurRadius: 32,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: const Icon(Icons.lock_reset_rounded,
                color: Colors.white, size: 48),
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms)
            .scale(begin: const Offset(0.5, 0.5), curve: Curves.elasticOut),

        const SizedBox(height: 40),

        Text('Forgot\nPassword? 🔐', style: AppTextStyles.displayLarge)
            .animate()
            .fadeIn(delay: 200.ms)
            .slideX(begin: -0.2, end: 0),

        const SizedBox(height: 12),

        Text(
          'No worries! Enter your registered email and we\'ll send you a reset link.',
          style: AppTextStyles.bodyLarge,
        ).animate().fadeIn(delay: 300.ms),

        const SizedBox(height: 40),

        AppEmailField(
          controller: _emailController,
          errorText: _emailError,
          onChanged: (_) => setState(() => _emailError = null),
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _sendResetLink(),
        ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 28),

        PrimaryButton(
          label: 'Send Reset Link',
          onPressed: _sendResetLink,
          isLoading: _isLoading,
          prefixIcon: const Icon(Icons.send_rounded,
              color: Colors.white, size: 20),
        ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 24),

        Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Remember your password? ',
                  style: AppTextStyles.bodyMedium),
              TextLinkButton(
                label: 'Sign In',
                onPressed: () => context.pop(),
              ),
            ],
          ),
        ).animate().fadeIn(delay: 600.ms),
      ],
    );
  }

  Widget _buildSuccessState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Animated checkmark
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [AppColors.success, Color(0xFF2E7D32)],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.success.withValues(alpha: 0.4),
                blurRadius: 32,
                spreadRadius: 4,
              ),
            ],
          ),
          child: const Icon(Icons.check_rounded, color: Colors.white, size: 60),
        )
            .animate()
            .fadeIn(duration: 600.ms)
            .scale(
                begin: const Offset(0, 0),
                end: const Offset(1, 1),
                curve: Curves.elasticOut),

        const SizedBox(height: 40),

        Text(
          'Email Sent! 📧',
          style: AppTextStyles.displayMedium,
          textAlign: TextAlign.center,
        ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 16),

        Text(
          'We\'ve sent a password reset link to\n${_emailController.text}',
          style: AppTextStyles.bodyLarge,
          textAlign: TextAlign.center,
        ).animate().fadeIn(delay: 500.ms),

        const SizedBox(height: 16),

        Text(
          'Check your inbox and follow the instructions.\nThe link expires in 10 minutes.',
          style: AppTextStyles.bodyMedium,
          textAlign: TextAlign.center,
        ).animate().fadeIn(delay: 600.ms),

        const SizedBox(height: 48),

        PrimaryButton(
          label: 'Back to Sign In',
          onPressed: () => context.go(AppRoutes.login),
        ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 20),

        Center(
          child: TextLinkButton(
            label: 'Resend Email',
            onPressed: () => setState(() => _emailSent = false),
          ),
        ).animate().fadeIn(delay: 800.ms),
      ],
    );
  }
}
