import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../common/buttons/app_buttons.dart';
import '../../common/widgets/animated_orb_background.dart';

class JournalCreateScreen extends StatefulWidget {
  const JournalCreateScreen({super.key});

  @override
  State<JournalCreateScreen> createState() => _JournalCreateScreenState();
}

class _JournalCreateScreenState extends State<JournalCreateScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  bool _isAnalyzing = false;
  bool _isSaving = false;
  String? _detectedMood;
  String? _aiInsight;
  int _wordCount = 0;

  final List<String> _moods = [
    '😊 Happy', '😌 Calm', '😢 Sad',
    '😰 Anxious', '😤 Angry', '⚡ Energetic', '😐 Neutral'
  ];
  String? _selectedMood;

  @override
  void initState() {
    super.initState();
    _contentController.addListener(() {
      final words = _contentController.text.trim().split(RegExp(r'\s+'));
      setState(() {
        _wordCount = _contentController.text.trim().isEmpty ? 0 : words.length;
      });
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _analyzeWithAI() {
    if (_contentController.text.trim().length < 20) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Write at least 20 characters for AI analysis')),
      );
      return;
    }

    setState(() => _isAnalyzing = true);

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
          _detectedMood = '😊 Happy';
          _aiInsight =
              'Your writing reflects positive energy and gratitude. The emotional tone suggests you\'re in a great headspace today. Keep nurturing this positivity!';
        });
      }
    });
  }

  void _saveJournal() {
    if (_contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please write something first')),
      );
      return;
    }

    setState(() => _isSaving = true);
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() => _isSaving = false);
        context.pop();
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
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        _buildDateBadge()
                            .animate()
                            .fadeIn(delay: 100.ms),
                        const SizedBox(height: 16),
                        _buildTitleField()
                            .animate()
                            .fadeIn(delay: 200.ms)
                            .slideY(begin: 0.1, end: 0),
                        const SizedBox(height: 16),
                        _buildContentField()
                            .animate()
                            .fadeIn(delay: 300.ms)
                            .slideY(begin: 0.1, end: 0),
                        const SizedBox(height: 16),
                        _buildMoodSelector()
                            .animate()
                            .fadeIn(delay: 400.ms),
                        if (_detectedMood != null || _aiInsight != null) ...[
                          const SizedBox(height: 16),
                          _buildAiResult()
                              .animate()
                              .fadeIn()
                              .slideY(begin: 0.2, end: 0),
                        ],
                        const SizedBox(height: 24),
                        _buildActions()
                            .animate()
                            .fadeIn(delay: 500.ms),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Row(
        children: [
          AppBackButton(onPressed: () => context.pop()),
          const SizedBox(width: 16),
          Text('New Journal', style: AppTextStyles.headingMedium),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surfaceGlass,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              '$_wordCount words',
              style: AppTextStyles.caption,
            ),
          ),
        ],
      ).animate().fadeIn(duration: 300.ms),
    );
  }

  Widget _buildDateBadge() {
    final now = DateTime.now();
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceGlass,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        '${months[now.month - 1]} ${now.day}, ${now.year}  •  ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}',
        style: AppTextStyles.caption,
      ),
    );
  }

  Widget _buildTitleField() {
    return TextField(
      controller: _titleController,
      style: AppTextStyles.headingXL,
      maxLines: 1,
      textInputAction: TextInputAction.next,
      decoration: const InputDecoration(
        hintText: 'Journal Title...',
        hintStyle: TextStyle(
          fontFamily: 'Syne',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.textHint,
        ),
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        contentPadding: EdgeInsets.zero,
      ),
      cursorColor: AppColors.primary,
    );
  }

  Widget _buildContentField() {
    return Container(
      constraints: const BoxConstraints(minHeight: 200),
      decoration: BoxDecoration(
        color: AppColors.surfaceGlass,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      padding: const EdgeInsets.all(18),
      child: TextField(
        controller: _contentController,
        style: AppTextStyles.bodyLarge,
        maxLines: null,
        keyboardType: TextInputType.multiline,
        decoration: const InputDecoration(
          hintText: 'What\'s on your mind today? Let your thoughts flow freely...',
          hintStyle: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 16,
            color: AppColors.textHint,
            height: 1.6,
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        cursorColor: AppColors.primary,
      ),
    );
  }

  Widget _buildMoodSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('How are you feeling?', style: AppTextStyles.labelLarge),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _moods.map((mood) {
            final isSelected = _selectedMood == mood;
            return GestureDetector(
              onTap: () => setState(() => _selectedMood = mood),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryGlow
                      : AppColors.surfaceGlass,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: isSelected ? 1.5 : 1,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.2),
                            blurRadius: 8,
                          )
                        ]
                      : null,
                ),
                child: Text(
                  mood,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.textSecondary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildAiResult() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.secondary.withValues(alpha: 0.12),
            AppColors.primary.withValues(alpha: 0.12),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.secondary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.secondary, AppColors.primary],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.psychology_rounded,
                    color: Colors.white, size: 18),
              ),
              const SizedBox(width: 10),
              Text('AI Analysis', style: AppTextStyles.labelMedium.copyWith(
                color: AppColors.secondary,
              )),
              const Spacer(),
              if (_detectedMood != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.moodHappy.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _detectedMood!,
                    style: AppTextStyles.bodyXSmall.copyWith(
                      color: AppColors.moodHappy,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          if (_aiInsight != null) ...[
            const SizedBox(height: 12),
            Text(_aiInsight!, style: AppTextStyles.bodySmall),
          ],
        ],
      ),
    );
  }

  Widget _buildActions() {
    return Column(
      children: [
        SecondaryButton(
          label: _isAnalyzing ? 'Analyzing...' : 'Analyze with AI ✨',
          onPressed: _isAnalyzing ? null : _analyzeWithAI,
          isLoading: _isAnalyzing,
          prefixIcon: _isAnalyzing
              ? null
              : const Icon(Icons.auto_awesome,
                  color: AppColors.primary, size: 20),
        ),
        const SizedBox(height: 12),
        PrimaryButton(
          label: 'Save Journal',
          onPressed: _saveJournal,
          isLoading: _isSaving,
          prefixIcon:
              const Icon(Icons.save_rounded, color: Colors.white, size: 20),
        ),
      ],
    );
  }
}
