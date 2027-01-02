// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get commonCancel => 'Vazgeç';

  @override
  String get commonSeeAll => 'Tümü';

  @override
  String get commonAdd => 'Ekle';

  @override
  String get commonToday => 'Bugün';

  @override
  String get commonTomorrow => 'Yarın';

  @override
  String get commonYesterday => 'Dün';

  @override
  String get commonNext => 'Devam';

  @override
  String get commonStart => 'Başla';

  @override
  String commonDaysAgo(int count) {
    return '$count gün önce';
  }

  @override
  String commonDayCount(int count) {
    return '$count gün';
  }

  @override
  String commonNoteCount(int count) {
    return '$count not';
  }

  @override
  String commonDayAndTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String get noteFallbackTitle => 'Not';

  @override
  String get studentFallbackName => 'Öğrenci';

  @override
  String get errorConnection => 'İnternet bağlantını kontrol edip tekrar dene.';

  @override
  String get errorServer =>
      'Sunucuya şu an ulaşılamıyor. Biraz sonra tekrar dene.';

  @override
  String get errorGeneric => 'Bir şeyler ters gitti. Lütfen tekrar dene.';

  @override
  String get navHome => 'Anasayfa';

  @override
  String get navNotes => 'Notlar';

  @override
  String get navExams => 'Sınavlarım';

  @override
  String get navCourses => 'Dersler';

  @override
  String get navProfile => 'Profil';

  @override
  String get authEmailLabel => 'E-posta';

  @override
  String get authEmailHint => 'ornek@mail.com';

  @override
  String get authPasswordLabel => 'Şifre';

  @override
  String get authLoginTitle => 'Tekrar hoş geldin';

  @override
  String get authLoginSubtitle => 'Devam etmek için hesabına giriş yap';

  @override
  String get authLoginPasswordHint => 'Şifreni gir';

  @override
  String get authLoginButton => 'Giriş Yap';

  @override
  String get authLoginLoading => 'Giriş yapılıyor...';

  @override
  String get authLoginNoAccountPrompt => 'Hesabın yok mu? ';

  @override
  String get authLoginSignUpAction => 'Kayıt ol';

  @override
  String get authLoginVerificationRequired =>
      'Hesabını doğrulaman gerekiyor. E-postana yeni bir kod gönderdik.';

  @override
  String get authSignupTitle => 'Hesap oluştur';

  @override
  String get authSignupSubtitle => 'Akıllı çalışma asistanına katıl';

  @override
  String get authNameLabel => 'Ad Soyad';

  @override
  String get authNameHint => 'Adını gir';

  @override
  String authSignupPasswordHint(int count) {
    return 'En az $count karakter';
  }

  @override
  String get authPasswordConfirmLabel => 'Şifre Tekrar';

  @override
  String get authPasswordConfirmHint => 'Şifreni tekrar gir';

  @override
  String get authSignupButton => 'Kayıt Ol';

  @override
  String get authSignupLoading => 'Hesap oluşturuluyor...';

  @override
  String get authSignupHaveAccountPrompt => 'Zaten hesabın var mı? ';

  @override
  String get authSignupLoginAction => 'Giriş yap';

  @override
  String get authVerifyTitle => 'E-postanı doğrula';

  @override
  String get authVerifySentTo => 'Doğrulama kodu şu adrese gönderildi:';

  @override
  String get authVerifyButton => 'Doğrula ve Devam Et';

  @override
  String get authVerifyLoading => 'Doğrulanıyor...';

  @override
  String get authResendPrompt => 'Kod gelmedi mi? ';

  @override
  String get authResendAction => 'Tekrar gönder';

  @override
  String authResendCountdown(String time) {
    return 'Tekrar gönder ($time)';
  }

  @override
  String get authLegalPrefix => 'Devam ederek ';

  @override
  String get authLegalMiddle => '\'nı ve ';

  @override
  String get authLegalSuffix => '\'nı kabul edersin.';

  @override
  String get authErrorNameMissing => 'Adını ve soyadını gir.';

  @override
  String get authErrorEmailMissing => 'E-posta adresini gir.';

  @override
  String get authErrorEmailInvalid => 'Geçerli bir e-posta adresi gir.';

  @override
  String get authErrorPasswordMissing => 'Şifreni gir.';

  @override
  String authErrorPasswordTooShort(int count) {
    return 'Şifre en az $count karakter olmalı.';
  }

  @override
  String get authErrorPasswordMismatch => 'Şifreler eşleşmiyor.';

  @override
  String get authErrorInvalidCredentials => 'E-posta veya şifre hatalı.';

  @override
  String get authErrorUserExists => 'Bu e-posta adresiyle zaten bir hesap var.';

  @override
  String get authErrorCodeInvalid => 'Kod hatalı ya da süresi dolmuş.';

  @override
  String get authErrorRateLimited =>
      'Çok fazla deneme yapıldı. Biraz bekleyip tekrar dene.';

  @override
  String get legalPrivacyPolicy => 'Gizlilik Politikası';

  @override
  String get legalTermsOfUse => 'Kullanım Şartları';

  @override
  String get onboardingSkip => 'Geç';

  @override
  String get onboardingContinue => 'Devam Et';

  @override
  String get onboardingTrackTitle => 'Derslerini Tek Yerden Takip Et';

  @override
  String get onboardingTrackBody =>
      'Tüm derslerini, notlarını ve ödevlerini tek bir uygulamada düzenli tut.';

  @override
  String get onboardingScanTitle => 'Notlarını Saniyeler İçinde Tara';

  @override
  String get onboardingScanBody =>
      'Kamerayla tarat, Dersai senin için düzenlesin ve özetlesin.';

  @override
  String get onboardingAiTitle => 'Yapay Zeka ile Daha Hızlı Öğren';

  @override
  String get onboardingAiBody =>
      'Konu özetleri ve akıllı hatırlatmalarla çalışma verimini artır.';

  @override
  String get homeGreetingMorning => 'Günaydın';

  @override
  String get homeGreetingAfternoon => 'İyi günler';

  @override
  String get homeGreetingEvening => 'İyi akşamlar';

  @override
  String get homeGreetingNight => 'İyi geceler';

  @override
  String homeGreetingLine(String greeting) {
    return '$greeting,';
  }

  @override
  String homeTodaysCourses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bugün $count dersin var.',
      zero: 'Bugün dersin yok.',
    );
    return '$_temp0';
  }

  @override
  String get homeSwitchToLight => 'Aydınlık moda geç';

  @override
  String get homeSwitchToDark => 'Karanlık moda geç';

  @override
  String get homeQuickAccess => 'Hızlı Erişim';

  @override
  String get homeScanTitle => 'Tara';

  @override
  String get homeScanSubtitle => 'Fotoğraftan not';

  @override
  String get homeVoiceTitle => 'Sesli Not';

  @override
  String get homeVoiceSubtitle => 'Konuş, yazıya dönsün';

  @override
  String get homeToolFlashcards => 'Kartlar';

  @override
  String get homeToolFocus => 'Odaklan';

  @override
  String get homeToolProgram => 'Program';

  @override
  String get homeToolGuide => 'Rehber';

  @override
  String get homeCoursesTitle => 'Derslerim';

  @override
  String get homeAddCourse => 'Ders Ekle';

  @override
  String get homeNoCoursesTitle => 'Henüz ders eklemedin';

  @override
  String get homeNoCoursesSubtitle =>
      'Notların ve sınavların derslere göre düzenlensin.';

  @override
  String homeCoursesLoadError(String error) {
    return 'Dersler yüklenemedi. $error';
  }

  @override
  String get homeCourseNoSchedule => 'Gün eklenmedi';

  @override
  String get homeExamsLoadError => 'Sınavlar yüklenemedi';

  @override
  String get homePullToRefresh => 'Yenilemek için ekranı aşağı çek.';

  @override
  String get homeNoExamsTitle => 'Yaklaşan sınavın yok';

  @override
  String get homeNoExamsSubtitle =>
      'Sınavını ekle, sana zamanında hatırlatalım.';

  @override
  String get homeExamNoCourse => 'Ders belirtilmedi';

  @override
  String get homeNextExamLabel => 'SIRADAKİ SINAV';

  @override
  String get homeRecentNotes => 'Son Notlar';

  @override
  String homeNotesLoadError(String error) {
    return 'Notlar yüklenemedi. $error';
  }

  @override
  String get homeNoNotes =>
      'Henüz notun yok. Tara ya da Sesli Not ile ilk notunu ekle.';

  @override
  String get howItWorksSkip => 'Atla';

  @override
  String get howItWorksScanTitle => 'Defterini tara';

  @override
  String get howItWorksScanBody =>
      'Kameranı sayfaya tut. Yazıların otomatik tanınır ve dijital nota dönüşür.';

  @override
  String get howItWorksVoiceTitle => 'Yazma, konuş';

  @override
  String get howItWorksVoiceBody =>
      'Mikrofona dokun ve anlat. Söylediklerin yazıya çevrilir ve seçtiğin derse kaydedilir.';

  @override
  String get howItWorksAiTitle => 'Yapay zeka toparlasın';

  @override
  String get howItWorksAiBody =>
      'Notlarındaki hataları düzeltir, karışık yazıları düzenler ve kısa bir özet çıkarır.';

  @override
  String get howItWorksCoursesTitle => 'Ders ve sınavların hep yanında';

  @override
  String get howItWorksCoursesBody =>
      'Derslerini ekle, notların derse göre toplansın. Yaklaşan sınavın anasayfada görünür.';

  @override
  String get howItWorksProgressTitle => 'İlerlemeni gör';

  @override
  String get howItWorksProgressBody =>
      'Profilinde kaç not aldığını, günlük serini ve hangi derse ne kadar çalıştığını takip et.';

  @override
  String get profileDarkMode => 'Karanlık Mod';

  @override
  String get profileAppTour => 'Uygulama Turunu Başlat';

  @override
  String get profileWeeklyGoal => 'Haftalık Hedef';

  @override
  String get profileDailyAi => 'Günlük Yapay Zeka Hakkı';

  @override
  String get profileSettings => 'Ayarlar';

  @override
  String profileLoadError(String error) {
    return 'Profil yüklenemedi. $error';
  }

  @override
  String get profileThisWeek => 'Bu Hafta';

  @override
  String get profileSubjectDistribution => 'Derslere Göre Dağılım';

  @override
  String get profileRecentActivity => 'Son Etkinlik';

  @override
  String get profileFocusTime => 'Odak Süresi';

  @override
  String get profileBadges => 'Rozetler';

  @override
  String get profileStatTotalNotes => 'Toplam\nNot';

  @override
  String get profileStatScannedNotes => 'Taranan\nNot';

  @override
  String get profileStatVoiceNotes => 'Sesli\nNot';

  @override
  String get profileStatCourses => 'Ders';

  @override
  String profileStreakActiveDays(int count) {
    return '$count gün aktif';
  }

  @override
  String get profileStreakThisWeek => 'bu hafta';

  @override
  String get profileStreakNotStarted => 'henüz başlamadı';

  @override
  String get profileWeekdayMon => 'Pt';

  @override
  String get profileWeekdayTue => 'Sa';

  @override
  String get profileWeekdayWed => 'Ça';

  @override
  String get profileWeekdayThu => 'Pe';

  @override
  String get profileWeekdayFri => 'Cu';

  @override
  String get profileWeekdaySat => 'Ct';

  @override
  String get profileWeekdaySun => 'Pz';

  @override
  String profileActivityVoice(String title) {
    return 'Sesli not eklendi: $title';
  }

  @override
  String profileActivityScanned(String title) {
    return '\"$title\" tarandı';
  }

  @override
  String profileActivityNote(String title) {
    return '\"$title\" notu eklendi';
  }

  @override
  String get profileAiRequests => 'Yapay zeka istekleri';

  @override
  String get profileScannedPages => 'Taranan sayfalar';

  @override
  String get profileAiResetNote => 'Haklar her gün gece yarısı yenilenir.';

  @override
  String get profileAccentColor => 'Vurgu Rengi';

  @override
  String profileGoalProgress(int done, int goal) {
    return 'Bu hafta $done / $goal not';
  }

  @override
  String get profileGoalReached => 'Haftalık hedefini tamamladın.';

  @override
  String profileGoalRemaining(int count) {
    return 'Hedefine ulaşmak için $count not daha.';
  }

  @override
  String get profileLogout => 'Çıkış Yap';

  @override
  String get profileDeleteAccount => 'Hesabı Sil';

  @override
  String get profileDeleteTitle => 'Hesabını sil';

  @override
  String get profileDeleteServerData =>
      'Hesap bilgilerin, notların, derslerin ve sınavların sunucudan kalıcı olarak silinir.';

  @override
  String get profileDeleteLocalData =>
      'Bu cihazdaki bilgi kartların, odak istatistiklerin ve ayarların temizlenir.';

  @override
  String get profileDeleteIrreversible => 'Bu işlem geri alınamaz.';

  @override
  String get profileAccountDeleted => 'Hesabın silindi.';

  @override
  String get badgeFirstNote => 'İlk Not';

  @override
  String get badgeTenNotes => '10 Not';

  @override
  String get badgeFiftyNotes => '50 Not';

  @override
  String get badgeFirstScan => 'İlk Tarama';

  @override
  String get badgeVoiceMaster => 'Sesli Usta';

  @override
  String get badgePlanner => 'Planlı';

  @override
  String get badgeCourseCollector => '3 Ders';

  @override
  String get badgeGoalReached => 'Hedef Tamam';

  @override
  String get badgeFocusHour => 'Odak Ustası';

  @override
  String get accentBlue => 'Mavi';

  @override
  String get accentPurple => 'Mor';

  @override
  String get accentGreen => 'Yeşil';

  @override
  String get accentOrange => 'Turuncu';

  @override
  String get accentPink => 'Pembe';

  @override
  String get accentTeal => 'Camgöbeği';

  @override
  String aiLimitRequestsReached(int limit) {
    return 'Bugünkü yapay zeka kullanım hakkın doldu ($limit/$limit). Yarın yenilenecek.';
  }

  @override
  String aiLimitImagesReached(int limit) {
    return 'Bugünkü görsel tarama hakkın doldu ($limit/$limit). Yarın yenilenecek.';
  }

  @override
  String aiLimitImagesLeft(int count) {
    return 'Bugün en fazla $count sayfa daha tarayabilirsin. Sayfa sayısını azaltıp tekrar dene.';
  }

  @override
  String commonMinutes(int count) {
    return '$count dk';
  }

  @override
  String get focusSummaryToday => 'Bugün';

  @override
  String get focusSummaryWeek => 'Bu hafta';

  @override
  String get focusSummaryTotal => 'Toplam';
}
