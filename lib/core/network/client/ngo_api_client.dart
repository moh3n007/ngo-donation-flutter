import 'package:dio/dio.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

/// Wraps OpenAPI-generated `*Api` classes with the app-configured [Dio] (base URL,
/// timeouts, and future interceptors from [dioProvider]).
///
/// **Data layer rule:** remote data sources depend on this type. Do not import
/// `package:ngo_donation_api/...` from presentation, domain, or `main.dart`.
///
/// **Do not** use the generated [NgoDonationApi] from `src/api.dart` for app
/// wiring: it constructs its own [Dio] and default auth interceptors. The app
/// owns a single [Dio] instance instead.
class NgoApiClient {
  NgoApiClient(this._dio);

  final Dio _dio;

  AidRequestApi get aidRequest => AidRequestApi(_dio);

  AuthApi get auth => AuthApi(_dio);

  DonationApi get donation => DonationApi(_dio);

  DonorApi get donor => DonorApi(_dio);

  HealthApi get health => HealthApi(_dio);

  InventoryApi get inventory => InventoryApi(_dio);

  NotificationsApi get notifications => NotificationsApi(_dio);
}
