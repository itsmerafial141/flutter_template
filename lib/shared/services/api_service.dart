///  API Manager
/// A library to manage API requests with Dio

import "package:connectivity_plus/connectivity_plus.dart";
import "package:dio/dio.dart";
import "package:flutter_template/plugins/api/api_config.dart";
import "package:flutter_template/plugins/api/app_dio.dart";
import "package:flutter_template/plugins/api/dio_mixin.dart";
import "package:flutter_template/plugins/api/interceptors/dio_connectivity_request_retrier.dart";
import "package:flutter_template/plugins/api/interceptors/refresh_token_interceptor.dart";
import "package:flutter_template/plugins/api/interceptors/retry_interceptor.dart";
import "package:flutter_template/shared/services/flavor_servce.dart";
import "package:get/get.dart";

/// Main class for managing API requests
class ApiService extends GetxService {
  /// Returns the singleton instance of ApiManager
  static ApiService get find => Get.find<ApiService>();

  /// Base API URL
  late final String baseUrl;

  /// API configuration
  late final ApiConfig? config;

  /// Main API client instance
  late final AppDio _apiClient;

  /// Dio instance for making requests
  late final Dio dio;

  /// Authentication token
  String _token = "";

  /// Indicates if the instance is initialized
  bool _isInitialized = false;

  /// Returns the main API client instance
  ///
  /// **Usage Example:**
  /// ```dart
  /// final apiClient = ApiManager.api;
  /// ```
  static AppDioMixin get api {
    _checkInitialization();
    return find._apiClient;
  }

  /// Sets the authentication token
  ///
  /// **Parameters:**
  /// - `value`: The new authentication token.
  ///
  /// **Usage Example:**
  /// ```dart
  /// ApiManager.setToken = "new_token";
  /// ```
  static set setToken(String value) {
    _checkInitialization();
    find._token = value;
  }

  /// Retrieves the authentication token
  ///
  /// **Returns:**
  /// - The stored authentication token.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final token = ApiManager.getToken;
  /// ```
  static String get getToken {
    _checkInitialization();
    return find._token;
  }

  /// Initializes the  API Manager
  ///
  /// This method must be called before making API requests.
  /// It sets up the API base URL, configuration, Dio instance, and interceptors.
  ///
  /// **Example Usage:**
  /// ```dart
  /// void main() async {
  ///   WidgetsFlutterBinding.ensureInitialized();
  ///   await ApiManager.initialize(
  ///     baseUrl: "https://api.example.com",
  ///     config: ApiConfig(),
  ///     interceptors: [CustomInterceptor()],
  ///   );
  ///   runApp(MyApp());
  /// }
  /// ```
  Future<ApiService> init({
    String? baseUrl,
    Dio? dioInstance,
    ApiConfig? config,
    Iterable<Interceptor>? interceptors,
  }) async {
    this.baseUrl = baseUrl ?? FlavorService.find.value.baseUrl;
    this.config = config;
    this.config?.baseUrl = baseUrl ?? FlavorService.find.value.baseUrl;
    dio = dioInstance ?? defaultDioInstance(baseUrl);
    _apiClient = AppDio(dio, config);
    _isInitialized = true;
    dio.interceptors.addAll([..._defaultInterceptor, ...?interceptors]);
    return this;
  }

  /// Returns a list of default interceptors
  static List<Interceptor> get _defaultInterceptor {
    return [
      // SecurityInterceptor(),
      // TokenInterceptor(),
      RefreshTokenInterceptor(),
      RetryInterceptor(
        requestRetrier: DioConnectivityRequestRetrier(dio: find.dio, connectivity: Connectivity()),
      ),
      // LoggerInterceptor(),
    ];
  }

  /// Returns a new Dio instance
  ///
  /// **Parameters:**
  /// - `baseUrl`: (Optional) The base URL for the new Dio instance.
  ///
  /// **Returns:**
  /// - A new instance of Dio with the provided configuration.
  Dio defaultDioInstance([String? baseUrl]) {
    return Dio(find.config);
  }

  /// Ensures the API Manager is initialized before use
  ///
  /// Throws an exception if ApiManager is not initialized.
  static void _checkInitialization() {
    if (!find._isInitialized) {
      throw Exception(
        " Api Manager is not initialized. Call ApiManager.initialize() in main.dart before using it.",
      );
    }
  }
}
