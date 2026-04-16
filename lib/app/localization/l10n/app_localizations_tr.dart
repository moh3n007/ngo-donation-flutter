// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'NGO Bağış';

  @override
  String get healthCheckSectionTitle => 'Sunucu bağlantısı';

  @override
  String get healthCheckBaseUrlCaption =>
      'Kullanılan API taban adresi (dart-define veya varsayılan):';

  @override
  String get healthCheckButton => 'GET /api/Health çağır';

  @override
  String get healthCheckRunning => 'Çağrılıyor…';

  @override
  String healthCheckSuccess(String status) {
    return 'Sunucu durumu: $status';
  }

  @override
  String healthCheckError(String message) {
    return 'İstek başarısız: $message';
  }

  @override
  String get authLoginHeadline => 'Tekrar hoş geldiniz';

  @override
  String get authLoginSubtitle =>
      'Önem verdiğiniz yardım çalışmalarına bağış yapmaya devam edin.';

  @override
  String get authRegisterHeadline => 'Bağışçı olarak katılın';

  @override
  String get authRegisterSubtitle =>
      'Bağışlarınızı güvenle oluşturup takip etmek için hesap açın.';

  @override
  String get authNoAccountPrompt => 'Hesabınız yok mu?';

  @override
  String get authHasAccountPrompt => 'Zaten hesabınız var mı?';

  @override
  String get authLoginButton => 'Giriş yap';

  @override
  String get authRegisterButton => 'Hesap oluştur';

  @override
  String get authFieldEmail => 'E-posta';

  @override
  String get authFieldPassword => 'Şifre';

  @override
  String get authFieldFullName => 'Ad soyad';

  @override
  String get authDonorOnlyHint =>
      'Yalnızca bağışçı hesapları. Personel ve yönetici için ayrı uygulamalar kullanılır.';

  @override
  String get authLogoutTooltip => 'Çıkış yap';

  @override
  String get authValidationEmailRequired => 'E-posta adresinizi girin.';

  @override
  String get authValidationEmailInvalid => 'Geçerli bir e-posta adresi girin.';

  @override
  String get authValidationPasswordRequired => 'Şifrenizi girin.';

  @override
  String authValidationPasswordMinLength(int min) {
    return 'Şifre en az $min karakter olmalıdır.';
  }

  @override
  String get authValidationFullNameRequired => 'Ad ve soyadınızı girin.';
}
