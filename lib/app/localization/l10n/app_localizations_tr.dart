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

  @override
  String get sessionGateRetry => 'Yeniden dene';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navAidRequests => 'Talepler';

  @override
  String get navInventory => 'Envanter';

  @override
  String get navDonations => 'Bağışlar';

  @override
  String get navProfile => 'Profil';

  @override
  String get tabHomeTitle => 'Ana sayfa';

  @override
  String get tabHomeIntro =>
      'Hoş geldiniz. Yardım taleplerini, envanteri ve bağışlarınızı aşağıdaki sekmelerden keşfedin.';

  @override
  String get tabAidRequestsTitle => 'Yardım talepleri';

  @override
  String get tabInventoryTitle => 'Envanter';

  @override
  String get tabDonationsTitle => 'Bağışlar';

  @override
  String get tabProfileTitle => 'Profil';

  @override
  String get tabPlaceholderBody =>
      'Özellikler eklendikçe bu bölüm doldurulacaktır.';

  @override
  String get profileAccountEmailLabel => 'Oturum';

  @override
  String get profileSectionAccount => 'Hesap';

  @override
  String get profileSectionPreferences => 'Tercihler';

  @override
  String get profileTileTheme => 'Tema';

  @override
  String get profileTileLanguage => 'Dil';

  @override
  String get profileThemeSystem => 'Sistem varsayılanı';

  @override
  String get profileThemeLight => 'Açık';

  @override
  String get profileThemeDark => 'Koyu';

  @override
  String get profileLanguageSystem => 'Sistem varsayılanı';

  @override
  String get profileLanguageEnglish => 'İngilizce';

  @override
  String get profileLanguageTurkish => 'Türkçe';

  @override
  String get profileBottomSheetChooseTheme => 'Tema';

  @override
  String get profileBottomSheetChooseLanguage => 'Dil';

  @override
  String get profileNameFallback => 'Bağışçı';

  @override
  String get profileSignOutSubtitle =>
      'Bu cihazdaki bağışçı oturumunuzu kapatın.';

  @override
  String get donorProfileTitle => 'Bağışçı profiliniz';

  @override
  String get donorProfileSubtitle =>
      'Uygulamayı kullanmadan önce birkaç bilgiye ihtiyacımız var.';

  @override
  String get donorProfileDonorTypeLabel => 'Bağışçı türü';

  @override
  String get donorProfileDonorTypeOption1 => 'Bireysel';

  @override
  String get donorProfileDonorTypeOption2 => 'Kurumsal';

  @override
  String get donorProfileDonorTypeUnknown => 'Bilinmiyor';

  @override
  String get donorProfilePhoneLabel => 'Telefon';

  @override
  String get donorProfilePhoneMaskHint => '0(xxx)xxx-xx-xx';

  @override
  String get donorProfileAddressLabel => 'Adres (isteğe bağlı)';

  @override
  String get donorProfileCityLabel => 'Şehir (isteğe bağlı)';

  @override
  String get donorProfileCountryLabel => 'Ülke (isteğe bağlı)';

  @override
  String get donorProfileOrganizationLabel => 'Kuruluş (isteğe bağlı)';

  @override
  String get donorProfileSubmitButton => 'Kaydet ve devam et';

  @override
  String get donorProfileValidationPhoneRequired => 'Telefon numaranızı girin.';

  @override
  String get donorProfileValidationPhoneMask =>
      'Tam numarayı 0(xxx)xxx-xx-xx biçiminde girin (11 rakam).';

  @override
  String donorProfileValidationFieldMaxLength(int max) {
    return 'En fazla $max karakter olmalıdır.';
  }

  @override
  String get donorProfileEditTitle => 'Bağışçı profilini düzenle';

  @override
  String get donorProfileEditSubtitle =>
      'İletişim bilgilerinizi güncelleyin. Bağışçı türü burada değiştirilemez.';

  @override
  String get donorProfileEditSaveButton => 'Değişiklikleri kaydet';

  @override
  String get donorProfileEditSuccess => 'Profil kaydedildi.';

  @override
  String get donorProfileLoadError => 'Bağışçı profiliniz yüklenemedi.';

  @override
  String get donorProfileReadOnlyDonorTypeLabel => 'Bağışçı türü';

  @override
  String get profileTileEditDonorProfile => 'Bağışçı bilgileri';

  @override
  String get profileTileEditDonorProfileSubtitle =>
      'Telefon ve adres; kuruluş yalnızca kurumsal bağışçılar için';

  @override
  String homeHeroGreeting(String name) {
    return 'Merhaba, $name';
  }

  @override
  String get homeHeroTagline =>
      'Etkinizi takip edin; yardım talepleri, stok, bağışlar ve profil için tek dokunuşla gidin.';

  @override
  String get homeSectionShortcuts => 'Kısayollar';

  @override
  String get homeSectionImpact => 'Bağışlarınız';

  @override
  String get homeStatCash => 'Nakit';

  @override
  String get homeStatCashEmpty => '—';

  @override
  String get homeStatInKind => 'Ayni yardım';

  @override
  String get homeStatInKindEmpty => 'Henüz kayıt yok';

  @override
  String homeStatInKindQuantity(int count) {
    return '$count adet';
  }

  @override
  String homeActivityInKindWithCount(int count) {
    return 'Ayni - $count kalem';
  }

  @override
  String get homeNotificationIconTooltip => 'Bildirimler';

  @override
  String get notificationsInboxTitle => 'Bildirimler';

  @override
  String get notificationsInboxEmpty => 'Henüz bildirim yok.';

  @override
  String get homeSectionActivity => 'Son bağışlar';

  @override
  String get homeSectionUpdates => 'Güncellemeler';

  @override
  String get homeEmptyActivity => 'Henüz bağış yok — burada görünecek.';

  @override
  String get homeEmptyNotifications => 'Henüz güncelleme yok.';

  @override
  String get homeLoadError => 'Panel yüklenemedi.';

  @override
  String get homeRetry => 'Yeniden dene';

  @override
  String get homeShortcutAidSubtitle => 'Talepleri aç';

  @override
  String get homeShortcutStockSubtitle => 'Ürünlere göz at';

  @override
  String get homeShortcutDonationsSubtitle => 'Geçmişiniz';

  @override
  String get homeShortcutProfileSubtitle => 'Hesap ve ayarlar';

  @override
  String get donationTypeCash => 'Nakit';

  @override
  String get donationTypeInKind => 'Ayni';

  @override
  String get donationStatusPending => 'Beklemede';

  @override
  String get donationStatusVerified => 'Doğrulandı';

  @override
  String get donationStatusRejected => 'Reddedildi';

  @override
  String get donationUnknown => 'Bilinmiyor';

  @override
  String get notificationMsg1 => 'Kayıt';

  @override
  String get notificationMsg2 => 'Hoş geldiniz';

  @override
  String get notificationWelcomeDonorBody =>
      'Uygulamaya hoş geldiniz. Aradığınız yardım taleplerini, envanteri ve bağışlarınızı aşağıdaki sekmelerden keşfedebilirsiniz.';

  @override
  String get notificationMsg3 => 'Hesap';

  @override
  String get notificationMsg4 => 'Rol';

  @override
  String get notificationMsg10 => 'Bağış gönderildi';

  @override
  String get notificationMsg11 => 'Bağış onaylandı';

  @override
  String get notificationMsg12 => 'Bağış reddedildi';

  @override
  String get notificationMsg20 => 'Yardım talebi';

  @override
  String get notificationMsg21 => 'Talep onaylandı';

  @override
  String get notificationMsg22 => 'Dağıtım';

  @override
  String get notificationMsg23 => 'Talep reddedildi';

  @override
  String get notificationMsg30 => 'Teslim edildi';

  @override
  String get notificationFallback => 'Güncelleme';

  @override
  String get notificationDataDonationVerifiedBodyBefore => 'Kodu ';

  @override
  String get notificationDataDonationVerifiedBodyAfter =>
      ' olan bağışınız onaylandı.';

  @override
  String get notificationDataDonationRejectedBodyBefore => 'Kodu ';

  @override
  String get notificationDataDonationRejectedBodyAfter =>
      ' olan bağışınız reddedildi.';

  @override
  String get aidRequestsSearchHint => 'Anahtar kelime ile ara';

  @override
  String get aidRequestsEmptyTitle => 'Henüz talep yok';

  @override
  String get aidRequestsEmpty => 'Farklı bir arama terimi deneyin.';

  @override
  String get aidRequestsLoadError => 'Yardım talepleri yüklenemedi.';

  @override
  String get aidRequestsItemFallback => '—';

  @override
  String get inventorySearchHint => 'Ürün ara';

  @override
  String get inventoryCategoryHint => 'Kategori filtresi';

  @override
  String get inventorySortLabel => 'Sırala';

  @override
  String get inventorySortRelevance => 'Varsayılan';

  @override
  String get inventorySortNameAsc => 'Ad A–Z';

  @override
  String get inventorySortNameDesc => 'Ad Z–A';

  @override
  String get inventorySortCategoryAsc => 'Kategori A–Z';

  @override
  String get inventorySortCategoryDesc => 'Kategori Z–A';

  @override
  String get inventoryEmptyTitle => 'Öğe bulunamadı';

  @override
  String get inventoryEmpty => 'Arama, kategori veya sıralamayı değiştirin.';

  @override
  String get inventoryLoadError => 'Envanter yüklenemedi.';

  @override
  String get inventoryItemFallback => '—';

  @override
  String get donationFABTooltip => 'Yeni bağış';

  @override
  String get donationFilterAction => 'Filtre';

  @override
  String get donationFilterSheetTitle => 'Filtreler';

  @override
  String get donationFilterStatusHeading => 'Durum';

  @override
  String get donationFilterTypeHeading => 'Tür';

  @override
  String get donationFilterAll => 'Tümü';

  @override
  String get donationFilterPending => 'Beklemede';

  @override
  String get donationFilterVerified => 'Doğrulandı';

  @override
  String get donationFilterRejected => 'Reddedildi';

  @override
  String get donationFilterCash => 'Nakit';

  @override
  String get donationFilterInKind => 'Ayni';

  @override
  String get donationFilterApply => 'Uygula';

  @override
  String get donationListLoadError => 'Bağışlar yüklenemedi.';

  @override
  String get donationListEmptyTitle => 'Henüz bağış yok';

  @override
  String get donationListEmpty => 'Bağışlarınız burada görünecek.';

  @override
  String donationListInKindLines(int count) {
    return '$count envanter satırı';
  }

  @override
  String get donationListTrackingPrefix => 'Kod';

  @override
  String get donationTypeUnknown => 'Bilinmeyen tür';

  @override
  String get donationStatusUnknown => 'Bilinmeyen durum';

  @override
  String get donationCreateTitle => 'Yeni bağış';

  @override
  String get donationCreateKindHeading => 'Bağış türü';

  @override
  String get donationCreateSubmit => 'Bağışı gönder';

  @override
  String get donationCreateAmountLabel => 'Tutar';

  @override
  String get donationCreateAmountHint => '0,00';

  @override
  String get donationCreateAmountRequired => 'Tutar girin.';

  @override
  String get donationCreateAmountInvalid =>
      'Sıfırdan büyük geçerli bir tutar girin.';

  @override
  String get donationCreateInventoryIdLabel => 'Envanter no';

  @override
  String get donationCreateInventoryItemLabel => 'Ürün';

  @override
  String get donationCreateSelectInventoryHint => 'Ara ve seç';

  @override
  String get donationCreateInventoryRequired => 'Bir envanter öğesi seçin.';

  @override
  String get donationCreateInventorySheetTitle => 'Öğe seçin';

  @override
  String get donationCreateInventoryLoadError => 'Envanter yüklenemedi.';

  @override
  String get donationCreateInventoryEmpty => 'Aramanızla eşleşen öğe yok.';

  @override
  String get donationCreateQuantityLabel => 'Adet';

  @override
  String get donationCreateInventoryIdHint => 'Kimlik';

  @override
  String get donationCreateQuantityHint => 'Adet';

  @override
  String get donationCreateInventoryIdInvalid =>
      'Geçerli bir envanter kimliği girin.';

  @override
  String get donationCreateQuantityInvalid => 'En az 1 adet girin.';

  @override
  String get donationCreateAddLine => 'Satır ekle';

  @override
  String get donationCreateInKindSectionTitle => 'Bağışlanacak ürünler';

  @override
  String get donationCreateInKindSectionBody =>
      'Envanterden ürün seçin ve adedini girin. Birden fazla ürün için yeni satır ekleyin.';

  @override
  String donationCreateProductNumber(int number) {
    return 'Ürün $number';
  }

  @override
  String get donationCreateAddAnotherItem => 'Başka ürün ekle';

  @override
  String get donationCreateRemoveLine => 'Kaldır';

  @override
  String get donationCreateInKindRequired => 'En az bir kalem ekleyin.';

  @override
  String get donationCreateSuccess => 'Bağış gönderildi';

  @override
  String get donationDetailTitle => 'Bağış';

  @override
  String get donationDetailLoadError => 'Bu bağış yüklenemedi.';

  @override
  String get donationDetailAmountLabel => 'Tutar';

  @override
  String get donationDetailSubmittedLabel => 'Gönderim';

  @override
  String get donationDetailTrackingLabel => 'Takip kodu';

  @override
  String get donationDetailTrackingCopyTooltip => 'Panoya kopyala';

  @override
  String get donationDetailTrackingCopied => 'Takip kodu kopyalandı';

  @override
  String get donationDetailItemsHeading => 'Kalemler';

  @override
  String donationDetailInventoryLine(String id, String qty) {
    return 'Envanter #$id × $qty';
  }

  @override
  String donationDetailInventoryNameLine(String name, String qty) {
    return '$name × $qty';
  }

  @override
  String get donationDeleteLabel => 'Bağışı sil';

  @override
  String get donationDeleteConfirmTitle => 'Bağış silinsin mi?';

  @override
  String get donationDeleteConfirmBody =>
      'Bu işlem yalnızca beklemedeki bağışlar için geçerlidir.';

  @override
  String get donationDeleteSuccess => 'Bağış silindi';

  @override
  String get donationSummaryHeading => 'Toplamlarınız';

  @override
  String get commonCancel => 'İptal';
}
