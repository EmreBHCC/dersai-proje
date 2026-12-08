import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../auth/presentation/providers/user_session_provider.dart';
import '../../../auth/presentation/screens/login_screen.dart';
import '../../data/mock/profile_mock_data.dart';
import '../providers/profile_providers.dart';
import '../widgets/premium_banner.dart';
import '../widgets/profile_badges_row.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_logout_button.dart';
import '../widgets/profile_section_label.dart';
import '../widgets/profile_settings_card.dart';
import '../widgets/recent_activity_card.dart';
import '../widgets/subject_distribution_card.dart';
import '../widgets/weekly_streak_card.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _logout(BuildContext context, WidgetRef ref) {
    ref.read(userSessionProvider.notifier).signOut();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(userProfileProvider);
    final weeklyStreakAsync = ref.watch(weeklyStreakProvider);
    final subjectsAsync = ref.watch(subjectDistributionProvider);
    final badges = ref.watch(profileBadgesProvider);
    final activities = ref.watch(recentActivityProvider);
    final settings = ref.watch(settingsEntriesProvider);

    final theme = Theme.of(context);
    final headerColor = theme.brightness == Brightness.dark
        ? theme.colorScheme.surface
        : theme.colorScheme.primary;

    return profileAsync.when(
      loading: () => Scaffold(
        backgroundColor: headerColor,
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Scaffold(
        backgroundColor: headerColor,
        body: Center(child: Text('Bir hata oluştu: $error')),
      ),
      data: (profile) {
        final subjects = subjectsAsync.value ?? [];
        final weeklyStreak =
            weeklyStreakAsync.value ?? ProfileMockData.weeklyStreak;

        return Scaffold(
          backgroundColor: headerColor,
          body: Column(
            children: [
              ProfileHeader(profile: profile),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: theme.scaffoldBackgroundColor,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(AppRadius.lg),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(AppRadius.lg),
                    ),
                    child: ListView(
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.screenPadding,
                        AppSpacing.lg,
                        AppSpacing.screenPadding,
                        AppSpacing.xl,
                      ),
                      children: [
                        ProfileSectionLabel(
                          title: 'Bu Hafta',
                          actionLabel: 'Geçmiş →',
                          onActionTap: () {},
                        ),
                        SizedBox(height: AppSpacing.sm + 2.h),
                        WeeklyStreakCard(streak: weeklyStreak),
                        SizedBox(height: AppSpacing.lg),
                        const ProfileSectionLabel(title: 'Derslere Göre Dağılım'),
                        SizedBox(height: AppSpacing.sm + 2.h),
                        SubjectDistributionCard(subjects: subjects),
                        SizedBox(height: AppSpacing.lg),
                        ProfileSectionLabel(
                          title: 'Rozetler',
                          actionLabel: 'Tümü →',
                          onActionTap: () {},
                        ),
                        SizedBox(height: AppSpacing.sm + 2.h),
                        ProfileBadgesRow(badges: badges),
                        SizedBox(height: AppSpacing.lg),
                        const ProfileSectionLabel(title: 'Son Etkinlik'),
                        SizedBox(height: AppSpacing.sm + 2.h),
                        RecentActivityCard(activities: activities),
                        SizedBox(height: AppSpacing.lg),
                        const ProfileSectionLabel(title: 'Ayarlar'),
                        SizedBox(height: AppSpacing.sm + 2.h),
                        ProfileSettingsCard(entries: settings),
                        SizedBox(height: AppSpacing.md),
                        PremiumBanner(onTap: () {}),
                        SizedBox(height: AppSpacing.md),
                        ProfileLogoutButton(onTap: () => _logout(context, ref)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}