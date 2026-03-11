import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_vision_journal/core/constants/app_colors.dart';
import 'package:ai_vision_journal/core/constants/app_text_styles.dart';
import 'package:ai_vision_journal/core/config/app_routes.dart';
import 'package:ai_vision_journal/presentation/common/buttons/app_buttons.dart';
import 'package:ai_vision_journal/presentation/common/widgets/animated_orb_background.dart';

class VerificationScreen extends StatefulWidget {
  final String email;

  const VerificationScreen({super.key, required this.email});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _resendEmail() async {
    setState(() => _isResending = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isResending = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Verification email resent successfully!'),
          backgroundColor: AppColors.success,
        ),
      );
    }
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
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Pulsing Email Icon
                  AnimatedBuilder(
                    animation: _pulseAnimation,
                    builder: (_, child) => Transform.scale(
                      scale: _pulseAnimation.value,
                      child: child,
                    ),
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.secondary],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.4),
                            blurRadius: 40,
                            spreadRadius: 8,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.mark_email_unread_outlined,
                        color: Colors.white,
                        size: 56,
                      ),
                    ),
                  ).animate().fadeIn(duration: 600.ms).scale(
                        begin: const Offset(0.5, 0.5),
                        curve: Curves.elasticOut,
                      ),

                  const SizedBox(height: 48),

                  Text(
                    'Check Your\nEmail 📬',
                    style: AppTextStyles.displayLarge,
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2, end: 0),

                  const SizedBox(height: 16),

                  Text(
                    'We\'ve sent a verification link to',
                    style: AppTextStyles.bodyLarge,
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 400.ms),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.primaryGlow,
                      borderRadius: BorderRadius.circular(12),
                      border:
                          Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                    ),
                    child: Text(
                      widget.email,
                      style: AppTextStyles.labelLarge.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ).animate().fadeIn(delay: 450.ms).scale(
                        begin: const Offset(0.8, 0.8),
                        curve: Curves.elasticOut,
                      ),

                  const SizedBox(height: 16),

                  Text(
                    'Click the link in the email to verify\nyour account and get started.',
                    style: AppTextStyles.bodyMedium,
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 500.ms),

                  const SizedBox(height: 48),

                  // Steps
                  _buildSteps().animate().fadeIn(delay: 600.ms),

                  const SizedBox(height: 48),

                  // Open Email App Button
                  PrimaryButton(
                    label: 'Open Email App',
                    onPressed: () {},
                    prefixIcon: const Icon(Icons.open_in_new_rounded,
                        color: Colors.white, size: 20),
                  ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.2, end: 0),

                  const SizedBox(height: 16),

                  SecondaryButton(
                    label: 'Resend Email',
                    onPressed: _resendEmail,
                    isLoading: _isResending,
                    prefixIcon: const Icon(Icons.refresh_rounded,
                        color: AppColors.primary, size: 20),
                  ).animate().fadeIn(delay: 750.ms).slideY(begin: 0.2, end: 0),

                  const SizedBox(height: 24),

                  TextLinkButton(
                    label: 'Back to Sign In',
                    onPressed: () => context.go(AppRoutes.login),
                  ).animate().fadeIn(delay: 800.ms),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSteps() {
    final steps = [
      ('1', 'Open the email we sent you'),
      ('2', 'Click "Verify Email" button'),
      ('3', 'You\'re all set! Start journaling'),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceGlass,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: steps.map((step) {
          final isLast = steps.last == step;
          return Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, AppColors.secondary],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        step.$1,
                        style: AppTextStyles.labelMedium.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Text(step.$2, style: AppTextStyles.bodyMedium),
                ],
              ),
              if (!isLast) ...[
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Container(
                    width: 2,
                    height: 16,
                    color: AppColors.border,
                  ),
                ),
                const SizedBox(height: 4),
              ],
            ],
          );
        }).toList(),
      ),
    );
  }
}
