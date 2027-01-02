import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/models/onboarding_page_data.dart';

abstract final class OnboardingMockData {
  static List<OnboardingPageData> pages(AppLocalizations l10n) => [
    OnboardingPageData(
      icon: Icons.menu_book_rounded,
      title: l10n.onboardingTrackTitle,
      description: l10n.onboardingTrackBody,
    ),
    OnboardingPageData(
      icon: Icons.document_scanner_rounded,
      title: l10n.onboardingScanTitle,
      description: l10n.onboardingScanBody,
    ),
    OnboardingPageData(
      icon: Icons.auto_awesome_rounded,
      title: l10n.onboardingAiTitle,
      description: l10n.onboardingAiBody,
    ),
  ];
}
