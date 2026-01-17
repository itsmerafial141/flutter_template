import "package:dio/dio.dart";
import "package:flutter_template/plugins/api/api_manager.dart";
import "package:flutter_template/plugins/api/interceptors/api_interceptor.dart";

/// Token Interceptor
/// This class handles authentication token management by adding the token
/// to request headers if available.
///
/// An interceptor that automatically appends authentication tokens
/// to API request headers.
class TokenInterceptor extends Interceptor {
  /// Retrieves the API interceptor configuration from  API Manager.
  ApiInterceptor? config = ApiManager.instance.config?.configureInterceptor;

  /// Intercepts outgoing requests and attaches the authentication token.
  ///
  /// If a token is available, it is added to the request headers with
  /// the key defined in the interceptor configuration (`Authorization` by default).
  ///
  /// If a callback for token request handling is defined, it is triggered.
  ///
  /// **Usage Example:**
  /// ```dart
  /// dio.interceptors.add(TokenInterceptor());
  /// ```
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    var tokenHeader = options.headers.keys.where((e) => e.toLowerCase() == _tokenKey.toLowerCase());
    var hasTokenKey = tokenHeader.isNotEmpty;

    // Check if a token exists and append it to the request headers
    if (ApiManager.getToken.isNotEmpty && !hasTokenKey) {
      options.headers.addAll(<String, dynamic>{_tokenKey: "Bearer ${ApiManager.getToken}"});
    }

    // Trigger the configured onRequestToken callback if available
    if (config?.onRequestToken != null) config!.onRequestToken!();

    // Proceed with the request
    super.onRequest(options, handler);
  }

  /// Retrieves the token key from the configuration or defaults to "Authorization".
  String get _tokenKey => config?.tokenKey ?? "Authorization";
}
