import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_az.dart';
import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('az'),
    Locale('en'),
    Locale('ru'),
    Locale('tr'),
  ];

  /// No description provided for @languageTitle.
  ///
  /// In az, this message translates to:
  /// **'Dil seçimi'**
  String get languageTitle;

  /// No description provided for @systemLanguage.
  ///
  /// In az, this message translates to:
  /// **'Sistem dili'**
  String get systemLanguage;

  /// No description provided for @continueButton.
  ///
  /// In az, this message translates to:
  /// **'Davam et'**
  String get continueButton;

  /// No description provided for @settingsTitle.
  ///
  /// In az, this message translates to:
  /// **'Ayarlar'**
  String get settingsTitle;

  /// No description provided for @languageSaveError.
  ///
  /// In az, this message translates to:
  /// **'Dil seçimi saxlanmadı. Yenidən cəhd edin'**
  String get languageSaveError;

  /// No description provided for @authGenericError.
  ///
  /// In az, this message translates to:
  /// **'Xəta baş verdi, yenidən cəhd edin'**
  String get authGenericError;

  /// No description provided for @authEmailLabel.
  ///
  /// In az, this message translates to:
  /// **'Email'**
  String get authEmailLabel;

  /// No description provided for @authEmailHint.
  ///
  /// In az, this message translates to:
  /// **'Emailinizi daxil edin'**
  String get authEmailHint;

  /// No description provided for @authEmailExample.
  ///
  /// In az, this message translates to:
  /// **'example@email.com'**
  String get authEmailExample;

  /// No description provided for @authEmailRequired.
  ///
  /// In az, this message translates to:
  /// **'Email daxil edin'**
  String get authEmailRequired;

  /// No description provided for @authEmailInvalid.
  ///
  /// In az, this message translates to:
  /// **'Düzgün email daxil edin'**
  String get authEmailInvalid;

  /// No description provided for @authPasswordLabel.
  ///
  /// In az, this message translates to:
  /// **'Şifrə'**
  String get authPasswordLabel;

  /// No description provided for @authPasswordHint.
  ///
  /// In az, this message translates to:
  /// **'Şifrənizi daxil edin'**
  String get authPasswordHint;

  /// No description provided for @authPasswordRequired.
  ///
  /// In az, this message translates to:
  /// **'Şifrə daxil edin'**
  String get authPasswordRequired;

  /// No description provided for @authPasswordMinLength.
  ///
  /// In az, this message translates to:
  /// **'Şifrə ən az 6 simvol olmalıdır'**
  String get authPasswordMinLength;

  /// No description provided for @authConfirmPasswordLabel.
  ///
  /// In az, this message translates to:
  /// **'Şifrəni təsdiqlə'**
  String get authConfirmPasswordLabel;

  /// No description provided for @authConfirmPasswordHint.
  ///
  /// In az, this message translates to:
  /// **'Şifrənizi təkrar daxil edin'**
  String get authConfirmPasswordHint;

  /// No description provided for @authConfirmPasswordRequired.
  ///
  /// In az, this message translates to:
  /// **'Şifrəni təsdiqləyin'**
  String get authConfirmPasswordRequired;

  /// No description provided for @authPasswordsDoNotMatch.
  ///
  /// In az, this message translates to:
  /// **'Şifrələr uyğun deyil'**
  String get authPasswordsDoNotMatch;

  /// No description provided for @authLoginTitle.
  ///
  /// In az, this message translates to:
  /// **'Daxil ol'**
  String get authLoginTitle;

  /// No description provided for @authLoginButton.
  ///
  /// In az, this message translates to:
  /// **'Daxil ol'**
  String get authLoginButton;

  /// No description provided for @authForgotPasswordLink.
  ///
  /// In az, this message translates to:
  /// **'Şifrənizi unutmusunuz?'**
  String get authForgotPasswordLink;

  /// No description provided for @authOr.
  ///
  /// In az, this message translates to:
  /// **'və ya'**
  String get authOr;

  /// No description provided for @authContinueWithGoogle.
  ///
  /// In az, this message translates to:
  /// **'Google ilə davam et'**
  String get authContinueWithGoogle;

  /// No description provided for @authNoAccount.
  ///
  /// In az, this message translates to:
  /// **'Hesabın yoxdur?'**
  String get authNoAccount;

  /// No description provided for @authRegisterLink.
  ///
  /// In az, this message translates to:
  /// **'Qeydiyyat'**
  String get authRegisterLink;

  /// No description provided for @authHaveAccount.
  ///
  /// In az, this message translates to:
  /// **'Hesabın var?'**
  String get authHaveAccount;

  /// No description provided for @authRegisterButton.
  ///
  /// In az, this message translates to:
  /// **'Qeydiyyatdan keç'**
  String get authRegisterButton;

  /// No description provided for @authFirstNameLabel.
  ///
  /// In az, this message translates to:
  /// **'Ad'**
  String get authFirstNameLabel;

  /// No description provided for @authFirstNameHint.
  ///
  /// In az, this message translates to:
  /// **'Adınızı daxil edin'**
  String get authFirstNameHint;

  /// No description provided for @authLastNameLabel.
  ///
  /// In az, this message translates to:
  /// **'Soyad'**
  String get authLastNameLabel;

  /// No description provided for @authLastNameHint.
  ///
  /// In az, this message translates to:
  /// **'Soyadınızı daxil edin'**
  String get authLastNameHint;

  /// No description provided for @authGoogleIdTokenMissing.
  ///
  /// In az, this message translates to:
  /// **'Google ID token alınmadı. Yenidən cəhd edin.'**
  String get authGoogleIdTokenMissing;

  /// No description provided for @authGoogleLoginFailed.
  ///
  /// In az, this message translates to:
  /// **'Google ilə giriş mümkün olmadı. Yenidən cəhd edin.'**
  String get authGoogleLoginFailed;

  /// No description provided for @authGoogleLoginError.
  ///
  /// In az, this message translates to:
  /// **'Google ilə giriş zamanı xəta baş verdi.'**
  String get authGoogleLoginError;

  /// No description provided for @authGoogleCredentialsMissing.
  ///
  /// In az, this message translates to:
  /// **'Google giriş məlumatları alınmadı'**
  String get authGoogleCredentialsMissing;

  /// No description provided for @authAccountDeactivatedTitle.
  ///
  /// In az, this message translates to:
  /// **'Hesab deaktivdir'**
  String get authAccountDeactivatedTitle;

  /// No description provided for @authAccountDeactivatedMessage.
  ///
  /// In az, this message translates to:
  /// **'Hesabınız deaktiv edilmişdir. Yenidən aktivləşdirmək üçün emailinizə doğrulama kodu göndəriləcək.'**
  String get authAccountDeactivatedMessage;

  /// No description provided for @authReactivateButton.
  ///
  /// In az, this message translates to:
  /// **'Aktivləşdir'**
  String get authReactivateButton;

  /// No description provided for @authPasswordNotSetTitle.
  ///
  /// In az, this message translates to:
  /// **'Şifrə təyin edilməyib'**
  String get authPasswordNotSetTitle;

  /// No description provided for @authPasswordNotSetMessage.
  ///
  /// In az, this message translates to:
  /// **'Bu hesab Google ilə yaradılıb. Email və şifrə ilə daxil olmaq üçün hesabınıza şifrə təyin edin.'**
  String get authPasswordNotSetMessage;

  /// No description provided for @authSetPasswordButton.
  ///
  /// In az, this message translates to:
  /// **'Şifrə təyin et'**
  String get authSetPasswordButton;

  /// No description provided for @authForgotPasswordTitle.
  ///
  /// In az, this message translates to:
  /// **'Şifrəni Unutdum'**
  String get authForgotPasswordTitle;

  /// No description provided for @authForgotPasswordDescription.
  ///
  /// In az, this message translates to:
  /// **'Email ünvanınızı daxil edin, şifrə sıfırlama kodu göndərəcəyik'**
  String get authForgotPasswordDescription;

  /// No description provided for @authPasswordResetCodeSent.
  ///
  /// In az, this message translates to:
  /// **'Şifrə sıfırlama kodu göndərildi'**
  String get authPasswordResetCodeSent;

  /// No description provided for @authSendCodeButton.
  ///
  /// In az, this message translates to:
  /// **'Kodu Göndər'**
  String get authSendCodeButton;

  /// No description provided for @authBackButton.
  ///
  /// In az, this message translates to:
  /// **'Geri qayıt'**
  String get authBackButton;

  /// No description provided for @authNewPasswordTitle.
  ///
  /// In az, this message translates to:
  /// **'Yeni Şifrə'**
  String get authNewPasswordTitle;

  /// No description provided for @authNewPasswordDescription.
  ///
  /// In az, this message translates to:
  /// **'Yeni şifrənizi daxil edin'**
  String get authNewPasswordDescription;

  /// No description provided for @authNewPasswordLabel.
  ///
  /// In az, this message translates to:
  /// **'Yeni şifrə'**
  String get authNewPasswordLabel;

  /// No description provided for @authPasswordResetSuccess.
  ///
  /// In az, this message translates to:
  /// **'Şifrəniz uğurla yeniləndi'**
  String get authPasswordResetSuccess;

  /// No description provided for @authUpdatePasswordButton.
  ///
  /// In az, this message translates to:
  /// **'Şifrəni Yenilə'**
  String get authUpdatePasswordButton;

  /// No description provided for @authOtpCodeResent.
  ///
  /// In az, this message translates to:
  /// **'Yeni kod göndərildi'**
  String get authOtpCodeResent;

  /// No description provided for @authOtpDidNotReceive.
  ///
  /// In az, this message translates to:
  /// **'Kodu almadınız?'**
  String get authOtpDidNotReceive;

  /// No description provided for @authOtpResend.
  ///
  /// In az, this message translates to:
  /// **'Yenidən göndər'**
  String get authOtpResend;

  /// OTP resend countdown
  ///
  /// In az, this message translates to:
  /// **'{seconds} san'**
  String authOtpSecondsRemaining(int seconds);

  /// No description provided for @authOtpEmailVerificationTitle.
  ///
  /// In az, this message translates to:
  /// **'Email Təsdiqləmə'**
  String get authOtpEmailVerificationTitle;

  /// No description provided for @authOtpPasswordResetTitle.
  ///
  /// In az, this message translates to:
  /// **'Şifrə Sıfırlama'**
  String get authOtpPasswordResetTitle;

  /// No description provided for @authOtpAccountRestoreTitle.
  ///
  /// In az, this message translates to:
  /// **'Hesab Bərpası'**
  String get authOtpAccountRestoreTitle;

  /// No description provided for @authOtpEmailVerificationDescription.
  ///
  /// In az, this message translates to:
  /// **'Emailinizə göndərilən 6 rəqəmli kodu daxil edin'**
  String get authOtpEmailVerificationDescription;

  /// No description provided for @authOtpPasswordResetDescription.
  ///
  /// In az, this message translates to:
  /// **'Şifrənizi yeniləmək üçün emailinizə göndərilən 6 rəqəmli kodu daxil edin'**
  String get authOtpPasswordResetDescription;

  /// No description provided for @authOtpAccountRestoreDescription.
  ///
  /// In az, this message translates to:
  /// **'Hesabınızı bərpa etmək üçün emailinizə göndərilən 6 rəqəmli kodu daxil edin'**
  String get authOtpAccountRestoreDescription;

  /// No description provided for @authPhoneNumberLabel.
  ///
  /// In az, this message translates to:
  /// **'Telefon nömrəsi'**
  String get authPhoneNumberLabel;

  /// No description provided for @authRegistrationBack.
  ///
  /// In az, this message translates to:
  /// **'Geri'**
  String get authRegistrationBack;

  /// Registration step indicator
  ///
  /// In az, this message translates to:
  /// **'Qeydiyyat {current} / {total}'**
  String authRegistrationStep(int current, int total);

  /// No description provided for @profileBirthdayRequired.
  ///
  /// In az, this message translates to:
  /// **'Doğum tarixini seçin'**
  String get profileBirthdayRequired;

  /// No description provided for @profileGenderRequired.
  ///
  /// In az, this message translates to:
  /// **'Cins seçin'**
  String get profileGenderRequired;

  /// No description provided for @profileActivityLevelRequired.
  ///
  /// In az, this message translates to:
  /// **'Aktivlik səviyyəsi seçin'**
  String get profileActivityLevelRequired;

  /// No description provided for @profileGoalRequired.
  ///
  /// In az, this message translates to:
  /// **'Məqsəd seçin'**
  String get profileGoalRequired;

  /// No description provided for @profileWeightHeightInvalid.
  ///
  /// In az, this message translates to:
  /// **'Çəki və boy məlumatlarını düzgün daxil edin'**
  String get profileWeightHeightInvalid;

  /// No description provided for @profilePersonalInfoTitle.
  ///
  /// In az, this message translates to:
  /// **'Şəxsi məlumatlar'**
  String get profilePersonalInfoTitle;

  /// No description provided for @profilePersonalInfoDescription.
  ///
  /// In az, this message translates to:
  /// **'Sizi daha yaxşı tanımaq üçün əsas məlumatları tamamlayın.'**
  String get profilePersonalInfoDescription;

  /// No description provided for @profileBodyMetricsTitle.
  ///
  /// In az, this message translates to:
  /// **'Bədən göstəriciləri'**
  String get profileBodyMetricsTitle;

  /// No description provided for @profileBodyMetricsDescription.
  ///
  /// In az, this message translates to:
  /// **'Boy və çəki məlumatlarınız gündəlik ehtiyacların hesablanmasına kömək edir.'**
  String get profileBodyMetricsDescription;

  /// No description provided for @profileActivityLevelTitle.
  ///
  /// In az, this message translates to:
  /// **'Aktivlik səviyyəsi'**
  String get profileActivityLevelTitle;

  /// No description provided for @profileActivityLevelDescription.
  ///
  /// In az, this message translates to:
  /// **'Adi gününüzə ən yaxın fiziki aktivlik səviyyəsini seçin.'**
  String get profileActivityLevelDescription;

  /// No description provided for @profileGoalTitle.
  ///
  /// In az, this message translates to:
  /// **'Məqsədiniz'**
  String get profileGoalTitle;

  /// No description provided for @profileGoalDescription.
  ///
  /// In az, this message translates to:
  /// **'SağlamQal planınızı seçdiyiniz məqsədə uyğun fərdiləşdirəcək.'**
  String get profileGoalDescription;

  /// No description provided for @profileLastStep.
  ///
  /// In az, this message translates to:
  /// **'Son addım'**
  String get profileLastStep;

  /// No description provided for @profileCompleteTitle.
  ///
  /// In az, this message translates to:
  /// **'Profilinizi tamamlayaq'**
  String get profileCompleteTitle;

  /// No description provided for @profileCompleteDescription.
  ///
  /// In az, this message translates to:
  /// **'Sizə uyğun kalori və qidalanma planı hazırlamaq üçün bir neçə məlumat lazımdır.'**
  String get profileCompleteDescription;

  /// No description provided for @profileTargetWeightLabel.
  ///
  /// In az, this message translates to:
  /// **'Hədəf çəki'**
  String get profileTargetWeightLabel;

  /// No description provided for @profileOptional.
  ///
  /// In az, this message translates to:
  /// **'İstəyə bağlı'**
  String get profileOptional;

  /// No description provided for @profileTargetWeightHint.
  ///
  /// In az, this message translates to:
  /// **'Məsələn: 65'**
  String get profileTargetWeightHint;

  /// No description provided for @profileInvalidWeight.
  ///
  /// In az, this message translates to:
  /// **'Düzgün çəki daxil edin'**
  String get profileInvalidWeight;

  /// No description provided for @profileWeightRangeError.
  ///
  /// In az, this message translates to:
  /// **'Çəki 20-500 kq aralığında olmalıdır'**
  String get profileWeightRangeError;

  /// No description provided for @profilePrivacyNote.
  ///
  /// In az, this message translates to:
  /// **'Məlumatlarınız yalnız sizə uyğun fərdi plan yaratmaq üçün istifadə olunur.'**
  String get profilePrivacyNote;

  /// No description provided for @profileCompleteButton.
  ///
  /// In az, this message translates to:
  /// **'Profili tamamla'**
  String get profileCompleteButton;

  /// No description provided for @profileBirthdayLabel.
  ///
  /// In az, this message translates to:
  /// **'Doğum tarixi'**
  String get profileBirthdayLabel;

  /// No description provided for @profileBirthdaySelect.
  ///
  /// In az, this message translates to:
  /// **'Doğum tarixini seçin'**
  String get profileBirthdaySelect;

  /// Formatted birthday with calculated age
  ///
  /// In az, this message translates to:
  /// **'{date} ({age} yaş)'**
  String profileBirthdayWithAge(String date, int age);

  /// No description provided for @profileGenderLabel.
  ///
  /// In az, this message translates to:
  /// **'Cins'**
  String get profileGenderLabel;

  /// No description provided for @profileGenderMale.
  ///
  /// In az, this message translates to:
  /// **'Kişi'**
  String get profileGenderMale;

  /// No description provided for @profileGenderFemale.
  ///
  /// In az, this message translates to:
  /// **'Qadın'**
  String get profileGenderFemale;

  /// No description provided for @profileWeightLabel.
  ///
  /// In az, this message translates to:
  /// **'Çəki'**
  String get profileWeightLabel;

  /// No description provided for @profileHeightLabel.
  ///
  /// In az, this message translates to:
  /// **'Boy'**
  String get profileHeightLabel;

  /// No description provided for @unitKg.
  ///
  /// In az, this message translates to:
  /// **'kq'**
  String get unitKg;

  /// No description provided for @unitCm.
  ///
  /// In az, this message translates to:
  /// **'sm'**
  String get unitCm;

  /// No description provided for @activitySedentaryLabel.
  ///
  /// In az, this message translates to:
  /// **'Oturaq'**
  String get activitySedentaryLabel;

  /// No description provided for @activitySedentaryDescription.
  ///
  /// In az, this message translates to:
  /// **'Demək olar ki, heç bir fiziki aktivlik yoxdur'**
  String get activitySedentaryDescription;

  /// No description provided for @activityLightLabel.
  ///
  /// In az, this message translates to:
  /// **'Az aktiv'**
  String get activityLightLabel;

  /// No description provided for @activityLightDescription.
  ///
  /// In az, this message translates to:
  /// **'Həftədə 1-3 gün yüngül idman'**
  String get activityLightDescription;

  /// No description provided for @activityModerateLabel.
  ///
  /// In az, this message translates to:
  /// **'Orta aktiv'**
  String get activityModerateLabel;

  /// No description provided for @activityModerateDescription.
  ///
  /// In az, this message translates to:
  /// **'Həftədə 3-5 gün orta səviyyəli idman'**
  String get activityModerateDescription;

  /// No description provided for @activityActiveLabel.
  ///
  /// In az, this message translates to:
  /// **'Çox aktiv'**
  String get activityActiveLabel;

  /// No description provided for @activityActiveDescription.
  ///
  /// In az, this message translates to:
  /// **'Həftədə 6-7 gün intensiv idman'**
  String get activityActiveDescription;

  /// No description provided for @activityVeryActiveLabel.
  ///
  /// In az, this message translates to:
  /// **'Həddindən çox aktiv'**
  String get activityVeryActiveLabel;

  /// No description provided for @activityVeryActiveDescription.
  ///
  /// In az, this message translates to:
  /// **'Gündə 2 dəfə idman və ya ağır fiziki iş'**
  String get activityVeryActiveDescription;

  /// No description provided for @goalLoseWeightLabel.
  ///
  /// In az, this message translates to:
  /// **'Çəki itirmək'**
  String get goalLoseWeightLabel;

  /// No description provided for @goalLoseWeightDescription.
  ///
  /// In az, this message translates to:
  /// **'Kalori defisiti ilə arıqlamaq istəyirəm'**
  String get goalLoseWeightDescription;

  /// No description provided for @goalMaintainWeightLabel.
  ///
  /// In az, this message translates to:
  /// **'Çəkini saxlamaq'**
  String get goalMaintainWeightLabel;

  /// No description provided for @goalMaintainWeightDescription.
  ///
  /// In az, this message translates to:
  /// **'Hazırkı çəkimi qorumaq istəyirəm'**
  String get goalMaintainWeightDescription;

  /// No description provided for @goalGainWeightLabel.
  ///
  /// In az, this message translates to:
  /// **'Çəki artırmaq'**
  String get goalGainWeightLabel;

  /// No description provided for @goalGainWeightDescription.
  ///
  /// In az, this message translates to:
  /// **'Kalori profisiti ilə çəki qazanmaq istəyirəm'**
  String get goalGainWeightDescription;

  /// No description provided for @validationRequired.
  ///
  /// In az, this message translates to:
  /// **'Bu sahə boş qala bilməz'**
  String get validationRequired;

  /// No description provided for @validationPhoneRequired.
  ///
  /// In az, this message translates to:
  /// **'Telefon nömrəsi daxil edin'**
  String get validationPhoneRequired;

  /// No description provided for @validationPhoneDigitsOnly.
  ///
  /// In az, this message translates to:
  /// **'Telefon yalnız rəqəmlərdən ibarət olmalıdır'**
  String get validationPhoneDigitsOnly;

  /// No description provided for @validationPhoneInvalid.
  ///
  /// In az, this message translates to:
  /// **'Düzgün telefon nömrəsi daxil edin'**
  String get validationPhoneInvalid;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In az, this message translates to:
  /// **'Sabahınız xeyir'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In az, this message translates to:
  /// **'Günortanız xeyir'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In az, this message translates to:
  /// **'Axşamınız xeyir'**
  String get homeGreetingEvening;

  /// No description provided for @homeGuest.
  ///
  /// In az, this message translates to:
  /// **'Qonaq'**
  String get homeGuest;

  /// No description provided for @homeTodayStoryReady.
  ///
  /// In az, this message translates to:
  /// **'Bugünkü hekayən başlamağa hazırdır.'**
  String get homeTodayStoryReady;

  /// No description provided for @navHome.
  ///
  /// In az, this message translates to:
  /// **'Ana səhifə'**
  String get navHome;

  /// No description provided for @navFavorites.
  ///
  /// In az, this message translates to:
  /// **'Favoritlər'**
  String get navFavorites;

  /// No description provided for @navProfile.
  ///
  /// In az, this message translates to:
  /// **'Profilim'**
  String get navProfile;

  /// No description provided for @homePhotoScanTitle.
  ///
  /// In az, this message translates to:
  /// **'Şəklini çək,\nkaloriləri öyrən'**
  String get homePhotoScanTitle;

  /// No description provided for @homePhotoScanSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Saniyələr içində kalorilərini öyrən'**
  String get homePhotoScanSubtitle;

  /// No description provided for @homePhotoScanOpenCamera.
  ///
  /// In az, this message translates to:
  /// **'Kameranı aç'**
  String get homePhotoScanOpenCamera;

  /// No description provided for @homeGuestPreviewTitle.
  ///
  /// In az, this message translates to:
  /// **'Sağlıqlı həyat\nsənin əlindədir.'**
  String get homeGuestPreviewTitle;

  /// No description provided for @homeGuestFeatureCalories.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik kalori & makro izləmə'**
  String get homeGuestFeatureCalories;

  /// No description provided for @homeGuestFeatureHydration.
  ///
  /// In az, this message translates to:
  /// **'Su istehlakı monitorinqi'**
  String get homeGuestFeatureHydration;

  /// No description provided for @homeGuestFeatureHistory.
  ///
  /// In az, this message translates to:
  /// **'Oxuduğun məhsulların tarixi'**
  String get homeGuestFeatureHistory;

  /// No description provided for @homeDailyRecommendation.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik tövsiyə'**
  String get homeDailyRecommendation;

  /// No description provided for @macroProtein.
  ///
  /// In az, this message translates to:
  /// **'Zülal'**
  String get macroProtein;

  /// No description provided for @macroCarbohydrate.
  ///
  /// In az, this message translates to:
  /// **'Karbohidrat'**
  String get macroCarbohydrate;

  /// No description provided for @macroFat.
  ///
  /// In az, this message translates to:
  /// **'Yağ'**
  String get macroFat;

  /// No description provided for @nutritionEnergyUpper.
  ///
  /// In az, this message translates to:
  /// **'ENERJİ'**
  String get nutritionEnergyUpper;

  /// No description provided for @nutritionDurationUpper.
  ///
  /// In az, this message translates to:
  /// **'MÜDDƏT'**
  String get nutritionDurationUpper;

  /// No description provided for @nutritionServingUpper.
  ///
  /// In az, this message translates to:
  /// **'PORSİYA'**
  String get nutritionServingUpper;

  /// No description provided for @nutritionProteinUpper.
  ///
  /// In az, this message translates to:
  /// **'ZÜLAL'**
  String get nutritionProteinUpper;

  /// No description provided for @nutritionCarbohydrateUpper.
  ///
  /// In az, this message translates to:
  /// **'KARBOHİDRAT'**
  String get nutritionCarbohydrateUpper;

  /// No description provided for @nutritionCarbsShortUpper.
  ///
  /// In az, this message translates to:
  /// **'KARBO'**
  String get nutritionCarbsShortUpper;

  /// No description provided for @nutritionFatUpper.
  ///
  /// In az, this message translates to:
  /// **'YAĞ'**
  String get nutritionFatUpper;

  /// No description provided for @unitKcal.
  ///
  /// In az, this message translates to:
  /// **'kcal'**
  String get unitKcal;

  /// No description provided for @unitGram.
  ///
  /// In az, this message translates to:
  /// **'q'**
  String get unitGram;

  /// No description provided for @unitMinuteShort.
  ///
  /// In az, this message translates to:
  /// **'dəq'**
  String get unitMinuteShort;

  /// No description provided for @unitPerson.
  ///
  /// In az, this message translates to:
  /// **'nəfər'**
  String get unitPerson;

  /// No description provided for @unitLiter.
  ///
  /// In az, this message translates to:
  /// **'L'**
  String get unitLiter;

  /// No description provided for @homeHydrationTitle.
  ///
  /// In az, this message translates to:
  /// **'Hidrasiya'**
  String get homeHydrationTitle;

  /// No description provided for @homeHydrationRecommendation.
  ///
  /// In az, this message translates to:
  /// **'Tövsiyə: {value}'**
  String homeHydrationRecommendation(String value);

  /// No description provided for @homeMealOfTheDayUpper.
  ///
  /// In az, this message translates to:
  /// **'GÜNÜN YEMƏYİ'**
  String get homeMealOfTheDayUpper;

  /// No description provided for @homeViewRecipe.
  ///
  /// In az, this message translates to:
  /// **'Reseptə baxın'**
  String get homeViewRecipe;

  /// No description provided for @homeIngredients.
  ///
  /// In az, this message translates to:
  /// **'Tərkiblər'**
  String get homeIngredients;

  /// No description provided for @homePreparationSteps.
  ///
  /// In az, this message translates to:
  /// **'Hazırlama mərhələləri'**
  String get homePreparationSteps;

  /// No description provided for @homeRecentProductsTitle.
  ///
  /// In az, this message translates to:
  /// **'Son oxudulanlar'**
  String get homeRecentProductsTitle;

  /// No description provided for @homeViewAll.
  ///
  /// In az, this message translates to:
  /// **'Hamısına bax'**
  String get homeViewAll;

  /// No description provided for @homeRecentProductsCount.
  ///
  /// In az, this message translates to:
  /// **'{count} məhsul'**
  String homeRecentProductsCount(int count);

  /// No description provided for @homeNoProductsScanned.
  ///
  /// In az, this message translates to:
  /// **'Hələ heç bir məhsul\noxudulmayıb'**
  String get homeNoProductsScanned;

  /// No description provided for @homeScanProductsHint.
  ///
  /// In az, this message translates to:
  /// **'Məhsulları əlavə etmək üçün barkodu scan edin'**
  String get homeScanProductsHint;

  /// No description provided for @homeScanNow.
  ///
  /// In az, this message translates to:
  /// **'İndi scan et'**
  String get homeScanNow;

  /// No description provided for @commonProduct.
  ///
  /// In az, this message translates to:
  /// **'Məhsul'**
  String get commonProduct;

  /// No description provided for @commonVitamins.
  ///
  /// In az, this message translates to:
  /// **'Vitaminlər'**
  String get commonVitamins;

  /// No description provided for @commonTodayAt.
  ///
  /// In az, this message translates to:
  /// **'Bugün, {time}'**
  String commonTodayAt(String time);

  /// No description provided for @commonYesterdayAt.
  ///
  /// In az, this message translates to:
  /// **'Dünən, {time}'**
  String commonYesterdayAt(String time);

  /// No description provided for @homeProductAddedFavorite.
  ///
  /// In az, this message translates to:
  /// **'{product} favoritlərə əlavə edildi'**
  String homeProductAddedFavorite(String product);

  /// No description provided for @homeProductRemovedFavorite.
  ///
  /// In az, this message translates to:
  /// **'{product} favoritlərdən silindi'**
  String homeProductRemovedFavorite(String product);

  /// No description provided for @homeBarcodeScanTitle.
  ///
  /// In az, this message translates to:
  /// **'Barkod Oxut'**
  String get homeBarcodeScanTitle;

  /// No description provided for @homeBarcodeScanSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Məhsulun kalorisini dərhal öyrən'**
  String get homeBarcodeScanSubtitle;

  /// No description provided for @photoScanTitle.
  ///
  /// In az, this message translates to:
  /// **'Şəkillə axtar'**
  String get photoScanTitle;

  /// No description provided for @photoScanTipGoodLight.
  ///
  /// In az, this message translates to:
  /// **'Yaxşı işıq'**
  String get photoScanTipGoodLight;

  /// No description provided for @photoScanTipFitFrame.
  ///
  /// In az, this message translates to:
  /// **'Çərçivəyə sığdırın'**
  String get photoScanTipFitFrame;

  /// No description provided for @photoScanTipKeepSteady.
  ///
  /// In az, this message translates to:
  /// **'Sabit saxlayın'**
  String get photoScanTipKeepSteady;

  /// No description provided for @photoScanAnalyzingTitle.
  ///
  /// In az, this message translates to:
  /// **'Məhsul analiz edilir...'**
  String get photoScanAnalyzingTitle;

  /// No description provided for @photoScanAnalyzingDuration.
  ///
  /// In az, this message translates to:
  /// **'Bu adətən 10-15 saniyə çəkir'**
  String get photoScanAnalyzingDuration;

  /// No description provided for @photoScanAnalyzingExtended.
  ///
  /// In az, this message translates to:
  /// **'Bir az da davam edir, xahiş edirik gözləyin...'**
  String get photoScanAnalyzingExtended;

  /// No description provided for @photoScanStepCapturedTitle.
  ///
  /// In az, this message translates to:
  /// **'Şəkil uğurla çəkildi'**
  String get photoScanStepCapturedTitle;

  /// No description provided for @photoScanStepCapturedSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Keyfiyyət yoxlanıldı'**
  String get photoScanStepCapturedSubtitle;

  /// No description provided for @photoScanStepAnalyzingTitle.
  ///
  /// In az, this message translates to:
  /// **'Məhsul analiz edilir'**
  String get photoScanStepAnalyzingTitle;

  /// No description provided for @photoScanStepAnalyzingSubtitle.
  ///
  /// In az, this message translates to:
  /// **'AI görüntünü araşdırır'**
  String get photoScanStepAnalyzingSubtitle;

  /// No description provided for @photoScanStepSearchingTitle.
  ///
  /// In az, this message translates to:
  /// **'Uyğun məhsul axtarılır'**
  String get photoScanStepSearchingTitle;

  /// No description provided for @photoScanStepSearchingSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Verilənlər bazasında axtarış'**
  String get photoScanStepSearchingSubtitle;

  /// No description provided for @photoScanStepPreparingTitle.
  ///
  /// In az, this message translates to:
  /// **'Nəticə hazırlanır'**
  String get photoScanStepPreparingTitle;

  /// No description provided for @photoScanStepPreparingSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Məlumatlar hazırlanır'**
  String get photoScanStepPreparingSubtitle;

  /// No description provided for @photoScanStepCompleted.
  ///
  /// In az, this message translates to:
  /// **'Tamamlandı'**
  String get photoScanStepCompleted;

  /// No description provided for @photoScanErrorTitle.
  ///
  /// In az, this message translates to:
  /// **'Xəta baş verdi'**
  String get photoScanErrorTitle;

  /// No description provided for @photoScanNotFoodTitle.
  ///
  /// In az, this message translates to:
  /// **'Qida aşkarlanmadı'**
  String get photoScanNotFoodTitle;

  /// No description provided for @photoScanNotFoodDescription.
  ///
  /// In az, this message translates to:
  /// **'Zəhmət olmasa yeyəcək və ya içəcək şəklini çəkin.'**
  String get photoScanNotFoodDescription;

  /// No description provided for @photoScanNutritionValues.
  ///
  /// In az, this message translates to:
  /// **'{amount} {unit} üzrə qida dəyərləri'**
  String photoScanNutritionValues(String amount, String unit);

  /// No description provided for @photoScanCalories.
  ///
  /// In az, this message translates to:
  /// **'Kalori'**
  String get photoScanCalories;

  /// No description provided for @photoScanAgain.
  ///
  /// In az, this message translates to:
  /// **'Yenidən çək'**
  String get photoScanAgain;

  /// No description provided for @unitMilligram.
  ///
  /// In az, this message translates to:
  /// **'mq'**
  String get unitMilligram;

  /// No description provided for @networkTimeoutError.
  ///
  /// In az, this message translates to:
  /// **'Bağlantı vaxtı bitdi. İnterneti yoxlayın.'**
  String get networkTimeoutError;

  /// No description provided for @networkServerError.
  ///
  /// In az, this message translates to:
  /// **'Server xətası baş verdi.'**
  String get networkServerError;

  /// No description provided for @networkNoConnectionError.
  ///
  /// In az, this message translates to:
  /// **'İnternet bağlantısı yoxdur.'**
  String get networkNoConnectionError;

  /// No description provided for @networkUnexpectedError.
  ///
  /// In az, this message translates to:
  /// **'Gözlənilməz bir xəta baş verdi.'**
  String get networkUnexpectedError;

  /// No description provided for @favoritesGuestTitle.
  ///
  /// In az, this message translates to:
  /// **'Sağlam seçimlərini\nsaxla'**
  String get favoritesGuestTitle;

  /// No description provided for @favoritesGuestSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Oxutduğun məhsulları əlavə et,\nkalori və dəyərlərini izlə.'**
  String get favoritesGuestSubtitle;

  /// No description provided for @favoritesGuestFeatureSaveProducts.
  ///
  /// In az, this message translates to:
  /// **'Məhsulları saxla'**
  String get favoritesGuestFeatureSaveProducts;

  /// No description provided for @favoritesGuestFeatureCreateCollections.
  ///
  /// In az, this message translates to:
  /// **'Kolleksiyalar yarat'**
  String get favoritesGuestFeatureCreateCollections;

  /// No description provided for @favoritesGuestFeatureFindAnytime.
  ///
  /// In az, this message translates to:
  /// **'İstənilən vaxt tap'**
  String get favoritesGuestFeatureFindAnytime;

  /// No description provided for @favoritesSearchHint.
  ///
  /// In az, this message translates to:
  /// **'Axtar...'**
  String get favoritesSearchHint;

  /// No description provided for @favoritesSavedProducts.
  ///
  /// In az, this message translates to:
  /// **'Saxlanılmış məhsullar'**
  String get favoritesSavedProducts;

  /// No description provided for @favoritesTitle.
  ///
  /// In az, this message translates to:
  /// **'Favoritlər'**
  String get favoritesTitle;

  /// No description provided for @favoritesSavedCount.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, =0{Heç bir məhsul saxlanılmayıb} =1{1 məhsul saxlanılıb} other{{count} məhsul saxlanılıb}}'**
  String favoritesSavedCount(int count);

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In az, this message translates to:
  /// **'Hələ heç nə saxlanılmayıb'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptySubtitle.
  ///
  /// In az, this message translates to:
  /// **'Məhsulları tarayaraq favoritlərə əlavə et'**
  String get favoritesEmptySubtitle;

  /// No description provided for @favoritesRetry.
  ///
  /// In az, this message translates to:
  /// **'Yenidən cəhd et'**
  String get favoritesRetry;

  /// No description provided for @favoritesCreateCollectionTitle.
  ///
  /// In az, this message translates to:
  /// **'Yeni kolleksiya'**
  String get favoritesCreateCollectionTitle;

  /// No description provided for @favoritesCollectionNameHint.
  ///
  /// In az, this message translates to:
  /// **'Kolleksiya adı...'**
  String get favoritesCollectionNameHint;

  /// No description provided for @favoritesSelectIcon.
  ///
  /// In az, this message translates to:
  /// **'İkon seç'**
  String get favoritesSelectIcon;

  /// No description provided for @favoritesCreate.
  ///
  /// In az, this message translates to:
  /// **'Yarat'**
  String get favoritesCreate;

  /// No description provided for @favoritesNew.
  ///
  /// In az, this message translates to:
  /// **'Yeni'**
  String get favoritesNew;

  /// No description provided for @favoritesIconGym.
  ///
  /// In az, this message translates to:
  /// **'İdman'**
  String get favoritesIconGym;

  /// No description provided for @favoritesIconBreakfast.
  ///
  /// In az, this message translates to:
  /// **'Səhər yeməyi'**
  String get favoritesIconBreakfast;

  /// No description provided for @favoritesIconLunch.
  ///
  /// In az, this message translates to:
  /// **'Nahar'**
  String get favoritesIconLunch;

  /// No description provided for @favoritesIconDinner.
  ///
  /// In az, this message translates to:
  /// **'Axşam yeməyi'**
  String get favoritesIconDinner;

  /// No description provided for @favoritesIconSnack.
  ///
  /// In az, this message translates to:
  /// **'Ara yemək'**
  String get favoritesIconSnack;

  /// No description provided for @favoritesIconSalad.
  ///
  /// In az, this message translates to:
  /// **'Salat'**
  String get favoritesIconSalad;

  /// No description provided for @favoritesIconFruit.
  ///
  /// In az, this message translates to:
  /// **'Meyvə'**
  String get favoritesIconFruit;

  /// No description provided for @favoritesIconDrink.
  ///
  /// In az, this message translates to:
  /// **'İçki'**
  String get favoritesIconDrink;

  /// No description provided for @favoritesIconDiet.
  ///
  /// In az, this message translates to:
  /// **'Pəhriz'**
  String get favoritesIconDiet;

  /// No description provided for @favoritesIconProtein.
  ///
  /// In az, this message translates to:
  /// **'Protein'**
  String get favoritesIconProtein;

  /// No description provided for @favoritesIconVegan.
  ///
  /// In az, this message translates to:
  /// **'Vegan'**
  String get favoritesIconVegan;

  /// No description provided for @favoritesIconDessert.
  ///
  /// In az, this message translates to:
  /// **'Desert'**
  String get favoritesIconDessert;

  /// No description provided for @favoritesCollectionItemCount.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, =0{0 məhsul} =1{1 məhsul} other{{count} məhsul}}'**
  String favoritesCollectionItemCount(int count);

  /// No description provided for @favoritesCaloriesValue.
  ///
  /// In az, this message translates to:
  /// **'{value} kkal'**
  String favoritesCaloriesValue(int value);

  /// No description provided for @favoritesProteinValue.
  ///
  /// In az, this message translates to:
  /// **'{value} q Z'**
  String favoritesProteinValue(int value);

  /// No description provided for @favoritesCarbsValue.
  ///
  /// In az, this message translates to:
  /// **'{value} q K'**
  String favoritesCarbsValue(int value);

  /// No description provided for @onboardingFirstTitle.
  ///
  /// In az, this message translates to:
  /// **'Sağlamlığına doğru'**
  String get onboardingFirstTitle;

  /// No description provided for @onboardingFirstHighlight.
  ///
  /// In az, this message translates to:
  /// **'ilk addım'**
  String get onboardingFirstHighlight;

  /// No description provided for @onboardingFirstSubtitle.
  ///
  /// In az, this message translates to:
  /// **'SağlamQal ilə hər gün nə yediyini bil, izlə və daha yaxşı seç. Kameranı tut, qalanını biz edək.'**
  String get onboardingFirstSubtitle;

  /// No description provided for @onboardingSecondTitle.
  ///
  /// In az, this message translates to:
  /// **'Şəkil çək'**
  String get onboardingSecondTitle;

  /// No description provided for @onboardingSecondHighlight.
  ///
  /// In az, this message translates to:
  /// **'hər şeyi öyrən'**
  String get onboardingSecondHighlight;

  /// No description provided for @onboardingSecondSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Şəkil çək — AI saniyələr içində kalorini və qida dəyərini göstərsin.'**
  String get onboardingSecondSubtitle;

  /// No description provided for @onboardingThirdTitle.
  ///
  /// In az, this message translates to:
  /// **'Susuz qalma'**
  String get onboardingThirdTitle;

  /// No description provided for @onboardingThirdHighlight.
  ///
  /// In az, this message translates to:
  /// **'xatırladaq'**
  String get onboardingThirdHighlight;

  /// No description provided for @onboardingThirdSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Gün ərzində su içməni izlə. Vaxtı gələndə SağlamQal sənə xatırladacaq.'**
  String get onboardingThirdSubtitle;

  /// No description provided for @onboardingFourthTitle.
  ///
  /// In az, this message translates to:
  /// **'Sevdiklərini saxla'**
  String get onboardingFourthTitle;

  /// No description provided for @onboardingFourthHighlight.
  ///
  /// In az, this message translates to:
  /// **'keçmişinə bax'**
  String get onboardingFourthHighlight;

  /// No description provided for @onboardingFourthSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Bəyəndiklərini favoritlərə əlavə et. Bütün scan tarixçən bir yerdə.'**
  String get onboardingFourthSubtitle;

  /// No description provided for @onboardingFifthTitle.
  ///
  /// In az, this message translates to:
  /// **'Bu gün'**
  String get onboardingFifthTitle;

  /// No description provided for @onboardingFifthHighlight.
  ///
  /// In az, this message translates to:
  /// **'nə bişirək?'**
  String get onboardingFifthHighlight;

  /// No description provided for @onboardingFifthSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Hər gün yeni, sağlam reseptlər. Maddələrdən addım-addım izahatına qədər.'**
  String get onboardingFifthSubtitle;

  /// No description provided for @onboardingStart.
  ///
  /// In az, this message translates to:
  /// **'Başla'**
  String get onboardingStart;

  /// No description provided for @onboardingContinue.
  ///
  /// In az, this message translates to:
  /// **'Davam et'**
  String get onboardingContinue;

  /// No description provided for @onboardingLetsStart.
  ///
  /// In az, this message translates to:
  /// **'Başlayaq'**
  String get onboardingLetsStart;

  /// No description provided for @onboardingSkip.
  ///
  /// In az, this message translates to:
  /// **'Keç →'**
  String get onboardingSkip;

  /// No description provided for @waterReminderTitle.
  ///
  /// In az, this message translates to:
  /// **'Su xatırlatması'**
  String get waterReminderTitle;

  /// No description provided for @waterReminderUpcoming.
  ///
  /// In az, this message translates to:
  /// **'Növbəti su xatırlatması'**
  String get waterReminderUpcoming;

  /// No description provided for @waterReminderDisabled.
  ///
  /// In az, this message translates to:
  /// **'Su xatırlatması aktiv deyil'**
  String get waterReminderDisabled;

  /// No description provided for @waterReminderNextTime.
  ///
  /// In az, this message translates to:
  /// **'Növbəti xatırlatma: {time}'**
  String waterReminderNextTime(String time);

  /// No description provided for @waterReminderPermissionDenied.
  ///
  /// In az, this message translates to:
  /// **'Bildiriş icazəsi verilmədi. Ayarlardan aktiv edin.'**
  String get waterReminderPermissionDenied;

  /// No description provided for @waterReminderChannelName.
  ///
  /// In az, this message translates to:
  /// **'Su xatırlatması'**
  String get waterReminderChannelName;

  /// No description provided for @waterReminderChannelDescription.
  ///
  /// In az, this message translates to:
  /// **'Gün ərzində su içməyi xatırladır'**
  String get waterReminderChannelDescription;

  /// No description provided for @waterReminderNotificationMorningStart.
  ///
  /// In az, this message translates to:
  /// **'🌅 Günə su ilə başla!'**
  String get waterReminderNotificationMorningStart;

  /// No description provided for @waterReminderNotificationMorning.
  ///
  /// In az, this message translates to:
  /// **'☀️ Səhər suyunu içdin?'**
  String get waterReminderNotificationMorning;

  /// No description provided for @waterReminderNotificationBeforeLunch.
  ///
  /// In az, this message translates to:
  /// **'💧 Nahardan əvvəl su vaxtı!'**
  String get waterReminderNotificationBeforeLunch;

  /// No description provided for @waterReminderNotificationAfterLunch.
  ///
  /// In az, this message translates to:
  /// **'🥗 Nahardan sonra su iç!'**
  String get waterReminderNotificationAfterLunch;

  /// No description provided for @waterReminderNotificationEnergy.
  ///
  /// In az, this message translates to:
  /// **'⚡ Enerji üçün su iç!'**
  String get waterReminderNotificationEnergy;

  /// No description provided for @waterReminderNotificationAfternoon.
  ///
  /// In az, this message translates to:
  /// **'🌿 Günortadan sonra su vaxtı!'**
  String get waterReminderNotificationAfternoon;

  /// No description provided for @waterReminderNotificationBeforeDinner.
  ///
  /// In az, this message translates to:
  /// **'🍽️ Axşam yeməyindən əvvəl su iç!'**
  String get waterReminderNotificationBeforeDinner;

  /// No description provided for @waterReminderNotificationLastGlass.
  ///
  /// In az, this message translates to:
  /// **'🌙 Günün son stəkanı!'**
  String get waterReminderNotificationLastGlass;

  /// No description provided for @waterReminderNotificationDefault.
  ///
  /// In az, this message translates to:
  /// **'💧 Su içmə vaxtıdır!'**
  String get waterReminderNotificationDefault;

  /// No description provided for @waterReminderMessageOne.
  ///
  /// In az, this message translates to:
  /// **'Bir stəkan su iç, özünü yaxşı hiss et! 🌊'**
  String get waterReminderMessageOne;

  /// No description provided for @waterReminderMessageTwo.
  ///
  /// In az, this message translates to:
  /// **'Susuzluq yorğunluq gətirir. Su vaxtıdır! 💪'**
  String get waterReminderMessageTwo;

  /// No description provided for @waterReminderMessageThree.
  ///
  /// In az, this message translates to:
  /// **'Sağlam qalmaq üçün bir stəkan su iç! ✨'**
  String get waterReminderMessageThree;

  /// No description provided for @waterReminderMessageFour.
  ///
  /// In az, this message translates to:
  /// **'Bədəninin suya ehtiyacı var. Özünə qayğı göstər! 💧'**
  String get waterReminderMessageFour;

  /// No description provided for @waterReminderMessageFive.
  ///
  /// In az, this message translates to:
  /// **'Bir nəfəs al və bir stəkan su iç! 🌿'**
  String get waterReminderMessageFive;

  /// No description provided for @waterReminderMessageSix.
  ///
  /// In az, this message translates to:
  /// **'Günortadan sonra da su içməyi unutma! 💦'**
  String get waterReminderMessageSix;

  /// No description provided for @waterReminderMessageSeven.
  ///
  /// In az, this message translates to:
  /// **'Nahardan əvvəl bir stəkan su iç! 🥗'**
  String get waterReminderMessageSeven;

  /// No description provided for @waterReminderMessageEight.
  ///
  /// In az, this message translates to:
  /// **'Axşam yeməyindən əvvəl su içməyi unutma! 🍽️'**
  String get waterReminderMessageEight;

  /// No description provided for @profileTitle.
  ///
  /// In az, this message translates to:
  /// **'Profil'**
  String get profileTitle;

  /// No description provided for @profileGuestTitle.
  ///
  /// In az, this message translates to:
  /// **'Profilinə\ndaxil ol'**
  String get profileGuestTitle;

  /// No description provided for @profileGuestSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Profil məlumatlarını idarə et,\ntənzimləmələrini öz zövqünə uyğunlaşdır.'**
  String get profileGuestSubtitle;

  /// No description provided for @profileGuestFeatureEdit.
  ///
  /// In az, this message translates to:
  /// **'Profil məlumatlarını redaktə et'**
  String get profileGuestFeatureEdit;

  /// No description provided for @profileGuestFeatureSettings.
  ///
  /// In az, this message translates to:
  /// **'Parametrləri idarə et'**
  String get profileGuestFeatureSettings;

  /// No description provided for @profileGuestFeaturePrivacy.
  ///
  /// In az, this message translates to:
  /// **'Məxfilik və təhlükəsizliyi idarə et'**
  String get profileGuestFeaturePrivacy;

  /// No description provided for @profileSectionAccountSettings.
  ///
  /// In az, this message translates to:
  /// **'Hesab və Parametrlər'**
  String get profileSectionAccountSettings;

  /// No description provided for @profileSectionNotifications.
  ///
  /// In az, this message translates to:
  /// **'Bildirişlər'**
  String get profileSectionNotifications;

  /// No description provided for @profileSectionSupport.
  ///
  /// In az, this message translates to:
  /// **'Dəstək'**
  String get profileSectionSupport;

  /// No description provided for @profileEditMenu.
  ///
  /// In az, this message translates to:
  /// **'Profili redaktə et'**
  String get profileEditMenu;

  /// No description provided for @profilePatientCodeMenu.
  ///
  /// In az, this message translates to:
  /// **'Pasiyent kodum'**
  String get profilePatientCodeMenu;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In az, this message translates to:
  /// **'Məxfilik Siyasəti'**
  String get privacyPolicyTitle;

  /// No description provided for @termsOfServiceTitle.
  ///
  /// In az, this message translates to:
  /// **'İstifadəçi Şərtləri'**
  String get termsOfServiceTitle;

  /// No description provided for @aboutUsTitle.
  ///
  /// In az, this message translates to:
  /// **'Haqqımızda'**
  String get aboutUsTitle;

  /// No description provided for @profileLogout.
  ///
  /// In az, this message translates to:
  /// **'Çıxış'**
  String get profileLogout;

  /// No description provided for @profileLogoutTitle.
  ///
  /// In az, this message translates to:
  /// **'Çıxış et'**
  String get profileLogoutTitle;

  /// No description provided for @profileLogoutMessage.
  ///
  /// In az, this message translates to:
  /// **'Hesabınızdan çıxmaq istədiyinizə əminsiniz?'**
  String get profileLogoutMessage;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In az, this message translates to:
  /// **'Hesabı sil'**
  String get profileDeleteAccount;

  /// No description provided for @profileDeleteAccountMessage.
  ///
  /// In az, this message translates to:
  /// **'Hesabınız deaktiv ediləcək. İstədiyiniz zaman yenidən aktivləşdirə bilərsiniz.'**
  String get profileDeleteAccountMessage;

  /// No description provided for @profileDeleteConfirm.
  ///
  /// In az, this message translates to:
  /// **'Sil'**
  String get profileDeleteConfirm;

  /// No description provided for @profileLoadFailed.
  ///
  /// In az, this message translates to:
  /// **'Məlumat yüklənmədi'**
  String get profileLoadFailed;

  /// No description provided for @profileLoadErrorDescription.
  ///
  /// In az, this message translates to:
  /// **'İnternet bağlantınızı yoxlayıb yenidən cəhd edin.'**
  String get profileLoadErrorDescription;

  /// No description provided for @profileRetry.
  ///
  /// In az, this message translates to:
  /// **'Yenidən cəhd et'**
  String get profileRetry;

  /// No description provided for @patientCodeTitle.
  ///
  /// In az, this message translates to:
  /// **'Pasiyent kodum'**
  String get patientCodeTitle;

  /// No description provided for @patientCodeCopied.
  ///
  /// In az, this message translates to:
  /// **'Pasiyent kodu kopyalandı'**
  String get patientCodeCopied;

  /// No description provided for @patientCodeShareText.
  ///
  /// In az, this message translates to:
  /// **'SağlamQal pasiyent kodum: {patientCode}'**
  String patientCodeShareText(String patientCode);

  /// No description provided for @patientCodeShareSubject.
  ///
  /// In az, this message translates to:
  /// **'SağlamQal pasiyent kodu'**
  String get patientCodeShareSubject;

  /// No description provided for @patientCodeCopy.
  ///
  /// In az, this message translates to:
  /// **'Kodu kopyala'**
  String get patientCodeCopy;

  /// No description provided for @patientCodeShare.
  ///
  /// In az, this message translates to:
  /// **'Paylaş'**
  String get patientCodeShare;

  /// No description provided for @patientCodeHeaderTitle.
  ///
  /// In az, this message translates to:
  /// **'Dietoloqunuz sizi bu kodla tapa bilər'**
  String get patientCodeHeaderTitle;

  /// No description provided for @patientCodeHeaderDescription.
  ///
  /// In az, this message translates to:
  /// **'Aşağıdakı kodu dietoloqunuzla paylaşın. O, bu kod vasitəsilə sizi tapıb pasiyent kimi dəvət edə bilər.'**
  String get patientCodeHeaderDescription;

  /// No description provided for @patientCodeLabel.
  ///
  /// In az, this message translates to:
  /// **'Pasiyent kodu'**
  String get patientCodeLabel;

  /// No description provided for @patientCodePrivacyNote.
  ///
  /// In az, this message translates to:
  /// **'Kodunuzu yalnız əlaqə qurmaq istədiyiniz dietoloqla paylaşın.'**
  String get patientCodePrivacyNote;

  /// No description provided for @patientCodeNotFoundTitle.
  ///
  /// In az, this message translates to:
  /// **'Pasiyent kodu tapılmadı'**
  String get patientCodeNotFoundTitle;

  /// No description provided for @patientCodeNotFoundDescription.
  ///
  /// In az, this message translates to:
  /// **'Hazırda hesabınız üçün pasiyent kodu mövcud deyil.'**
  String get patientCodeNotFoundDescription;

  /// No description provided for @profileEditTitle.
  ///
  /// In az, this message translates to:
  /// **'Profil redaktəsi'**
  String get profileEditTitle;

  /// No description provided for @profileImageCaptureError.
  ///
  /// In az, this message translates to:
  /// **'Şəkil çəkilərkən xəta baş verdi'**
  String get profileImageCaptureError;

  /// No description provided for @profileImageSelectionError.
  ///
  /// In az, this message translates to:
  /// **'Şəkil seçilərkən xəta baş verdi'**
  String get profileImageSelectionError;

  /// No description provided for @profileNoChanges.
  ///
  /// In az, this message translates to:
  /// **'Heç bir dəyişiklik yoxdur'**
  String get profileNoChanges;

  /// No description provided for @profileAvatarUpdated.
  ///
  /// In az, this message translates to:
  /// **'Profil şəkli yeniləndi'**
  String get profileAvatarUpdated;

  /// No description provided for @profileAvatarDeleted.
  ///
  /// In az, this message translates to:
  /// **'Profil şəkli silindi'**
  String get profileAvatarDeleted;

  /// No description provided for @profileSaved.
  ///
  /// In az, this message translates to:
  /// **'Profil yadda saxlanıldı'**
  String get profileSaved;

  /// No description provided for @aboutUsEmail.
  ///
  /// In az, this message translates to:
  /// **'E-poçt'**
  String get aboutUsEmail;

  /// No description provided for @aboutUsWebsite.
  ///
  /// In az, this message translates to:
  /// **'Vebsayt'**
  String get aboutUsWebsite;

  /// No description provided for @aboutUsInvalidLink.
  ///
  /// In az, this message translates to:
  /// **'Keçərsiz link: {url}'**
  String aboutUsInvalidLink(String url);

  /// No description provided for @aboutUsLinkOpenFailed.
  ///
  /// In az, this message translates to:
  /// **'Link açıla bilmədi: {url}'**
  String aboutUsLinkOpenFailed(String url);

  /// No description provided for @aboutUsLinkError.
  ///
  /// In az, this message translates to:
  /// **'Xəta baş verdi: {error}'**
  String aboutUsLinkError(String error);

  /// No description provided for @profileEditPersonalInfo.
  ///
  /// In az, this message translates to:
  /// **'Şəxsi məlumatlar'**
  String get profileEditPersonalInfo;

  /// No description provided for @profileEditFirstName.
  ///
  /// In az, this message translates to:
  /// **'Ad'**
  String get profileEditFirstName;

  /// No description provided for @profileEditFirstNameHint.
  ///
  /// In az, this message translates to:
  /// **'Adınızı daxil edin'**
  String get profileEditFirstNameHint;

  /// No description provided for @profileEditLastName.
  ///
  /// In az, this message translates to:
  /// **'Soyad'**
  String get profileEditLastName;

  /// No description provided for @profileEditLastNameHint.
  ///
  /// In az, this message translates to:
  /// **'Soyadınızı daxil edin'**
  String get profileEditLastNameHint;

  /// No description provided for @profileEditEmail.
  ///
  /// In az, this message translates to:
  /// **'Email'**
  String get profileEditEmail;

  /// No description provided for @profileEditPhone.
  ///
  /// In az, this message translates to:
  /// **'Əlaqə nömrəsi'**
  String get profileEditPhone;

  /// No description provided for @profileEditBirthday.
  ///
  /// In az, this message translates to:
  /// **'Doğum tarixi'**
  String get profileEditBirthday;

  /// No description provided for @profileEditBirthdayHint.
  ///
  /// In az, this message translates to:
  /// **'Doğum tarixinizi seçin'**
  String get profileEditBirthdayHint;

  /// No description provided for @profileEditPhysicalInfo.
  ///
  /// In az, this message translates to:
  /// **'Fiziki məlumatlar'**
  String get profileEditPhysicalInfo;

  /// No description provided for @profileEditHeight.
  ///
  /// In az, this message translates to:
  /// **'Boy'**
  String get profileEditHeight;

  /// No description provided for @profileEditCurrentWeight.
  ///
  /// In az, this message translates to:
  /// **'Cari çəki'**
  String get profileEditCurrentWeight;

  /// No description provided for @profileEditTargetWeight.
  ///
  /// In az, this message translates to:
  /// **'Hədəf çəki'**
  String get profileEditTargetWeight;

  /// No description provided for @profileEditUnitCm.
  ///
  /// In az, this message translates to:
  /// **'sm'**
  String get profileEditUnitCm;

  /// No description provided for @profileEditUnitKg.
  ///
  /// In az, this message translates to:
  /// **'kq'**
  String get profileEditUnitKg;

  /// No description provided for @profileEditProgressMessage.
  ///
  /// In az, this message translates to:
  /// **'Əla gedir! Doğru yoldasan.'**
  String get profileEditProgressMessage;

  /// No description provided for @profileEditPreferences.
  ///
  /// In az, this message translates to:
  /// **'Tərcihlər'**
  String get profileEditPreferences;

  /// No description provided for @profileEditGender.
  ///
  /// In az, this message translates to:
  /// **'Cins'**
  String get profileEditGender;

  /// No description provided for @profileEditActivityLevel.
  ///
  /// In az, this message translates to:
  /// **'Aktivlik səviyyəsi'**
  String get profileEditActivityLevel;

  /// No description provided for @profileEditGoal.
  ///
  /// In az, this message translates to:
  /// **'Hədəfin'**
  String get profileEditGoal;

  /// No description provided for @profileEditConsistencyHint.
  ///
  /// In az, this message translates to:
  /// **'Ardıcıllıq önəmlidir. Kiçik addımlar böyük dəyişikliklərə aparır!'**
  String get profileEditConsistencyHint;

  /// No description provided for @profileActivitySedentary.
  ///
  /// In az, this message translates to:
  /// **'Hərəkətsiz'**
  String get profileActivitySedentary;

  /// No description provided for @profileActivityLight.
  ///
  /// In az, this message translates to:
  /// **'Az aktiv'**
  String get profileActivityLight;

  /// No description provided for @profileActivityModerate.
  ///
  /// In az, this message translates to:
  /// **'Orta aktiv'**
  String get profileActivityModerate;

  /// No description provided for @profileActivityActive.
  ///
  /// In az, this message translates to:
  /// **'Aktiv'**
  String get profileActivityActive;

  /// No description provided for @profileActivityVeryActive.
  ///
  /// In az, this message translates to:
  /// **'Çox aktiv'**
  String get profileActivityVeryActive;

  /// No description provided for @profileGoalLoseWeight.
  ///
  /// In az, this message translates to:
  /// **'Arıqlamaq'**
  String get profileGoalLoseWeight;

  /// No description provided for @profileGoalMaintainWeight.
  ///
  /// In az, this message translates to:
  /// **'Çəkini saxlamaq'**
  String get profileGoalMaintainWeight;

  /// No description provided for @profileGoalGainWeight.
  ///
  /// In az, this message translates to:
  /// **'Kökəlmək'**
  String get profileGoalGainWeight;

  /// No description provided for @profileAvatarChangeTitle.
  ///
  /// In az, this message translates to:
  /// **'Profil şəklini dəyiş'**
  String get profileAvatarChangeTitle;

  /// No description provided for @profileAvatarChangeSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Yeni şəkil çək və ya qalereyadan seç'**
  String get profileAvatarChangeSubtitle;

  /// No description provided for @profileAvatarCamera.
  ///
  /// In az, this message translates to:
  /// **'Kamera'**
  String get profileAvatarCamera;

  /// No description provided for @profileAvatarCameraSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Yeni şəkil çək'**
  String get profileAvatarCameraSubtitle;

  /// No description provided for @profileAvatarGallery.
  ///
  /// In az, this message translates to:
  /// **'Qalereya'**
  String get profileAvatarGallery;

  /// No description provided for @profileAvatarGallerySubtitle.
  ///
  /// In az, this message translates to:
  /// **'Şəkillərdən seç'**
  String get profileAvatarGallerySubtitle;

  /// No description provided for @profileAvatarDelete.
  ///
  /// In az, this message translates to:
  /// **'Profil şəklini sil'**
  String get profileAvatarDelete;

  /// No description provided for @profileAvatarCropTitle.
  ///
  /// In az, this message translates to:
  /// **'Profil şəklini seç'**
  String get profileAvatarCropTitle;

  /// No description provided for @profileAvatarCropArea.
  ///
  /// In az, this message translates to:
  /// **'Profil şəklində görünəcək hissə'**
  String get profileAvatarCropArea;

  /// No description provided for @profileAvatarCropMoveHint.
  ///
  /// In az, this message translates to:
  /// **'Şəkli sürüşdür və yaxınlaşdır'**
  String get profileAvatarCropMoveHint;

  /// No description provided for @profileAvatarCropDone.
  ///
  /// In az, this message translates to:
  /// **'Hazırdır'**
  String get profileAvatarCropDone;

  /// No description provided for @profileAvatarCropError.
  ///
  /// In az, this message translates to:
  /// **'Şəkil kəsilərkən xəta baş verdi'**
  String get profileAvatarCropError;

  /// No description provided for @profileAvatarImageOpenError.
  ///
  /// In az, this message translates to:
  /// **'Şəkil açıla bilmədi'**
  String get profileAvatarImageOpenError;

  /// No description provided for @profileAvatarImageOpenErrorDescription.
  ///
  /// In az, this message translates to:
  /// **'Başqa bir şəkil seçərək yenidən cəhd et.'**
  String get profileAvatarImageOpenErrorDescription;

  /// No description provided for @profileEditSaveChanges.
  ///
  /// In az, this message translates to:
  /// **'Yadda saxla'**
  String get profileEditSaveChanges;

  /// No description provided for @commonCancel.
  ///
  /// In az, this message translates to:
  /// **'Ləğv et'**
  String get commonCancel;

  /// No description provided for @commonConfirm.
  ///
  /// In az, this message translates to:
  /// **'Təsdiqlə'**
  String get commonConfirm;

  /// No description provided for @commonRetry.
  ///
  /// In az, this message translates to:
  /// **'Yenidən cəhd et'**
  String get commonRetry;

  /// No description provided for @commonGoBack.
  ///
  /// In az, this message translates to:
  /// **'Geri qayıt'**
  String get commonGoBack;

  /// No description provided for @commonLogin.
  ///
  /// In az, this message translates to:
  /// **'Daxil ol'**
  String get commonLogin;

  /// No description provided for @commonRegister.
  ///
  /// In az, this message translates to:
  /// **'Qeydiyyatdan keç'**
  String get commonRegister;

  /// No description provided for @datePickerBirthDate.
  ///
  /// In az, this message translates to:
  /// **'Doğum tarixi'**
  String get datePickerBirthDate;

  /// No description provided for @refreshRefreshing.
  ///
  /// In az, this message translates to:
  /// **'Yenilənir...'**
  String get refreshRefreshing;

  /// No description provided for @refreshUpdated.
  ///
  /// In az, this message translates to:
  /// **'Yeniləndi'**
  String get refreshUpdated;

  /// No description provided for @rulerTapValueToEdit.
  ///
  /// In az, this message translates to:
  /// **'Dəyişmək üçün rəqəmə toxunun'**
  String get rulerTapValueToEdit;

  /// No description provided for @rulerManualInput.
  ///
  /// In az, this message translates to:
  /// **'Rəqəmi əl ilə daxil et'**
  String get rulerManualInput;

  /// No description provided for @errorPageNotFoundTitle.
  ///
  /// In az, this message translates to:
  /// **'Səhifə tapılmadı'**
  String get errorPageNotFoundTitle;

  /// No description provided for @errorPageNotFoundSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Axtardığınız səhifə mövcud deyil və ya silinib.'**
  String get errorPageNotFoundSubtitle;

  /// No description provided for @errorPageNetworkTitle.
  ///
  /// In az, this message translates to:
  /// **'Bağlantı xətası'**
  String get errorPageNetworkTitle;

  /// No description provided for @errorPageNetworkSubtitle.
  ///
  /// In az, this message translates to:
  /// **'İnternet bağlantınızı yoxlayın və yenidən cəhd edin.'**
  String get errorPageNetworkSubtitle;

  /// No description provided for @errorPageServerTitle.
  ///
  /// In az, this message translates to:
  /// **'Server xətası'**
  String get errorPageServerTitle;

  /// No description provided for @errorPageServerSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Serverdə problem baş verdi. Bir az sonra yenidən cəhd edin.'**
  String get errorPageServerSubtitle;

  /// No description provided for @errorPageUnknownTitle.
  ///
  /// In az, this message translates to:
  /// **'Xəta baş verdi'**
  String get errorPageUnknownTitle;

  /// No description provided for @errorPageUnknownSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Gözlənilməz bir xəta baş verdi. Yenidən cəhd edin.'**
  String get errorPageUnknownSubtitle;

  /// No description provided for @activityPageTitle.
  ///
  /// In az, this message translates to:
  /// **'Aktivlik'**
  String get activityPageTitle;

  /// No description provided for @activityRefreshHealth.
  ///
  /// In az, this message translates to:
  /// **'Sağlamlıq məlumatlarını yenilə'**
  String get activityRefreshHealth;

  /// No description provided for @activityGoalUpdated.
  ///
  /// In az, this message translates to:
  /// **'Addım hədəfi yeniləndi'**
  String get activityGoalUpdated;

  /// No description provided for @activityGoalUpdateFailed.
  ///
  /// In az, this message translates to:
  /// **'Hədəf yenilənmədi'**
  String get activityGoalUpdateFailed;

  /// No description provided for @activityTodayTitle.
  ///
  /// In az, this message translates to:
  /// **'Bugünkü aktivlik'**
  String get activityTodayTitle;

  /// No description provided for @activityTodaySteps.
  ///
  /// In az, this message translates to:
  /// **'Bugünkü addımlar'**
  String get activityTodaySteps;

  /// No description provided for @activityDailyGoal.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik hədəf: {count} addım'**
  String activityDailyGoal(String count);

  /// No description provided for @activityTrackSteps.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik addımlarını izlə'**
  String get activityTrackSteps;

  /// No description provided for @activityStepUnit.
  ///
  /// In az, this message translates to:
  /// **'addım'**
  String get activityStepUnit;

  /// No description provided for @activityActiveCalories.
  ///
  /// In az, this message translates to:
  /// **'Aktiv kalori'**
  String get activityActiveCalories;

  /// No description provided for @activityDistance.
  ///
  /// In az, this message translates to:
  /// **'Məsafə'**
  String get activityDistance;

  /// No description provided for @activityCalorieUnit.
  ///
  /// In az, this message translates to:
  /// **'kcal'**
  String get activityCalorieUnit;

  /// No description provided for @activityDistanceUnit.
  ///
  /// In az, this message translates to:
  /// **'km'**
  String get activityDistanceUnit;

  /// No description provided for @activityEstimated.
  ///
  /// In az, this message translates to:
  /// **'Təxmini'**
  String get activityEstimated;

  /// No description provided for @activityDefaultWeightNote.
  ///
  /// In az, this message translates to:
  /// **'70 kq referans çəki əsasında'**
  String get activityDefaultWeightNote;

  /// No description provided for @activityNoSteps.
  ///
  /// In az, this message translates to:
  /// **'Bu gün hələ addım qeydə alınmayıb.'**
  String get activityNoSteps;

  /// No description provided for @activityLocalOnly.
  ///
  /// In az, this message translates to:
  /// **'Aktivlik bu cihazda göstərilir. Serverlə sinxronlaşdırılmayıb.'**
  String get activityLocalOnly;

  /// No description provided for @activityIncomplete.
  ///
  /// In az, this message translates to:
  /// **'Addımlar oxundu. Bəzi göstəricilər mövcud deyil.'**
  String get activityIncomplete;

  /// No description provided for @activitySyncFailedLocal.
  ///
  /// In az, this message translates to:
  /// **'Aktivlik oxundu, amma serverə göndərilmədi.'**
  String get activitySyncFailedLocal;

  /// No description provided for @activityChecking.
  ///
  /// In az, this message translates to:
  /// **'Sağlamlıq məlumatları yoxlanılır…'**
  String get activityChecking;

  /// No description provided for @activityUnavailable.
  ///
  /// In az, this message translates to:
  /// **'Bu cihazda sağlamlıq xidməti əlçatan deyil.'**
  String get activityUnavailable;

  /// No description provided for @activityReadError.
  ///
  /// In az, this message translates to:
  /// **'Məlumat oxunmadı. İcazələri yoxlayıb yenidən cəhd et.'**
  String get activityReadError;

  /// No description provided for @activityConnectPrompt.
  ///
  /// In az, this message translates to:
  /// **'Addımlarını izləmək üçün sağlamlıq məlumatlarını əlaqələndir.'**
  String get activityConnectPrompt;

  /// No description provided for @activityReconnect.
  ///
  /// In az, this message translates to:
  /// **'Yenidən qoş'**
  String get activityReconnect;

  /// No description provided for @activityConnect.
  ///
  /// In az, this message translates to:
  /// **'Qoş'**
  String get activityConnect;

  /// No description provided for @activityRetry.
  ///
  /// In az, this message translates to:
  /// **'Yenilə'**
  String get activityRetry;

  /// No description provided for @activityGoalOf.
  ///
  /// In az, this message translates to:
  /// **'{count} addım hədəfindən'**
  String activityGoalOf(String count);

  /// No description provided for @activityGoalUnavailable.
  ///
  /// In az, this message translates to:
  /// **'Hədəf yüklənməyib'**
  String get activityGoalUnavailable;

  /// No description provided for @activityGoalCompleted.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik hədəfə çatdınız!'**
  String get activityGoalCompleted;

  /// No description provided for @activityStepsRemaining.
  ///
  /// In az, this message translates to:
  /// **'{count} addım qalıb'**
  String activityStepsRemaining(String count);

  /// No description provided for @activityStartTracking.
  ///
  /// In az, this message translates to:
  /// **'Addımlarını izləməyə başla'**
  String get activityStartTracking;

  /// No description provided for @activityConnectHealth.
  ///
  /// In az, this message translates to:
  /// **'Sağlamlıq məlumatlarını qoş'**
  String get activityConnectHealth;

  /// No description provided for @activityChangeGoal.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik hədəfi dəyiş'**
  String get activityChangeGoal;

  /// No description provided for @activitySynced.
  ///
  /// In az, this message translates to:
  /// **'Aktivlik məlumatları sinxronlaşdırıldı.'**
  String get activitySynced;

  /// No description provided for @activityPermissionRequired.
  ///
  /// In az, this message translates to:
  /// **'Sağlamlıq məlumatlarına giriş icazəsi lazımdır.'**
  String get activityPermissionRequired;

  /// No description provided for @activityIncompleteNoSteps.
  ///
  /// In az, this message translates to:
  /// **'Sağlamlıq məlumatları natamamdır.'**
  String get activityIncompleteNoSteps;

  /// No description provided for @activitySyncFailed.
  ///
  /// In az, this message translates to:
  /// **'Sağlamlıq məlumatları oxunmadı və ya yenilənmədi.'**
  String get activitySyncFailed;

  /// No description provided for @activityHistoryTitle.
  ///
  /// In az, this message translates to:
  /// **'Addım statistikası'**
  String get activityHistoryTitle;

  /// No description provided for @activityHistoryFailed.
  ///
  /// In az, this message translates to:
  /// **'Statistika yüklənmədi'**
  String get activityHistoryFailed;

  /// No description provided for @activityTotalSteps.
  ///
  /// In az, this message translates to:
  /// **'Ümumi addımlar'**
  String get activityTotalSteps;

  /// No description provided for @activityDailyAverage.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik orta'**
  String get activityDailyAverage;

  /// No description provided for @activityAverageNote.
  ///
  /// In az, this message translates to:
  /// **'Orta göstərici məlumat olan günlərə əsasən hesablanır.'**
  String get activityAverageNote;

  /// No description provided for @activityHistoryLocalNote.
  ///
  /// In az, this message translates to:
  /// **'Bugünkü addımlar cihazdan göstərilir; server tarixçəsi fərqli ola bilər.'**
  String get activityHistoryLocalNote;

  /// No description provided for @activityWeekly.
  ///
  /// In az, this message translates to:
  /// **'Həftəlik'**
  String get activityWeekly;

  /// No description provided for @activityMonthly.
  ///
  /// In az, this message translates to:
  /// **'Aylıq'**
  String get activityMonthly;

  /// No description provided for @activityGoalTitle.
  ///
  /// In az, this message translates to:
  /// **'Addım hədəfi'**
  String get activityGoalTitle;

  /// No description provided for @activityGoalPrompt.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik neçə addım atmağı hədəfləyirsiniz?'**
  String get activityGoalPrompt;

  /// No description provided for @activityGoalValidation.
  ///
  /// In az, this message translates to:
  /// **'1 000–50 000 arası dəyər daxil edin'**
  String get activityGoalValidation;

  /// No description provided for @activityStepCount.
  ///
  /// In az, this message translates to:
  /// **'Addım sayı'**
  String get activityStepCount;

  /// No description provided for @activitySave.
  ///
  /// In az, this message translates to:
  /// **'Yadda saxla'**
  String get activitySave;

  /// No description provided for @homeHealthyMeals.
  ///
  /// In az, this message translates to:
  /// **'Sağlam yeməklər'**
  String get homeHealthyMeals;

  /// No description provided for @allMealsTitle.
  ///
  /// In az, this message translates to:
  /// **'Bütün yeməklər'**
  String get allMealsTitle;

  /// No description provided for @allMealsSearchHint.
  ///
  /// In az, this message translates to:
  /// **'Yemək axtar...'**
  String get allMealsSearchHint;

  /// No description provided for @allMealsSubtitle.
  ///
  /// In az, this message translates to:
  /// **'Sağlam və dadlı reseptlər'**
  String get allMealsSubtitle;

  /// No description provided for @allMealsLoadError.
  ///
  /// In az, this message translates to:
  /// **'Yeməkləri yükləmək mümkün olmadı.'**
  String get allMealsLoadError;

  /// No description provided for @allMealsEmpty.
  ///
  /// In az, this message translates to:
  /// **'Hələ heç bir yemək əlavə edilməyib.'**
  String get allMealsEmpty;

  /// No description provided for @allMealsNoResults.
  ///
  /// In az, this message translates to:
  /// **'Axtarışınıza uyğun yemək tapılmadı.'**
  String get allMealsNoResults;

  /// No description provided for @allMealsRetry.
  ///
  /// In az, this message translates to:
  /// **'Yenidən cəhd et'**
  String get allMealsRetry;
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
      <String>['az', 'en', 'ru', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'az':
      return AppLocalizationsAz();
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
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
