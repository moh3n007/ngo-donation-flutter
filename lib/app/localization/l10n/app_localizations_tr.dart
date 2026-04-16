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
  String get authTitle => 'Giriş';

  @override
  String get authTabLogin => 'Giriş yap';

  @override
  String get authTabRegister => 'Kayıt ol';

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
}
