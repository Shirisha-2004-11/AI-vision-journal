import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/config/app_routes.dart';
import '../../common/inputs/app_inputs.dart';
import '../../common/widgets/animated_orb_background.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final _searchController = TextEditingController();

  final List<Map<String, dynamic>> _recentJournals = [
    {
      'title': 'Morning Reflection',
      'preview': 'Today I woke up feeling incredibly energized and ready...',
      'mood': 'Happy',
      'date': 'Today, 8:30 AM',
      'color': AppColors.moodHappy,
    },
    {
      'title': 'Midday Thoughts',
      'preview': 'The meeting went well, but I\'m feeling a bit overwhelmed...',
      'mood': 'Anxious',
      'date': 'Today, 1:00 PM',
      'color': AppColors.moodAnxious,
    },
    {
      'title': 'Evening Walk',
      'preview': 'Took a long walk by the lake and felt completely at peace...',
      'mood': 'Calm',
      'date': 'Yesterday',
      'color': AppColors.moodCalm,
    },
    {
      'title': 'Late Night Ideas',
      'preview': 'Can\'t sleep. Mind is racing with new project ideas...',
      'mood': 'Energetic',
      'date': '2 days ago',
      'color': AppColors.moodEnergetic,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
                _buildHeader(),
                Expanded(
                  child: _buildBody(),
                ),
              ],
            ),
          ),
          // FAB
          Positioned(
            bottom: 100,
            right: 24,
            child: _buildFAB(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Column(
        children: [
          // Top Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Good Morning 👋', style: AppTextStyles.caption),
                  const SizedBox(height: 2),
                  Text('Alex Johnson', style: AppTextStyles.headingLarge),
                ],
              ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.2, end: 0),

              Row(
                children: [
                  // Streak Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.moodHappy, Color(0xFFFF8F00)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.local_fire_department,
                            color: Colors.white, size: 16),
                        const SizedBox(width: 4),
                        Text('7 days',
                            style: AppTextStyles.labelSmall
                                .copyWith(color: Colors.white)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Avatar
                  GestureDetector(
                    onTap: () => context.push(AppRoutes.profile),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.secondary],
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: AppColors.primary.withValues(alpha: 0.5),
                            width: 2),
                      ),
                      child: const Icon(Icons.person_rounded,
                          color: Colors.white, size: 22),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 200.ms),
            ],
          ),

          const SizedBox(height: 20),

          // Search Bar
          AppSearchBar(
            controller: _searchController,
            hint: 'Search your journals...',
            onChanged: (val) {},
          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 28),

          // Mood Summary Card
          _buildMoodCard()
              .animate()
              .fadeIn(delay: 400.ms)
              .slideY(begin: 0.2, end: 0),

          const SizedBox(height: 28),

          // AI Insight Banner
          _buildAiInsight()
              .animate()
              .fadeIn(delay: 500.ms)
              .slideY(begin: 0.2, end: 0),

          const SizedBox(height: 28),

          // Recent Journals
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recent Journals', style: AppTextStyles.headingMedium),
              TextButton(
                onPressed: () {},
                child: Text('See All',
                    style: AppTextStyles.link.copyWith(
                        decoration: TextDecoration.none)),
              ),
            ],
          ).animate().fadeIn(delay: 550.ms),

          const SizedBox(height: 16),

          // Journal Cards
          ..._recentJournals.asMap().entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _buildJournalCard(entry.value)
                  .animate()
                  .fadeIn(delay: Duration(milliseconds: 600 + entry.key * 100))
                  .slideY(begin: 0.2, end: 0),
            );
          }),

          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildMoodCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A45), Color(0xFF0D0D30)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.surfaceBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.15),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text('Today\'s Mood', style: AppTextStyles.labelMedium),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.moodHappy.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: AppColors.moodHappy.withValues(alpha: 0.4)),
                ),
                child: Text(
                  '😊 Happy',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.moodHappy,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Mood Trend
          Row(
            children: [
              _buildMoodDot(AppColors.moodSad, 'Mon'),
              _buildMoodDot(AppColors.moodCalm, 'Tue'),
              _buildMoodDot(AppColors.moodNeutral, 'Wed'),
              _buildMoodDot(AppColors.moodHappy, 'Thu'),
              _buildMoodDot(AppColors.moodEnergetic, 'Fri'),
              _buildMoodDot(AppColors.moodCalm, 'Sat'),
              _buildMoodDot(AppColors.moodHappy, 'Sun', isToday: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMoodDot(Color color, String day, {bool isToday = false}) {
    return Expanded(
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: isToday ? 32 : 24,
            height: isToday ? 32 : 24,
            decoration: BoxDecoration(
              color: color.withValues(alpha: isToday ? 1.0 : 0.6),
              shape: BoxShape.circle,
              boxShadow: isToday
                  ? [
                      BoxShadow(
                        color: color.withValues(alpha: 0.5),
                        blurRadius: 12,
                        spreadRadius: 2,
                      )
                    ]
                  : null,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            day,
            style: AppTextStyles.bodyXSmall.copyWith(
              color: isToday ? AppColors.textPrimary : AppColors.textTertiary,
              fontWeight: isToday ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAiInsight() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.secondary.withValues(alpha: 0.15),
            AppColors.primary.withValues(alpha: 0.15),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: AppColors.secondary.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.secondary, AppColors.primary],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.psychology_rounded,
                color: Colors.white, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('AI Insight', style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.secondary,
                )),
                const SizedBox(height: 4),
                Text(
                  'You\'ve been 40% happier this week! Keep up the journaling streak.',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios_rounded,
              color: AppColors.textTertiary, size: 14),
        ],
      ),
    );
  }

  Widget _buildJournalCard(Map<String, dynamic> journal) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.backgroundCard,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.surfaceBorder),
          boxShadow: [
            BoxShadow(
              color: (journal['color'] as Color).withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Mood Color Bar
            Container(
              width: 4,
              height: 60,
              decoration: BoxDecoration(
                color: journal['color'] as Color,
                borderRadius: BorderRadius.circular(4),
                boxShadow: [
                  BoxShadow(
                    color: (journal['color'] as Color).withValues(alpha: 0.5),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(journal['title'] as String,
                          style: AppTextStyles.headingSmall),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: (journal['color'] as Color).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          journal['mood'] as String,
                          style: AppTextStyles.bodyXSmall.copyWith(
                            color: journal['color'] as Color,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    journal['preview'] as String,
                    style: AppTextStyles.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    journal['date'] as String,
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAB() {
    return GestureDetector(
      onTap: () => context.push(AppRoutes.journalCreate),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.secondary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.5),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 32),
      ),
    )
        .animate()
        .fadeIn(delay: 800.ms)
        .scale(begin: const Offset(0, 0), curve: Curves.elasticOut);
  }

  Widget _buildBottomNav() {
    final items = [
      (Icons.home_rounded, 'Home'),
      (Icons.book_rounded, 'Journal'),
      (Icons.insights_rounded, 'Insights'),
      (Icons.person_rounded, 'Profile'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        border: const Border(
          top: BorderSide(color: AppColors.divider),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items.asMap().entries.map((entry) {
              final isSelected = _currentIndex == entry.key;
              return GestureDetector(
                onTap: () {
                  setState(() => _currentIndex = entry.key);
                  if (entry.key == 3) context.push(AppRoutes.profile);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryGlow
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        entry.value.$1,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textTertiary,
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        entry.value.$2,
                        style: AppTextStyles.bodyXSmall.copyWith(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.textTertiary,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
