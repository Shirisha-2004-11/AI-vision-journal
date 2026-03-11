import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/config/app_routes.dart';
import '../../common/buttons/app_buttons.dart';
import '../../common/widgets/animated_orb_background.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          const AnimatedOrbBackground(),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeader(context),
                  _buildStats(),
                  _buildMenuSection(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
      child: Column(
        children: [
          Row(
            children: [
              AppBackButton(onPressed: () => context.pop()),
              const Spacer(),
              Text('Profile', style: AppTextStyles.headingMedium),
              const Spacer(),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.edit_outlined,
                    color: AppColors.textPrimary),
              ),
            ],
          ).animate().fadeIn(duration: 300.ms),

          const SizedBox(height: 32),

          // Avatar
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.5), width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.4),
                      blurRadius: 24,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: const Icon(Icons.person_rounded,
                    color: Colors.white, size: 48),
              ),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
                child:
                    const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 16),
              ),
            ],
          )
              .animate()
              .fadeIn(delay: 200.ms)
              .scale(begin: const Offset(0.5, 0.5), curve: Curves.elasticOut),

          const SizedBox(height: 16),

          Text('Alex Johnson', style: AppTextStyles.headingXL)
              .animate()
              .fadeIn(delay: 300.ms),
          const SizedBox(height: 4),
          Text('alex.johnson@email.com', style: AppTextStyles.bodyMedium)
              .animate()
              .fadeIn(delay: 350.ms),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.workspace_premium_rounded,
                    color: Colors.white, size: 16),
                const SizedBox(width: 6),
                Text('Premium Member',
                    style: AppTextStyles.labelSmall
                        .copyWith(color: Colors.white)),
              ],
            ),
          ).animate().fadeIn(delay: 400.ms),
        ],
      ),
    );
  }

  Widget _buildStats() {
    final stats = [
      ('42', 'Journals', Icons.book_rounded),
      ('7', 'Day Streak', Icons.local_fire_department),
      ('85%', 'Happy Days', Icons.sentiment_satisfied_alt_rounded),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: stats.asMap().entries.map((entry) {
          final stat = entry.value;
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(
                  right: entry.key < stats.length - 1 ? 12 : 0),
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.surfaceBorder),
              ),
              child: Column(
                children: [
                  Icon(stat.$3, color: AppColors.primary, size: 22),
                  const SizedBox(height: 8),
                  Text(stat.$1, style: AppTextStyles.displaySmall),
                  const SizedBox(height: 4),
                  Text(stat.$2, style: AppTextStyles.caption),
                ],
              ),
            )
                .animate()
                .fadeIn(delay: Duration(milliseconds: 450 + entry.key * 100))
                .slideY(begin: 0.2, end: 0),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context) {
    final menuItems = [
      _MenuItem(Icons.notifications_outlined, 'Notifications', AppColors.moodCalm, () {}),
      _MenuItem(Icons.security_outlined, 'Privacy & Security', AppColors.moodHappy, () {}),
      _MenuItem(Icons.palette_outlined, 'Appearance', AppColors.primary, () {}),
      _MenuItem(Icons.backup_outlined, 'Backup & Sync', AppColors.secondary, () {}),
      _MenuItem(Icons.help_outline_rounded, 'Help & Support', AppColors.moodEnergetic, () {}),
      _MenuItem(Icons.logout_rounded, 'Sign Out', AppColors.error,
          () => context.go(AppRoutes.login)),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Settings', style: AppTextStyles.headingMedium)
              .animate()
              .fadeIn(delay: 600.ms),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.surfaceBorder),
            ),
            child: Column(
              children: menuItems.asMap().entries.map((entry) {
                final item = entry.value;
                final isLast = entry.key == menuItems.length - 1;
                return Column(
                  children: [
                    ListTile(
                      onTap: item.onTap,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 4),
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: item.color.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item.icon, color: item.color, size: 20),
                      ),
                      title: Text(item.label,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: item.label == 'Sign Out'
                                ? AppColors.error
                                : AppColors.textPrimary,
                          )),
                      trailing: item.label != 'Sign Out'
                          ? const Icon(Icons.arrow_forward_ios_rounded,
                              color: AppColors.textTertiary, size: 14)
                          : null,
                    ),
                    if (!isLast)
                      const Divider(
                          height: 1,
                          indent: 20,
                          endIndent: 20,
                          color: AppColors.divider),
                  ],
                );
              }).toList(),
            ),
          )
              .animate()
              .fadeIn(delay: 700.ms)
              .slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _MenuItem(this.icon, this.label, this.color, this.onTap);
}
