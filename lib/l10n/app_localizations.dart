import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @commonCancel.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get commonCancel;

  /// No description provided for @commonSeeAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get commonSeeAll;

  /// No description provided for @commonAdd.
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get commonAdd;

  /// No description provided for @commonToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün'**
  String get commonToday;

  /// No description provided for @commonTomorrow.
  ///
  /// In tr, this message translates to:
  /// **'Yarın'**
  String get commonTomorrow;

  /// No description provided for @commonYesterday.
  ///
  /// In tr, this message translates to:
  /// **'Dün'**
  String get commonYesterday;

  /// No description provided for @commonNext.
  ///
  /// In tr, this message translates to:
  /// **'Devam'**
  String get commonNext;

  /// No description provided for @commonStart.
  ///
  /// In tr, this message translates to:
  /// **'Başla'**
  String get commonStart;

  /// No description provided for @commonDaysAgo.
  ///
  /// In tr, this message translates to:
  /// **'{count} gün önce'**
  String commonDaysAgo(int count);

  /// No description provided for @commonDayCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} gün'**
  String commonDayCount(int count);

  /// No description provided for @commonNoteCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} not'**
  String commonNoteCount(int count);

  /// No description provided for @commonDayAndTime.
  ///
  /// In tr, this message translates to:
  /// **'{day}, {time}'**
  String commonDayAndTime(String day, String time);

  /// No description provided for @noteFallbackTitle.
  ///
  /// In tr, this message translates to:
  /// **'Not'**
  String get noteFallbackTitle;

  /// No description provided for @studentFallbackName.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenci'**
  String get studentFallbackName;

  /// No description provided for @errorConnection.
  ///
  /// In tr, this message translates to:
  /// **'İnternet bağlantını kontrol edip tekrar dene.'**
  String get errorConnection;

  /// No description provided for @errorServer.
  ///
  /// In tr, this message translates to:
  /// **'Sunucuya şu an ulaşılamıyor. Biraz sonra tekrar dene.'**
  String get errorServer;

  /// No description provided for @errorGeneric.
  ///
  /// In tr, this message translates to:
  /// **'Bir şeyler ters gitti. Lütfen tekrar dene.'**
  String get errorGeneric;

  /// No description provided for @navHome.
  ///
  /// In tr, this message translates to:
  /// **'Anasayfa'**
  String get navHome;

  /// No description provided for @navNotes.
  ///
  /// In tr, this message translates to:
  /// **'Notlar'**
  String get navNotes;

  /// No description provided for @navExams.
  ///
  /// In tr, this message translates to:
  /// **'Sınavlarım'**
  String get navExams;

  /// No description provided for @navCourses.
  ///
  /// In tr, this message translates to:
  /// **'Dersler'**
  String get navCourses;

  /// No description provided for @navProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @authEmailLabel.
  ///
  /// In tr, this message translates to:
  /// **'E-posta'**
  String get authEmailLabel;

  /// No description provided for @authEmailHint.
  ///
  /// In tr, this message translates to:
  /// **'ornek@mail.com'**
  String get authEmailHint;

  /// No description provided for @authPasswordLabel.
  ///
  /// In tr, this message translates to:
  /// **'Şifre'**
  String get authPasswordLabel;

  /// No description provided for @authLoginTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar hoş geldin'**
  String get authLoginTitle;

  /// No description provided for @authLoginSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Devam etmek için hesabına giriş yap'**
  String get authLoginSubtitle;

  /// No description provided for @authLoginPasswordHint.
  ///
  /// In tr, this message translates to:
  /// **'Şifreni gir'**
  String get authLoginPasswordHint;

  /// No description provided for @authLoginButton.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get authLoginButton;

  /// No description provided for @authLoginLoading.
  ///
  /// In tr, this message translates to:
  /// **'Giriş yapılıyor...'**
  String get authLoginLoading;

  /// No description provided for @authLoginNoAccountPrompt.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın yok mu? '**
  String get authLoginNoAccountPrompt;

  /// No description provided for @authLoginSignUpAction.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt ol'**
  String get authLoginSignUpAction;

  /// No description provided for @authLoginVerificationRequired.
  ///
  /// In tr, this message translates to:
  /// **'Hesabını doğrulaman gerekiyor. E-postana yeni bir kod gönderdik.'**
  String get authLoginVerificationRequired;

  /// No description provided for @authSignupTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesap oluştur'**
  String get authSignupTitle;

  /// No description provided for @authSignupSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Akıllı çalışma asistanına katıl'**
  String get authSignupSubtitle;

  /// No description provided for @authNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ad Soyad'**
  String get authNameLabel;

  /// No description provided for @authNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Adını gir'**
  String get authNameHint;

  /// No description provided for @authSignupPasswordHint.
  ///
  /// In tr, this message translates to:
  /// **'En az {count} karakter'**
  String authSignupPasswordHint(int count);

  /// No description provided for @authPasswordConfirmLabel.
  ///
  /// In tr, this message translates to:
  /// **'Şifre Tekrar'**
  String get authPasswordConfirmLabel;

  /// No description provided for @authPasswordConfirmHint.
  ///
  /// In tr, this message translates to:
  /// **'Şifreni tekrar gir'**
  String get authPasswordConfirmHint;

  /// No description provided for @authSignupButton.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt Ol'**
  String get authSignupButton;

  /// No description provided for @authSignupLoading.
  ///
  /// In tr, this message translates to:
  /// **'Hesap oluşturuluyor...'**
  String get authSignupLoading;

  /// No description provided for @authSignupHaveAccountPrompt.
  ///
  /// In tr, this message translates to:
  /// **'Zaten hesabın var mı? '**
  String get authSignupHaveAccountPrompt;

  /// No description provided for @authSignupLoginAction.
  ///
  /// In tr, this message translates to:
  /// **'Giriş yap'**
  String get authSignupLoginAction;

  /// No description provided for @authVerifyTitle.
  ///
  /// In tr, this message translates to:
  /// **'E-postanı doğrula'**
  String get authVerifyTitle;

  /// No description provided for @authVerifySentTo.
  ///
  /// In tr, this message translates to:
  /// **'Doğrulama kodu şu adrese gönderildi:'**
  String get authVerifySentTo;

  /// No description provided for @authVerifyButton.
  ///
  /// In tr, this message translates to:
  /// **'Doğrula ve Devam Et'**
  String get authVerifyButton;

  /// No description provided for @authVerifyLoading.
  ///
  /// In tr, this message translates to:
  /// **'Doğrulanıyor...'**
  String get authVerifyLoading;

  /// No description provided for @authResendPrompt.
  ///
  /// In tr, this message translates to:
  /// **'Kod gelmedi mi? '**
  String get authResendPrompt;

  /// No description provided for @authResendAction.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar gönder'**
  String get authResendAction;

  /// No description provided for @authResendCountdown.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar gönder ({time})'**
  String authResendCountdown(String time);

  /// No description provided for @authLegalPrefix.
  ///
  /// In tr, this message translates to:
  /// **'Devam ederek '**
  String get authLegalPrefix;

  /// No description provided for @authLegalMiddle.
  ///
  /// In tr, this message translates to:
  /// **'\'nı ve '**
  String get authLegalMiddle;

  /// No description provided for @authLegalSuffix.
  ///
  /// In tr, this message translates to:
  /// **'\'nı kabul edersin.'**
  String get authLegalSuffix;

  /// No description provided for @authErrorNameMissing.
  ///
  /// In tr, this message translates to:
  /// **'Adını ve soyadını gir.'**
  String get authErrorNameMissing;

  /// No description provided for @authErrorEmailMissing.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresini gir.'**
  String get authErrorEmailMissing;

  /// No description provided for @authErrorEmailInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli bir e-posta adresi gir.'**
  String get authErrorEmailInvalid;

  /// No description provided for @authErrorPasswordMissing.
  ///
  /// In tr, this message translates to:
  /// **'Şifreni gir.'**
  String get authErrorPasswordMissing;

  /// No description provided for @authErrorPasswordTooShort.
  ///
  /// In tr, this message translates to:
  /// **'Şifre en az {count} karakter olmalı.'**
  String authErrorPasswordTooShort(int count);

  /// No description provided for @authErrorPasswordMismatch.
  ///
  /// In tr, this message translates to:
  /// **'Şifreler eşleşmiyor.'**
  String get authErrorPasswordMismatch;

  /// No description provided for @authErrorInvalidCredentials.
  ///
  /// In tr, this message translates to:
  /// **'E-posta veya şifre hatalı.'**
  String get authErrorInvalidCredentials;

  /// No description provided for @authErrorUserExists.
  ///
  /// In tr, this message translates to:
  /// **'Bu e-posta adresiyle zaten bir hesap var.'**
  String get authErrorUserExists;

  /// No description provided for @authErrorCodeInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Kod hatalı ya da süresi dolmuş.'**
  String get authErrorCodeInvalid;

  /// No description provided for @authErrorRateLimited.
  ///
  /// In tr, this message translates to:
  /// **'Çok fazla deneme yapıldı. Biraz bekleyip tekrar dene.'**
  String get authErrorRateLimited;

  /// No description provided for @legalPrivacyPolicy.
  ///
  /// In tr, this message translates to:
  /// **'Gizlilik Politikası'**
  String get legalPrivacyPolicy;

  /// No description provided for @legalTermsOfUse.
  ///
  /// In tr, this message translates to:
  /// **'Kullanım Şartları'**
  String get legalTermsOfUse;

  /// No description provided for @onboardingSkip.
  ///
  /// In tr, this message translates to:
  /// **'Geç'**
  String get onboardingSkip;

  /// No description provided for @onboardingContinue.
  ///
  /// In tr, this message translates to:
  /// **'Devam Et'**
  String get onboardingContinue;

  /// No description provided for @onboardingTrackTitle.
  ///
  /// In tr, this message translates to:
  /// **'Derslerini Tek Yerden Takip Et'**
  String get onboardingTrackTitle;

  /// No description provided for @onboardingTrackBody.
  ///
  /// In tr, this message translates to:
  /// **'Tüm derslerini, notlarını ve ödevlerini tek bir uygulamada düzenli tut.'**
  String get onboardingTrackBody;

  /// No description provided for @onboardingScanTitle.
  ///
  /// In tr, this message translates to:
  /// **'Notlarını Saniyeler İçinde Tara'**
  String get onboardingScanTitle;

  /// No description provided for @onboardingScanBody.
  ///
  /// In tr, this message translates to:
  /// **'Kamerayla tarat, Dersai senin için düzenlesin ve özetlesin.'**
  String get onboardingScanBody;

  /// No description provided for @onboardingAiTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yapay Zeka ile Daha Hızlı Öğren'**
  String get onboardingAiTitle;

  /// No description provided for @onboardingAiBody.
  ///
  /// In tr, this message translates to:
  /// **'Konu özetleri ve akıllı hatırlatmalarla çalışma verimini artır.'**
  String get onboardingAiBody;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In tr, this message translates to:
  /// **'Günaydın'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In tr, this message translates to:
  /// **'İyi günler'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In tr, this message translates to:
  /// **'İyi akşamlar'**
  String get homeGreetingEvening;

  /// No description provided for @homeGreetingNight.
  ///
  /// In tr, this message translates to:
  /// **'İyi geceler'**
  String get homeGreetingNight;

  /// No description provided for @homeGreetingLine.
  ///
  /// In tr, this message translates to:
  /// **'{greeting},'**
  String homeGreetingLine(String greeting);

  /// No description provided for @homeTodaysCourses.
  ///
  /// In tr, this message translates to:
  /// **'{count, plural, =0{Bugün dersin yok.} other{Bugün {count} dersin var.}}'**
  String homeTodaysCourses(int count);

  /// No description provided for @homeSwitchToLight.
  ///
  /// In tr, this message translates to:
  /// **'Aydınlık moda geç'**
  String get homeSwitchToLight;

  /// No description provided for @homeSwitchToDark.
  ///
  /// In tr, this message translates to:
  /// **'Karanlık moda geç'**
  String get homeSwitchToDark;

  /// No description provided for @homeQuickAccess.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı Erişim'**
  String get homeQuickAccess;

  /// No description provided for @homeScanTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tara'**
  String get homeScanTitle;

  /// No description provided for @homeScanSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraftan not'**
  String get homeScanSubtitle;

  /// No description provided for @homeVoiceTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sesli Not'**
  String get homeVoiceTitle;

  /// No description provided for @homeVoiceSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Konuş, yazıya dönsün'**
  String get homeVoiceSubtitle;

  /// No description provided for @homeToolFlashcards.
  ///
  /// In tr, this message translates to:
  /// **'Kartlar'**
  String get homeToolFlashcards;

  /// No description provided for @homeToolFocus.
  ///
  /// In tr, this message translates to:
  /// **'Odaklan'**
  String get homeToolFocus;

  /// No description provided for @homeToolProgram.
  ///
  /// In tr, this message translates to:
  /// **'Program'**
  String get homeToolProgram;

  /// No description provided for @homeToolGuide.
  ///
  /// In tr, this message translates to:
  /// **'Rehber'**
  String get homeToolGuide;

  /// No description provided for @homeCoursesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Derslerim'**
  String get homeCoursesTitle;

  /// No description provided for @homeAddCourse.
  ///
  /// In tr, this message translates to:
  /// **'Ders Ekle'**
  String get homeAddCourse;

  /// No description provided for @homeNoCoursesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Henüz ders eklemedin'**
  String get homeNoCoursesTitle;

  /// No description provided for @homeNoCoursesSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Notların ve sınavların derslere göre düzenlensin.'**
  String get homeNoCoursesSubtitle;

  /// No description provided for @homeCoursesLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Dersler yüklenemedi. {error}'**
  String homeCoursesLoadError(String error);

  /// No description provided for @homeCourseNoSchedule.
  ///
  /// In tr, this message translates to:
  /// **'Gün eklenmedi'**
  String get homeCourseNoSchedule;

  /// No description provided for @homeExamsLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Sınavlar yüklenemedi'**
  String get homeExamsLoadError;

  /// No description provided for @homePullToRefresh.
  ///
  /// In tr, this message translates to:
  /// **'Yenilemek için ekranı aşağı çek.'**
  String get homePullToRefresh;

  /// No description provided for @homeNoExamsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan sınavın yok'**
  String get homeNoExamsTitle;

  /// No description provided for @homeNoExamsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Sınavını ekle, sana zamanında hatırlatalım.'**
  String get homeNoExamsSubtitle;

  /// No description provided for @homeExamNoCourse.
  ///
  /// In tr, this message translates to:
  /// **'Ders belirtilmedi'**
  String get homeExamNoCourse;

  /// No description provided for @homeNextExamLabel.
  ///
  /// In tr, this message translates to:
  /// **'SIRADAKİ SINAV'**
  String get homeNextExamLabel;

  /// No description provided for @homeRecentNotes.
  ///
  /// In tr, this message translates to:
  /// **'Son Notlar'**
  String get homeRecentNotes;

  /// No description provided for @homeNotesLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Notlar yüklenemedi. {error}'**
  String homeNotesLoadError(String error);

  /// No description provided for @homeNoNotes.
  ///
  /// In tr, this message translates to:
  /// **'Henüz notun yok. Tara ya da Sesli Not ile ilk notunu ekle.'**
  String get homeNoNotes;

  /// No description provided for @howItWorksSkip.
  ///
  /// In tr, this message translates to:
  /// **'Atla'**
  String get howItWorksSkip;

  /// No description provided for @howItWorksScanTitle.
  ///
  /// In tr, this message translates to:
  /// **'Defterini tara'**
  String get howItWorksScanTitle;

  /// No description provided for @howItWorksScanBody.
  ///
  /// In tr, this message translates to:
  /// **'Kameranı sayfaya tut. Yazıların otomatik tanınır ve dijital nota dönüşür.'**
  String get howItWorksScanBody;

  /// No description provided for @howItWorksVoiceTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yazma, konuş'**
  String get howItWorksVoiceTitle;

  /// No description provided for @howItWorksVoiceBody.
  ///
  /// In tr, this message translates to:
  /// **'Mikrofona dokun ve anlat. Söylediklerin yazıya çevrilir ve seçtiğin derse kaydedilir.'**
  String get howItWorksVoiceBody;

  /// No description provided for @howItWorksAiTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zeka toparlasın'**
  String get howItWorksAiTitle;

  /// No description provided for @howItWorksAiBody.
  ///
  /// In tr, this message translates to:
  /// **'Notlarındaki hataları düzeltir, karışık yazıları düzenler ve kısa bir özet çıkarır.'**
  String get howItWorksAiBody;

  /// No description provided for @howItWorksCoursesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ders ve sınavların hep yanında'**
  String get howItWorksCoursesTitle;

  /// No description provided for @howItWorksCoursesBody.
  ///
  /// In tr, this message translates to:
  /// **'Derslerini ekle, notların derse göre toplansın. Yaklaşan sınavın anasayfada görünür.'**
  String get howItWorksCoursesBody;

  /// No description provided for @howItWorksProgressTitle.
  ///
  /// In tr, this message translates to:
  /// **'İlerlemeni gör'**
  String get howItWorksProgressTitle;

  /// No description provided for @howItWorksProgressBody.
  ///
  /// In tr, this message translates to:
  /// **'Profilinde kaç not aldığını, günlük serini ve hangi derse ne kadar çalıştığını takip et.'**
  String get howItWorksProgressBody;

  /// No description provided for @profileDarkMode.
  ///
  /// In tr, this message translates to:
  /// **'Karanlık Mod'**
  String get profileDarkMode;

  /// No description provided for @profileAppTour.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama Turunu Başlat'**
  String get profileAppTour;

  /// No description provided for @profileWeeklyGoal.
  ///
  /// In tr, this message translates to:
  /// **'Haftalık Hedef'**
  String get profileWeeklyGoal;

  /// No description provided for @profileDailyAi.
  ///
  /// In tr, this message translates to:
  /// **'Günlük Yapay Zeka Hakkı'**
  String get profileDailyAi;

  /// No description provided for @profileSettings.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get profileSettings;

  /// No description provided for @profileLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Profil yüklenemedi. {error}'**
  String profileLoadError(String error);

  /// No description provided for @profileThisWeek.
  ///
  /// In tr, this message translates to:
  /// **'Bu Hafta'**
  String get profileThisWeek;

  /// No description provided for @profileSubjectDistribution.
  ///
  /// In tr, this message translates to:
  /// **'Derslere Göre Dağılım'**
  String get profileSubjectDistribution;

  /// No description provided for @profileRecentActivity.
  ///
  /// In tr, this message translates to:
  /// **'Son Etkinlik'**
  String get profileRecentActivity;

  /// No description provided for @profileFocusTime.
  ///
  /// In tr, this message translates to:
  /// **'Odak Süresi'**
  String get profileFocusTime;

  /// No description provided for @profileBadges.
  ///
  /// In tr, this message translates to:
  /// **'Rozetler'**
  String get profileBadges;

  /// No description provided for @profileStatTotalNotes.
  ///
  /// In tr, this message translates to:
  /// **'Toplam\nNot'**
  String get profileStatTotalNotes;

  /// No description provided for @profileStatScannedNotes.
  ///
  /// In tr, this message translates to:
  /// **'Taranan\nNot'**
  String get profileStatScannedNotes;

  /// No description provided for @profileStatVoiceNotes.
  ///
  /// In tr, this message translates to:
  /// **'Sesli\nNot'**
  String get profileStatVoiceNotes;

  /// No description provided for @profileStatCourses.
  ///
  /// In tr, this message translates to:
  /// **'Ders'**
  String get profileStatCourses;

  /// No description provided for @profileStreakActiveDays.
  ///
  /// In tr, this message translates to:
  /// **'{count} gün aktif'**
  String profileStreakActiveDays(int count);

  /// No description provided for @profileStreakThisWeek.
  ///
  /// In tr, this message translates to:
  /// **'bu hafta'**
  String get profileStreakThisWeek;

  /// No description provided for @profileStreakNotStarted.
  ///
  /// In tr, this message translates to:
  /// **'henüz başlamadı'**
  String get profileStreakNotStarted;

  /// No description provided for @profileWeekdayMon.
  ///
  /// In tr, this message translates to:
  /// **'Pt'**
  String get profileWeekdayMon;

  /// No description provided for @profileWeekdayTue.
  ///
  /// In tr, this message translates to:
  /// **'Sa'**
  String get profileWeekdayTue;

  /// No description provided for @profileWeekdayWed.
  ///
  /// In tr, this message translates to:
  /// **'Ça'**
  String get profileWeekdayWed;

  /// No description provided for @profileWeekdayThu.
  ///
  /// In tr, this message translates to:
  /// **'Pe'**
  String get profileWeekdayThu;

  /// No description provided for @profileWeekdayFri.
  ///
  /// In tr, this message translates to:
  /// **'Cu'**
  String get profileWeekdayFri;

  /// No description provided for @profileWeekdaySat.
  ///
  /// In tr, this message translates to:
  /// **'Ct'**
  String get profileWeekdaySat;

  /// No description provided for @profileWeekdaySun.
  ///
  /// In tr, this message translates to:
  /// **'Pz'**
  String get profileWeekdaySun;

  /// No description provided for @profileActivityVoice.
  ///
  /// In tr, this message translates to:
  /// **'Sesli not eklendi: {title}'**
  String profileActivityVoice(String title);

  /// No description provided for @profileActivityScanned.
  ///
  /// In tr, this message translates to:
  /// **'\"{title}\" tarandı'**
  String profileActivityScanned(String title);

  /// No description provided for @profileActivityNote.
  ///
  /// In tr, this message translates to:
  /// **'\"{title}\" notu eklendi'**
  String profileActivityNote(String title);

  /// No description provided for @profileAiRequests.
  ///
  /// In tr, this message translates to:
  /// **'Yapay zeka istekleri'**
  String get profileAiRequests;

  /// No description provided for @profileScannedPages.
  ///
  /// In tr, this message translates to:
  /// **'Taranan sayfalar'**
  String get profileScannedPages;

  /// No description provided for @profileAiResetNote.
  ///
  /// In tr, this message translates to:
  /// **'Haklar her gün gece yarısı yenilenir.'**
  String get profileAiResetNote;

  /// No description provided for @profileAccentColor.
  ///
  /// In tr, this message translates to:
  /// **'Vurgu Rengi'**
  String get profileAccentColor;

  /// No description provided for @profileGoalProgress.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta {done} / {goal} not'**
  String profileGoalProgress(int done, int goal);

  /// No description provided for @profileGoalReached.
  ///
  /// In tr, this message translates to:
  /// **'Haftalık hedefini tamamladın.'**
  String get profileGoalReached;

  /// No description provided for @profileGoalRemaining.
  ///
  /// In tr, this message translates to:
  /// **'Hedefine ulaşmak için {count} not daha.'**
  String profileGoalRemaining(int count);

  /// No description provided for @profileLogout.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış Yap'**
  String get profileLogout;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesabı Sil'**
  String get profileDeleteAccount;

  /// No description provided for @profileDeleteTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabını sil'**
  String get profileDeleteTitle;

  /// No description provided for @profileDeleteServerData.
  ///
  /// In tr, this message translates to:
  /// **'Hesap bilgilerin, notların, derslerin ve sınavların sunucudan kalıcı olarak silinir.'**
  String get profileDeleteServerData;

  /// No description provided for @profileDeleteLocalData.
  ///
  /// In tr, this message translates to:
  /// **'Bu cihazdaki bilgi kartların, odak istatistiklerin ve ayarların temizlenir.'**
  String get profileDeleteLocalData;

  /// No description provided for @profileDeleteIrreversible.
  ///
  /// In tr, this message translates to:
  /// **'Bu işlem geri alınamaz.'**
  String get profileDeleteIrreversible;

  /// No description provided for @profileAccountDeleted.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın silindi.'**
  String get profileAccountDeleted;

  /// No description provided for @badgeFirstNote.
  ///
  /// In tr, this message translates to:
  /// **'İlk Not'**
  String get badgeFirstNote;

  /// No description provided for @badgeTenNotes.
  ///
  /// In tr, this message translates to:
  /// **'10 Not'**
  String get badgeTenNotes;

  /// No description provided for @badgeFiftyNotes.
  ///
  /// In tr, this message translates to:
  /// **'50 Not'**
  String get badgeFiftyNotes;

  /// No description provided for @badgeFirstScan.
  ///
  /// In tr, this message translates to:
  /// **'İlk Tarama'**
  String get badgeFirstScan;

  /// No description provided for @badgeVoiceMaster.
  ///
  /// In tr, this message translates to:
  /// **'Sesli Usta'**
  String get badgeVoiceMaster;

  /// No description provided for @badgePlanner.
  ///
  /// In tr, this message translates to:
  /// **'Planlı'**
  String get badgePlanner;

  /// No description provided for @badgeCourseCollector.
  ///
  /// In tr, this message translates to:
  /// **'3 Ders'**
  String get badgeCourseCollector;

  /// No description provided for @badgeGoalReached.
  ///
  /// In tr, this message translates to:
  /// **'Hedef Tamam'**
  String get badgeGoalReached;

  /// No description provided for @badgeFocusHour.
  ///
  /// In tr, this message translates to:
  /// **'Odak Ustası'**
  String get badgeFocusHour;

  /// No description provided for @accentBlue.
  ///
  /// In tr, this message translates to:
  /// **'Mavi'**
  String get accentBlue;

  /// No description provided for @accentPurple.
  ///
  /// In tr, this message translates to:
  /// **'Mor'**
  String get accentPurple;

  /// No description provided for @accentGreen.
  ///
  /// In tr, this message translates to:
  /// **'Yeşil'**
  String get accentGreen;

  /// No description provided for @accentOrange.
  ///
  /// In tr, this message translates to:
  /// **'Turuncu'**
  String get accentOrange;

  /// No description provided for @accentPink.
  ///
  /// In tr, this message translates to:
  /// **'Pembe'**
  String get accentPink;

  /// No description provided for @accentTeal.
  ///
  /// In tr, this message translates to:
  /// **'Camgöbeği'**
  String get accentTeal;

  /// No description provided for @aiLimitRequestsReached.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü yapay zeka kullanım hakkın doldu ({limit}/{limit}). Yarın yenilenecek.'**
  String aiLimitRequestsReached(int limit);

  /// No description provided for @aiLimitImagesReached.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü görsel tarama hakkın doldu ({limit}/{limit}). Yarın yenilenecek.'**
  String aiLimitImagesReached(int limit);

  /// No description provided for @aiLimitImagesLeft.
  ///
  /// In tr, this message translates to:
  /// **'Bugün en fazla {count} sayfa daha tarayabilirsin. Sayfa sayısını azaltıp tekrar dene.'**
  String aiLimitImagesLeft(int count);

  /// No description provided for @commonMinutes.
  ///
  /// In tr, this message translates to:
  /// **'{count} dk'**
  String commonMinutes(int count);

  /// No description provided for @focusSummaryToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün'**
  String get focusSummaryToday;

  /// No description provided for @focusSummaryWeek.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta'**
  String get focusSummaryWeek;

  /// No description provided for @focusSummaryTotal.
  ///
  /// In tr, this message translates to:
  /// **'Toplam'**
  String get focusSummaryTotal;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
