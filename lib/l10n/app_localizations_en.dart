// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSeeAll => 'See all';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonToday => 'Today';

  @override
  String get commonTomorrow => 'Tomorrow';

  @override
  String get commonYesterday => 'Yesterday';

  @override
  String get commonNext => 'Next';

  @override
  String get commonStart => 'Get started';

  @override
  String commonDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String commonDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String commonNoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
    );
    return '$_temp0';
  }

  @override
  String commonDayAndTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String get noteFallbackTitle => 'Note';

  @override
  String get studentFallbackName => 'Student';

  @override
  String get errorConnection => 'Check your internet connection and try again.';

  @override
  String get errorServer =>
      'We can\'t reach the server right now. Please try again in a moment.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get navHome => 'Home';

  @override
  String get navNotes => 'Notes';

  @override
  String get navExams => 'Exams';

  @override
  String get navCourses => 'Courses';

  @override
  String get navProfile => 'Profile';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authEmailHint => 'name@example.com';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authLoginTitle => 'Welcome back';

  @override
  String get authLoginSubtitle => 'Sign in to your account to continue';

  @override
  String get authLoginPasswordHint => 'Enter your password';

  @override
  String get authLoginButton => 'Sign In';

  @override
  String get authLoginLoading => 'Signing in...';

  @override
  String get authLoginNoAccountPrompt => 'Don\'t have an account? ';

  @override
  String get authLoginSignUpAction => 'Sign up';

  @override
  String get authLoginVerificationRequired =>
      'You need to verify your account. We\'ve sent a new code to your email.';

  @override
  String get authSignupTitle => 'Create account';

  @override
  String get authSignupSubtitle => 'Join your smart study assistant';

  @override
  String get authNameLabel => 'Full name';

  @override
  String get authNameHint => 'Enter your name';

  @override
  String authSignupPasswordHint(int count) {
    return 'At least $count characters';
  }

  @override
  String get authPasswordConfirmLabel => 'Confirm password';

  @override
  String get authPasswordConfirmHint => 'Re-enter your password';

  @override
  String get authSignupButton => 'Sign Up';

  @override
  String get authSignupLoading => 'Creating account...';

  @override
  String get authSignupHaveAccountPrompt => 'Already have an account? ';

  @override
  String get authSignupLoginAction => 'Sign in';

  @override
  String get authVerifyTitle => 'Verify your email';

  @override
  String get authVerifySentTo => 'We sent a verification code to:';

  @override
  String get authVerifyButton => 'Verify and Continue';

  @override
  String get authVerifyLoading => 'Verifying...';

  @override
  String get authResendPrompt => 'Didn\'t get the code? ';

  @override
  String get authResendAction => 'Resend';

  @override
  String authResendCountdown(String time) {
    return 'Resend ($time)';
  }

  @override
  String get authLegalPrefix => 'By continuing, you agree to the ';

  @override
  String get authLegalMiddle => ' and the ';

  @override
  String get authLegalSuffix => '.';

  @override
  String get authErrorNameMissing => 'Enter your full name.';

  @override
  String get authErrorEmailMissing => 'Enter your email address.';

  @override
  String get authErrorEmailInvalid => 'Enter a valid email address.';

  @override
  String get authErrorPasswordMissing => 'Enter your password.';

  @override
  String authErrorPasswordTooShort(int count) {
    return 'Password must be at least $count characters.';
  }

  @override
  String get authErrorPasswordMismatch => 'Passwords don\'t match.';

  @override
  String get authErrorInvalidCredentials => 'Incorrect email or password.';

  @override
  String get authErrorUserExists =>
      'An account with this email already exists.';

  @override
  String get authErrorCodeInvalid => 'The code is incorrect or has expired.';

  @override
  String get authErrorRateLimited =>
      'Too many attempts. Please wait a moment and try again.';

  @override
  String get legalPrivacyPolicy => 'Privacy Policy';

  @override
  String get legalTermsOfUse => 'Terms of Use';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingTrackTitle => 'All Your Courses in One Place';

  @override
  String get onboardingTrackBody =>
      'Keep your courses, notes and assignments organised in a single app.';

  @override
  String get onboardingScanTitle => 'Scan Your Notes in Seconds';

  @override
  String get onboardingScanBody =>
      'Scan with your camera and let DersAI organise and summarise it for you.';

  @override
  String get onboardingAiTitle => 'Learn Faster with AI';

  @override
  String get onboardingAiBody =>
      'Boost your study time with topic summaries and smart reminders.';

  @override
  String get homeGreetingMorning => 'Good morning';

  @override
  String get homeGreetingAfternoon => 'Good afternoon';

  @override
  String get homeGreetingEvening => 'Good evening';

  @override
  String get homeGreetingNight => 'Good night';

  @override
  String homeGreetingLine(String greeting) {
    return '$greeting,';
  }

  @override
  String homeTodaysCourses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have $count classes today.',
      one: 'You have 1 class today.',
      zero: 'No classes today.',
    );
    return '$_temp0';
  }

  @override
  String get homeSwitchToLight => 'Switch to light mode';

  @override
  String get homeSwitchToDark => 'Switch to dark mode';

  @override
  String get homeQuickAccess => 'Quick Access';

  @override
  String get homeScanTitle => 'Scan';

  @override
  String get homeScanSubtitle => 'Note from a photo';

  @override
  String get homeVoiceTitle => 'Voice Note';

  @override
  String get homeVoiceSubtitle => 'Speak, get text';

  @override
  String get homeToolFlashcards => 'Cards';

  @override
  String get homeToolFocus => 'Focus';

  @override
  String get homeToolProgram => 'Schedule';

  @override
  String get homeToolGuide => 'Guide';

  @override
  String get homeCoursesTitle => 'My Courses';

  @override
  String get homeAddCourse => 'Add Course';

  @override
  String get homeNoCoursesTitle => 'You haven\'t added any courses yet';

  @override
  String get homeNoCoursesSubtitle =>
      'Keep your notes and exams organised by course.';

  @override
  String homeCoursesLoadError(String error) {
    return 'Couldn\'t load courses. $error';
  }

  @override
  String get homeCourseNoSchedule => 'No days set';

  @override
  String get homeExamsLoadError => 'Couldn\'t load exams';

  @override
  String get homePullToRefresh => 'Pull down to refresh.';

  @override
  String get homeNoExamsTitle => 'No upcoming exams';

  @override
  String get homeNoExamsSubtitle =>
      'Add an exam and we\'ll remind you in time.';

  @override
  String get homeExamNoCourse => 'No course set';

  @override
  String get homeNextExamLabel => 'NEXT EXAM';

  @override
  String get homeRecentNotes => 'Recent Notes';

  @override
  String homeNotesLoadError(String error) {
    return 'Couldn\'t load notes. $error';
  }

  @override
  String get homeNoNotes =>
      'No notes yet. Add your first one with Scan or Voice Note.';

  @override
  String get howItWorksSkip => 'Skip';

  @override
  String get howItWorksScanTitle => 'Scan your notebook';

  @override
  String get howItWorksScanBody =>
      'Point your camera at the page. Your writing is recognised automatically and becomes a digital note.';

  @override
  String get howItWorksVoiceTitle => 'Don\'t type, talk';

  @override
  String get howItWorksVoiceBody =>
      'Tap the microphone and speak. What you say is turned into text and saved to the course you choose.';

  @override
  String get howItWorksAiTitle => 'Let AI tidy it up';

  @override
  String get howItWorksAiBody =>
      'It fixes mistakes in your notes, cleans up messy writing and writes a short summary.';

  @override
  String get howItWorksCoursesTitle => 'Courses and exams, always at hand';

  @override
  String get howItWorksCoursesBody =>
      'Add your courses and your notes are grouped by course. Your next exam shows up on the home screen.';

  @override
  String get howItWorksProgressTitle => 'See your progress';

  @override
  String get howItWorksProgressBody =>
      'Track how many notes you\'ve taken, your daily streak and how much you study each course on your profile.';

  @override
  String get profileDarkMode => 'Dark Mode';

  @override
  String get profileAppTour => 'Start App Tour';

  @override
  String get profileWeeklyGoal => 'Weekly Goal';

  @override
  String get profileDailyAi => 'Daily AI Allowance';

  @override
  String get profileSettings => 'Settings';

  @override
  String profileLoadError(String error) {
    return 'Couldn\'t load your profile. $error';
  }

  @override
  String get profileThisWeek => 'This Week';

  @override
  String get profileSubjectDistribution => 'Notes by Course';

  @override
  String get profileRecentActivity => 'Recent Activity';

  @override
  String get profileFocusTime => 'Focus Time';

  @override
  String get profileBadges => 'Badges';

  @override
  String get profileStatTotalNotes => 'Total\nNotes';

  @override
  String get profileStatScannedNotes => 'Scanned\nNotes';

  @override
  String get profileStatVoiceNotes => 'Voice\nNotes';

  @override
  String get profileStatCourses => 'Courses';

  @override
  String profileStreakActiveDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active days',
      one: '1 active day',
    );
    return '$_temp0';
  }

  @override
  String get profileStreakThisWeek => 'this week';

  @override
  String get profileStreakNotStarted => 'not started yet';

  @override
  String get profileWeekdayMon => 'Mo';

  @override
  String get profileWeekdayTue => 'Tu';

  @override
  String get profileWeekdayWed => 'We';

  @override
  String get profileWeekdayThu => 'Th';

  @override
  String get profileWeekdayFri => 'Fr';

  @override
  String get profileWeekdaySat => 'Sa';

  @override
  String get profileWeekdaySun => 'Su';

  @override
  String profileActivityVoice(String title) {
    return 'Voice note added: $title';
  }

  @override
  String profileActivityScanned(String title) {
    return 'Scanned \"$title\"';
  }

  @override
  String profileActivityNote(String title) {
    return 'Added note \"$title\"';
  }

  @override
  String get profileAiRequests => 'AI requests';

  @override
  String get profileScannedPages => 'Scanned pages';

  @override
  String get profileAiResetNote => 'Allowances reset every day at midnight.';

  @override
  String get profileAccentColor => 'Accent Color';

  @override
  String profileGoalProgress(int done, int goal) {
    return '$done / $goal notes this week';
  }

  @override
  String get profileGoalReached => 'You\'ve reached your weekly goal.';

  @override
  String profileGoalRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more notes to reach your goal.',
      one: '1 more note to reach your goal.',
    );
    return '$_temp0';
  }

  @override
  String get profileLogout => 'Sign Out';

  @override
  String get profileDeleteAccount => 'Delete Account';

  @override
  String get profileDeleteTitle => 'Delete your account';

  @override
  String get profileDeleteServerData =>
      'Your account details, notes, courses and exams will be permanently deleted from our servers.';

  @override
  String get profileDeleteLocalData =>
      'Your flashcards, focus stats and settings on this device will be cleared.';

  @override
  String get profileDeleteIrreversible => 'This can\'t be undone.';

  @override
  String get profileAccountDeleted => 'Your account has been deleted.';

  @override
  String get badgeFirstNote => 'First Note';

  @override
  String get badgeTenNotes => '10 Notes';

  @override
  String get badgeFiftyNotes => '50 Notes';

  @override
  String get badgeFirstScan => 'First Scan';

  @override
  String get badgeVoiceMaster => 'Voice Pro';

  @override
  String get badgePlanner => 'Planner';

  @override
  String get badgeCourseCollector => '3 Courses';

  @override
  String get badgeGoalReached => 'Goal Met';

  @override
  String get badgeFocusHour => 'Focus Master';

  @override
  String get accentBlue => 'Blue';

  @override
  String get accentPurple => 'Purple';

  @override
  String get accentGreen => 'Green';

  @override
  String get accentOrange => 'Orange';

  @override
  String get accentPink => 'Pink';

  @override
  String get accentTeal => 'Teal';

  @override
  String aiLimitRequestsReached(int limit) {
    return 'You\'ve used today\'s AI allowance ($limit/$limit). It resets tomorrow.';
  }

  @override
  String aiLimitImagesReached(int limit) {
    return 'You\'ve used today\'s scan allowance ($limit/$limit). It resets tomorrow.';
  }

  @override
  String aiLimitImagesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You can scan up to $count more pages today. Remove some pages and try again.',
      one: 'You can scan 1 more page today. Remove some pages and try again.',
    );
    return '$_temp0';
  }

  @override
  String commonMinutes(int count) {
    return '$count min';
  }

  @override
  String get focusSummaryToday => 'Today';

  @override
  String get focusSummaryWeek => 'This week';

  @override
  String get focusSummaryTotal => 'Total';
}
