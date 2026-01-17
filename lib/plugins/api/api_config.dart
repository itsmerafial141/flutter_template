// ignore_for_file: constant_identifier_names

import "dart:async";

import "package:dio/dio.dart";
import "package:flutter_template/plugins/api/api_security.dart";
import "package:flutter_template/plugins/api/enums/header_type.dart";
import "package:flutter_template/plugins/api/interceptors/api_interceptor.dart";

/// Configuration class for  API
/// Extends Dio's BaseOptions to provide default configurations
class ApiConfig extends BaseOptions {
  /// Default connection timeout duration
  static const Duration CONNECTION_TIME_OUT = Duration(seconds: 90);

  /// Default receive timeout duration
  static const Duration RECEIVE_TIME_OUT = Duration(seconds: 50);

  /// Default send timeout duration
  static const Duration SEND_TIME_OUT = Duration(seconds: 50);

  /// Determines whether to receive data even when an error occurs
  static const bool RECEIVE_DATA_WHEN_ERROR = true;

  /// Default header type for API requests
  static const HeaderType DEFAULT_HEADERS = HeaderType.DEFAULT;

  /// Security settings for API requests
  ApiSecurity? security;

  /// Configuration for API interceptors
  final ApiInterceptor configureInterceptor;

  /// Private constructor for internal usage
  ApiConfig._({
    super.method,
    super.baseUrl,
    super.connectTimeout = CONNECTION_TIME_OUT,
    super.receiveTimeout = RECEIVE_TIME_OUT,
    super.sendTimeout = SEND_TIME_OUT,
    super.queryParameters,
    super.extra,
    super.headers,
    super.preserveHeaderCase = false,
    super.responseType = ResponseType.json,
    super.contentType,
    super.validateStatus,
    super.receiveDataWhenStatusError = RECEIVE_DATA_WHEN_ERROR,
    super.followRedirects,
    super.maxRedirects,
    super.persistentConnection,
    super.requestEncoder,
    super.responseDecoder,
    super.listFormat,
    this.security,
    this.configureInterceptor = const ApiInterceptor(),
  });

  /// Factory method to create an instance of ApiConfig
  ///
  /// **Parameters:**
  /// - `baseUrl`: The base URL for API requests.
  /// - `headers`: Optional custom headers.
  /// - `security`: Optional security configurations.
  /// - `configureInterceptor`: Required interceptor configuration.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final apiConfig = ApiConfig(
  ///   baseUrl: "https://api.example.com",
  ///   configureInterceptor: ApiInterceptor(),
  /// );
  /// ```
  factory ApiConfig({
    String? method,
    String baseUrl = "",
    Duration? connectTimeout = CONNECTION_TIME_OUT,
    Duration? receiveTimeout = RECEIVE_TIME_OUT,
    Duration? sendTimeout = SEND_TIME_OUT,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? extra,
    Map<String, dynamic>? headers,
    bool? preserveHeaderCase = false,
    ResponseType? responseType = ResponseType.json,
    String? contentType,
    bool Function(int?)? validateStatus,
    bool? receiveDataWhenStatusError = RECEIVE_DATA_WHEN_ERROR,
    bool? followRedirects,
    int? maxRedirects,
    bool? persistentConnection,
    FutureOr<List<int>> Function(String, RequestOptions)? requestEncoder,
    FutureOr<String?> Function(List<int>, RequestOptions, ResponseBody)? responseDecoder,
    ListFormat? listFormat,
    ApiSecurity? security,
    ApiInterceptor configureInterceptor = const ApiInterceptor(),
  }) {
    return ApiConfig._(
      method: method,
      baseUrl: baseUrl,
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
      sendTimeout: sendTimeout,
      queryParameters: queryParameters,
      extra: extra,
      headers: headers ?? DEFAULT_HEADERS.data,
      preserveHeaderCase: preserveHeaderCase,
      responseType: responseType,
      contentType: contentType,
      validateStatus: validateStatus,
      receiveDataWhenStatusError: receiveDataWhenStatusError,
      followRedirects: followRedirects,
      maxRedirects: maxRedirects,
      persistentConnection: persistentConnection,
      requestEncoder: requestEncoder,
      responseDecoder: responseDecoder,
      listFormat: listFormat,
      security: security,
      configureInterceptor: configureInterceptor,
    );
  }

  /// Creates a copy of the existing configuration with updated values.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final newConfig = oldConfig.copyWith(baseUrl: "https://new-api.com");
  /// ```
  @override
  ApiConfig copyWith({
    String? method,
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    String? path,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    Duration? sendTimeout,
    Map<String, Object?>? extra,
    Map<String, Object?>? headers,
    bool? preserveHeaderCase,
    ResponseType? responseType,
    String? contentType,
    ValidateStatus? validateStatus,
    bool? receiveDataWhenStatusError,
    bool? followRedirects,
    int? maxRedirects,
    bool? persistentConnection,
    RequestEncoder? requestEncoder,
    ResponseDecoder? responseDecoder,
    ListFormat? listFormat,
    ApiSecurity? security,
    ApiInterceptor? configureInterceptor,
  }) {
    return ApiConfig(
      method: method ?? this.method,
      queryParameters: queryParameters ?? this.queryParameters,
      connectTimeout: connectTimeout ?? this.connectTimeout,
      receiveTimeout: receiveTimeout ?? this.receiveTimeout,
      sendTimeout: sendTimeout ?? this.sendTimeout,
      extra: extra ?? Map.from(this.extra),
      headers: headers ?? Map.from(this.headers),
      preserveHeaderCase: preserveHeaderCase ?? this.preserveHeaderCase,
      responseType: responseType ?? this.responseType,
      contentType: contentType ?? this.contentType,
      validateStatus: validateStatus ?? this.validateStatus,
      receiveDataWhenStatusError: receiveDataWhenStatusError ?? this.receiveDataWhenStatusError,
      followRedirects: followRedirects ?? this.followRedirects,
      maxRedirects: maxRedirects ?? this.maxRedirects,
      persistentConnection: persistentConnection ?? this.persistentConnection,
      requestEncoder: requestEncoder ?? this.requestEncoder,
      responseDecoder: responseDecoder ?? this.responseDecoder,
      listFormat: listFormat ?? this.listFormat,
      security: security,
      configureInterceptor: configureInterceptor ?? this.configureInterceptor,
    );
  }

  ApiConfig replace(ApiConfig? config) {
    return ApiConfig(
      method: config?.method,
      baseUrl: config?.baseUrl ?? super.baseUrl,
      queryParameters: config?.queryParameters,
      connectTimeout: config?.connectTimeout,
      receiveTimeout: config?.receiveTimeout,
      sendTimeout: config?.sendTimeout,
      extra: config?.extra,
      headers: config?.headers,
      preserveHeaderCase: config?.preserveHeaderCase,
      responseType: config?.responseType,
      contentType: config?.contentType,
      validateStatus: config?.validateStatus,
      receiveDataWhenStatusError: config?.receiveDataWhenStatusError,
      followRedirects: config?.followRedirects,
      maxRedirects: config?.maxRedirects,
      persistentConnection: config?.persistentConnection,
      requestEncoder: config?.requestEncoder,
      responseDecoder: config?.responseDecoder,
      listFormat: config?.listFormat,
      security: security,
      configureInterceptor: config?.configureInterceptor ?? const ApiInterceptor(),
    );
  }
}
