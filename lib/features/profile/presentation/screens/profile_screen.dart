import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../auth/presentation/providers/user_session_provider.dart';
import '../../../auth/presentation/screens/login_screen.dart';
import '../../../homepage/presentation/providers/homepage_providers.dart';
import '../../../focus/presentation/providers/focus_providers.dart';
import '../../../focus/presentation/widgets/focus_summary_card.dart';
import '../constants/profile_settings.dart';
import '../providers/profile_goal_providers.dart';
import '../providers/profile_providers.dart';
import '../widgets/ai_usage_card.dart';
import '../widgets/delete_account_dialog.dart';
import '../widgets/profile_accent_card.dart';
import '../widgets/profile_badges_row.dart';
import '../widgets/profile_delete_account_button.dart';
import '../widgets/profile_goal_card.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_logout_button.dart';
import '../widgets/profile_section_label.dart';
import '../widgets/profile_settings_card.dart';
import '../widgets/recent_activity_card.dart';
import '../widgets/subject_distribution_card.dart';
import '../widgets/weekly_streak_card.dart';
import '../../../../core/utils/error_messages.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _logout(BuildContext context, WidgetRef ref) {
    ref.read(userSessionProvider.notifier).signOut();
    _openLogin(context);
  }

  Future<void> _deleteAccount(BuildContext context) async {
    final deleted = await DeleteAccountDialog.show(context);
    if (!deleted || !context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Hesabın silindi.')));
    _openLogin(context);
  }

  void _openLogin(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(userProfileProvider);
    final fullName = ref.watch(userFullNameProvider);
    final profile =
        profileAsync.valueOrNull ?? buildProfilePlaceholder(fullName);
    final theme = Theme.of(context);
    final headerColor = theme.brightness == Brightness.dark
        ? theme.colorScheme.surface
        : theme.colorScheme.primary;

    return Scaffold(
      backgroundColor: headerColor,
      body: Column(
        children: [
          ProfileHeader(profile: profile),
          Expanded(
            child: _ProfileSheet(
              child: profileAsync.hasError && !profileAsync.hasValue
                  ? _ProfileError(error: profileAsync.error!)
                  : ListView(
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.screenPadding,
                        AppSpacing.lg,
                        AppSpacing.screenPadding,
                        AppSpacing.xl,
                      ),
                      children: [
                        const _WeeklyStreakSection(),
                        const _ProfileSection(
                          title: 'Haftalık Hedef',
                          child: ProfileGoalCard(),
                        ),
                        const _FocusSection(),
                        const _ProfileSection(
                          title: 'Günlük Yapay Zeka Hakkı',
                          child: AiUsageCard(),
                        ),
                        const _SubjectDistributionSection(),
                        const _BadgesSection(),
                        const _RecentActivitySection(),
                        const ProfileSectionLabel(title: 'Ayarlar'),
                        SizedBox(height: AppSpacing.sm + 2.h),
                        const ProfileSettingsCard(
                          entries: ProfileSettings.entries,
                        ),
                        SizedBox(height: AppSpacing.sm + 2.h),
                        const ProfileAccentCard(),
                        SizedBox(height: AppSpacing.md),
                        ProfileLogoutButton(onTap: () => _logout(context, ref)),
                        SizedBox(height: AppSpacing.sm),
                        ProfileDeleteAccountButton(
                          onTap: () => _deleteAccount(context),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileError extends StatelessWidget {
  const _ProfileError({required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.screenPadding),
        child: Text(
          'Profil yüklenemedi. ${describeError(error)}',
          textAlign: TextAlign.center,
          style: AppTextStyles.body(context.appColors.textSecondary),
        ),
      ),
    );
  }
}

class _ProfileSheet extends StatelessWidget {
  const _ProfileSheet({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.vertical(top: Radius.circular(AppRadius.lg));

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: radius,
      ),
      child: ClipRRect(borderRadius: radius, child: child),
    );
  }
}

class _WeeklyStreakSection extends ConsumerWidget {
  const _WeeklyStreakSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final streak = ref.watch(weeklyStreakProvider).valueOrNull;
    if (streak == null) return const SizedBox.shrink();

    return _ProfileSection(
      title: 'Bu Hafta',
      child: WeeklyStreakCard(streak: streak),
    );
  }
}

class _SubjectDistributionSection extends ConsumerWidget {
  const _SubjectDistributionSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subjects = ref.watch(subjectDistributionProvider).valueOrNull;
    if (subjects == null || subjects.isEmpty) return const SizedBox.shrink();

    return _ProfileSection(
      title: 'Derslere Göre Dağılım',
      child: SubjectDistributionCard(subjects: subjects),
    );
  }
}

class _RecentActivitySection extends ConsumerWidget {
  const _RecentActivitySection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activities = ref.watch(recentActivityProvider).valueOrNull;
    if (activities == null || activities.isEmpty) {
      return const SizedBox.shrink();
    }

    return _ProfileSection(
      title: 'Son Etkinlik',
      child: RecentActivityCard(activities: activities),
    );
  }
}

class _FocusSection extends ConsumerWidget {
  const _FocusSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _ProfileSection(
      title: 'Odak Süresi',
      child: FocusSummaryCard(summary: ref.watch(focusSummaryProvider)),
    );
  }
}

class _BadgesSection extends ConsumerWidget {
  const _BadgesSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _ProfileSection(
      title: 'Rozetler',
      child: ProfileBadgesRow(badges: ref.watch(profileBadgesProvider)),
    );
  }
}

class _ProfileSection extends StatelessWidget {
  const _ProfileSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileSectionLabel(title: title),
          SizedBox(height: AppSpacing.sm + 2.h),
          child,
        ],
      ),
    );
  }
}
