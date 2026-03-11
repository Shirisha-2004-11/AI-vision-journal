import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_vision_journal/core/constants/app_colors.dart';
import 'package:ai_vision_journal/core/constants/app_text_styles.dart';
import 'package:ai_vision_journal/core/config/app_routes.dart';
import 'package:ai_vision_journal/presentation/common/buttons/app_buttons.dart';
import 'package:ai_vision_journal/presentation/common/inputs/app_inputs.dart';
import 'package:ai_vision_journal/presentation/common/widgets/animated_orb_background.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmFocus = FocusNode();

  bool _isLoading = false;
  bool _agreeToTerms = false;

  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmError;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  void _validateAndRegister() {
    setState(() {
      _nameError = null;
      _emailError = null;
      _passwordError = null;
      _confirmError = null;
    });

    bool hasError = false;

    if (_nameController.text.trim().isEmpty) {
      setState(() => _nameError = 'Full name is required');
      hasError = true;
    }

    if (_emailController.text.isEmpty) {
      setState(() => _emailError = 'Email is required');
      hasError = true;
    } else if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(_emailController.text)) {
      setState(() => _emailError = 'Enter a valid email');
      hasError = true;
    }

    if (_passwordController.text.isEmpty) {
      setState(() => _passwordError = 'Password is required');
      hasError = true;
    } else if (_passwordController.text.length < 8) {
      setState(() => _passwordError = 'Minimum 8 characters required');
      hasError = true;
    }

    if (_confirmPasswordController.text != _passwordController.text) {
      setState(() => _confirmError = 'Passwords do not match');
      hasError = true;
    }

    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please agree to Terms & Privacy Policy')),
      );
      hasError = true;
    }

    if (!hasError) {
      setState(() => _isLoading = true);
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() => _isLoading = false);
          context.push(
            AppRoutes.otpVerification,
            extra: {
              'email': _emailController.text,
              'type': 'registration',
            },
          );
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
          const AnimatedOrbBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // Back Button
                  AppBackButton(onPressed: () => context.pop()),
                  const SizedBox(height: 32),

                  // Header
                  _buildHeader(),
                  const SizedBox(height: 40),

                  // Form
                  _buildForm(),
                  const SizedBox(height: 32),

                  // Login Link
                  _buildLoginLink(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Create\nAccount 🚀', style: AppTextStyles.displayLarge)
            .animate()
            .fadeIn(delay: 100.ms)
            .slideX(begin: -0.2, end: 0),
        const SizedBox(height: 12),
        Text(
          'Start your AI-powered\njourney today',
          style: AppTextStyles.bodyLarge,
        ).animate().fadeIn(delay: 200.ms),
      ],
    );
  }

  Widget _buildForm() {
    return Column(
      children: [
        // Full Name
        AppTextField(
          label: 'Full Name',
          hint: 'Enter your full name',
          controller: _nameController,
          focusNode: _nameFocus,
          errorText: _nameError,
          onChanged: (_) => setState(() => _nameError = null),
          onSubmitted: (_) => _emailFocus.requestFocus(),
          prefixIcon: const Icon(Icons.person_outline_rounded, size: 20),
        ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 16),

        // Email
        AppEmailField(
          controller: _emailController,
          focusNode: _emailFocus,
          errorText: _emailError,
          onChanged: (_) => setState(() => _emailError = null),
          onSubmitted: (_) => _passwordFocus.requestFocus(),
        ).animate().fadeIn(delay: 350.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 16),

        // Password
        AppPasswordField(
          label: 'Password',
          hint: 'Create a strong password',
          controller: _passwordController,
          focusNode: _passwordFocus,
          errorText: _passwordError,
          textInputAction: TextInputAction.next,
          onChanged: (_) => setState(() => _passwordError = null),
          onSubmitted: (_) => _confirmFocus.requestFocus(),
        ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 16),

        // Confirm Password
        AppPasswordField(
          label: 'Confirm Password',
          hint: 'Re-enter your password',
          controller: _confirmPasswordController,
          focusNode: _confirmFocus,
          errorText: _confirmError,
          textInputAction: TextInputAction.done,
          onChanged: (_) => setState(() => _confirmError = null),
          onSubmitted: (_) => _validateAndRegister(),
        ).animate().fadeIn(delay: 450.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 20),

        // Password Strength Indicator
        _buildPasswordStrength()
            .animate()
            .fadeIn(delay: 480.ms),

        const SizedBox(height: 20),

        // Terms & Conditions
        _buildTermsCheckbox()
            .animate()
            .fadeIn(delay: 500.ms),

        const SizedBox(height: 28),

        // Sign Up Button
        PrimaryButton(
          label: 'Create Account',
          onPressed: _validateAndRegister,
          isLoading: _isLoading,
        ).animate().fadeIn(delay: 550.ms).slideY(begin: 0.2, end: 0),
      ],
    );
  }

  Widget _buildPasswordStrength() {
    final password = _passwordController.text;
    int strength = 0;
    if (password.length >= 8) strength++;
    if (password.contains(RegExp(r'[A-Z]'))) strength++;
    if (password.contains(RegExp(r'[0-9]'))) strength++;
    if (password.contains(RegExp(r'[!@#\$%^&*]'))) strength++;

    final labels = ['Weak', 'Fair', 'Good', 'Strong'];
    final colors = [AppColors.error, AppColors.warning, AppColors.moodCalm, AppColors.success];

    if (password.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(4, (i) => Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
              decoration: BoxDecoration(
                color: i < strength ? colors[strength - 1] : AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          )),
        ),
        const SizedBox(height: 6),
        if (strength > 0)
          Text(
            'Password strength: ${labels[strength - 1]}',
            style: AppTextStyles.caption.copyWith(
              color: colors[strength - 1],
            ),
          ),
      ],
    );
  }

  Widget _buildTermsCheckbox() {
    return GestureDetector(
      onTap: () => setState(() => _agreeToTerms = !_agreeToTerms),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 20,
            height: 20,
            margin: const EdgeInsets.only(top: 2),
            decoration: BoxDecoration(
              color: _agreeToTerms ? AppColors.primary : Colors.transparent,
              border: Border.all(
                color: _agreeToTerms ? AppColors.primary : AppColors.border,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(6),
            ),
            child: _agreeToTerms
                ? const Icon(Icons.check, color: Colors.white, size: 14)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTextStyles.bodySmall,
                children: [
                  const TextSpan(text: 'I agree to the '),
                  TextSpan(
                    text: 'Terms of Service',
                    style: AppTextStyles.linkSmall,
                  ),
                  const TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: AppTextStyles.linkSmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginLink() {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Already have an account? ', style: AppTextStyles.bodyMedium),
          TextLinkButton(
            label: 'Sign In',
            onPressed: () => context.pop(),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 600.ms);
  }
}
