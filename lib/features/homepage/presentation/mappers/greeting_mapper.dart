import '../../../../l10n/app_localizations.dart';

String greetingFor(DateTime time, AppLocalizations l10n) {
  final hour = time.hour;
  if (hour >= 5 && hour < 12) return l10n.homeGreetingMorning;
  if (hour >= 12 && hour < 18) return l10n.homeGreetingAfternoon;
  if (hour >= 18 && hour < 22) return l10n.homeGreetingEvening;
  return l10n.homeGreetingNight;
}
