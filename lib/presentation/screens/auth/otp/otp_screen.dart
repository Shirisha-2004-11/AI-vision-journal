import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:ai_vision_journal/core/constants/app_colors.dart';
import 'package:ai_vision_journal/core/constants/app_text_styles.dart';
import 'package:ai_vision_journal/core/config/app_config.dart';
import 'package:ai_vision_journal/core/config/app_routes.dart';
import 'package:ai_vision_journal/presentation/common/buttons/app_buttons.dart';
import 'package:ai_vision_journal/presentation/common/widgets/animated_orb_background.dart';

class OtpScreen extends StatefulWidget {
  final String email;
  final String type; // 'registration', 'forgot_password', 'phone'

  const OtpScreen({
    super.key,
    required this.email,
    required this.type,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen>
    with SingleTickerProviderStateMixin {
  final _otpController = TextEditingController();
  final _focusNode = FocusNode();

  bool _isLoading = false;
  bool _isVerified = false;
  String? _errorText;

  int _timerSeconds = AppConfig.otpExpirySeconds;
  Timer? _timer;
  bool _canResend = false;

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );
  }

  void _startTimer() {
    _timerSeconds = AppConfig.otpExpirySeconds;
    _canResend = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_timerSeconds > 0) {
          _timerSeconds--;
        } else {
          _canResend = true;
          timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _otpController.dispose();
    _focusNode.dispose();
    _timer?.cancel();
    _shakeController.dispose();
    super.dispose();
  }

  String get _timerText {
    final minutes = _timerSeconds ~/ 60;
    final seconds = _timerSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _verifyOtp() {
    if (_otpController.text.length < AppConfig.otpLength) {
      setState(() => _errorText = 'Please enter the complete OTP');
      _shakeController.forward(from: 0);
      return;
    }

    setState(() {
      _isLoading = true;
      _errorText = null;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      // Simulate success (in real app, validate with server)
      if (_otpController.text == '123456') {
        setState(() {
          _isLoading = false;
          _isVerified = true;
        });
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) context.go(AppRoutes.home);
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorText = 'Invalid OTP. Please try again.';
        });
        _shakeController.forward(from: 0);
        _otpController.clear();
      }
    });
  }

  void _resendOtp() {
    if (!_canResend) return;
    _startTimer();
    _otpController.clear();
    setState(() => _errorText = null);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('OTP sent successfully!')),
    );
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
                  if (!_isVerified)
                    AppBackButton(onPressed: () => context.pop()),
                  const SizedBox(height: 40),

                  Expanded(
                    child: _isVerified
                        ? _buildSuccessState()
                        : _buildOtpForm(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtpForm() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.secondary, AppColors.primary],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondary.withValues(alpha: 0.4),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(Icons.verified_outlined,
                color: Colors.white, size: 40),
          )
              .animate()
              .fadeIn(duration: 500.ms)
              .scale(begin: const Offset(0.5, 0.5), curve: Curves.elasticOut),

          const SizedBox(height: 32),

          Text('Verify\nEmail OTP 📱', style: AppTextStyles.displayLarge)
              .animate()
              .fadeIn(delay: 200.ms)
              .slideX(begin: -0.2, end: 0),

          const SizedBox(height: 12),

          RichText(
            text: TextSpan(
              style: AppTextStyles.bodyLarge,
              children: [
                const TextSpan(text: 'We\'ve sent a 6-digit OTP to\n'),
                TextSpan(
                  text: widget.email,
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 300.ms),

          const SizedBox(height: 48),

          // OTP Input
          AnimatedBuilder(
            animation: _shakeAnimation,
            builder: (context, child) {
              final dx = _shakeController.isAnimating
                  ? 8 * (0.5 - _shakeAnimation.value).abs() * 2
                  : 0.0;
              return Transform.translate(
                offset: Offset(dx, 0),
                child: child,
              );
            },
            child: Center(
              child: Pinput(
                controller: _otpController,
                focusNode: _focusNode,
                length: AppConfig.otpLength,
                autofocus: true,
                onCompleted: (_) => _verifyOtp(),
                defaultPinTheme: PinTheme(
                  width: 52,
                  height: 60,
                  textStyle: AppTextStyles.otpDigit,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceGlass,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.border,
                      width: 1.5,
                    ),
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: 52,
                  height: 60,
                  textStyle: AppTextStyles.otpDigit,
                  decoration: BoxDecoration(
                    color: AppColors.primaryGlow,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.primary,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.25),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
                submittedPinTheme: PinTheme(
                  width: 52,
                  height: 60,
                  textStyle: AppTextStyles.otpDigit.copyWith(
                    color: AppColors.primary,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryGlow,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.primary,
                      width: 1.5,
                    ),
                  ),
                ),
                errorPinTheme: PinTheme(
                  width: 52,
                  height: 60,
                  textStyle: AppTextStyles.otpDigit.copyWith(
                    color: AppColors.error,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.errorLight.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.error, width: 1.5),
                  ),
                ),
              ),
            ),
          ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),

          // Error Text
          if (_errorText != null) ...[
            const SizedBox(height: 12),
            Center(
              child: Text(
                _errorText!,
                style: AppTextStyles.inputError,
              ),
            ),
          ],

          const SizedBox(height: 16),

          // Timer
          Center(
            child: _canResend
                ? GestureDetector(
                    onTap: _resendOtp,
                    child: RichText(
                      text: TextSpan(
                        style: AppTextStyles.bodyMedium,
                        children: [
                          const TextSpan(text: "Didn't receive OTP? "),
                          TextSpan(
                            text: 'Resend',
                            style: AppTextStyles.link,
                          ),
                        ],
                      ),
                    ),
                  )
                : RichText(
                    text: TextSpan(
                      style: AppTextStyles.bodyMedium,
                      children: [
                        const TextSpan(text: 'Resend OTP in '),
                        TextSpan(
                          text: _timerText,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
          ).animate().fadeIn(delay: 500.ms),

          const SizedBox(height: 40),

          PrimaryButton(
            label: 'Verify OTP',
            onPressed: _otpController.text.length == AppConfig.otpLength
                ? _verifyOtp
                : null,
            isLoading: _isLoading,
          ).animate().fadeIn(delay: 550.ms).slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }

  Widget _buildSuccessState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Success Animation
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [AppColors.success, Color(0xFF1B5E20)],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.success.withValues(alpha: 0.4),
                blurRadius: 40,
                spreadRadius: 8,
              ),
            ],
          ),
          child: const Icon(Icons.verified_rounded,
              color: Colors.white, size: 64),
        )
            .animate()
            .scale(
              begin: const Offset(0, 0),
              end: const Offset(1, 1),
              curve: Curves.elasticOut,
              duration: 800.ms,
            )
            .fadeIn(),

        const SizedBox(height: 40),

        Text(
          'Verified! 🎉',
          style: AppTextStyles.displayMedium,
          textAlign: TextAlign.center,
        ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.3, end: 0),

        const SizedBox(height: 16),

        Text(
          'Your account has been\nsuccessfully verified!',
          style: AppTextStyles.bodyLarge,
          textAlign: TextAlign.center,
        ).animate().fadeIn(delay: 500.ms),

        const SizedBox(height: 16),

        Text(
          'Redirecting you to the app...',
          style: AppTextStyles.caption,
          textAlign: TextAlign.center,
        ).animate().fadeIn(delay: 600.ms),

        const SizedBox(height: 32),

        const CircularProgressIndicator(
          color: AppColors.primary,
          strokeWidth: 2,
        ).animate().fadeIn(delay: 700.ms),
      ],
    );
  }
}
