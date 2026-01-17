import "package:dio/dio.dart";
import "package:fast_rsa/fast_rsa.dart";

///  API Interceptor
/// This class provides configuration options for API interceptors.
///
/// It allows enabling/disabling logging, retry mechanisms, security,
/// token authentication, and Sentry error reporting.
///
/// Configuration class for API interceptors.
///
/// This class controls various interceptor settings such as logging,
/// retry mechanisms, security, token authentication, and Sentry integration.
class ApiInterceptor {
  /// Enables or disables logging.
  final bool useLogger;

  /// Enables or disables automatic retry mechanism.
  final bool useRetry;

  /// Enables or disables API security verification.
  final bool useSecurity;

  /// Enables or disables token-based authentication.
  final bool useToken;

  /// Enables or disables Sentry error tracking.
  final bool useSentry;

  /// Callback function triggered when a token request is made.
  final void Function()? onRequestToken;

  /// Callback function triggered when security validation fails.
  final void Function(Response response, ResponseInterceptorHandler handler)?
  onResponseSecurityNotValid;

  /// Callback function triggered when security validation passes.
  final void Function()? onResponseSecurityValid;

  /// The key used for storing and retrieving authentication tokens.
  final String? tokenKey;

  /// **Deprecated:** Since 1.0.0-beta.9.
  ///
  /// Use `ApiSecurity` in `ApiConfig` to determine the hashing algorithm.
  ///
  /// **Example Usage:**
  /// ```dart
  /// ApiConfig(
  ///   security: ApiSecurity(
  ///     PRIVATE_KEY: "PRIVATE_KEY",
  ///     PUBLIC_KEY: "PUBLIC_KEY",
  ///     hash: Hash.SHA256,
  ///   ),
  /// )
  /// ```
  @Deprecated("""
      Since 1.0.0-beta.9: Use ApiSecurity in the ApiConfig argument to determine the Hash.
    """)
  final Hash hash;

  /// A function to determine if an error should be excluded from retry handling.
  final bool Function(DioException err, ErrorInterceptorHandler handler)? errorExclude;

  /// A function that generates a custom error title based on the error details.
  final String Function(DioException err, ErrorInterceptorHandler handler)? errorTitle;

  /// Constructs an instance of `ApiInterceptor`.
  ///
  /// **Parameters:**
  /// - `useLogger`: Enables/disables logging (default: `true`).
  /// - `useRetry`: Enables/disables automatic retry mechanism (default: `true`).
  /// - `useSecurity`: Enables/disables security verification (default: `true`).
  /// - `useToken`: Enables/disables token-based authentication (default: `true`).
  /// - `useSentry`: Enables/disables Sentry error tracking (default: `false`).
  /// - `onRequestToken`: Callback when requesting a token.
  /// - `onResponseSecurityNotValid`: Callback when security validation fails.
  /// - `onResponseSecurityValid`: Callback when security validation passes.
  /// - `tokenKey`: The key used for token storage.
  /// - `errorExclude`: Function to exclude specific errors from retry handling.
  /// - `errorTitle`: Function to generate a custom error title.
  /// - `errorSentryEvent`: List of Sentry events for error tracking.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final apiInterceptor = ApiInterceptor(
  ///   useLogger: true,
  ///   useRetry: true,
  ///   useSecurity: true,
  ///   useToken: true,
  ///   useSentry: false,
  ///   tokenKey: "Authorization",
  ///   onRequestToken: () => print("Requesting token"),
  ///   onResponseSecurityNotValid: () => print("Security check failed"),
  ///   onResponseSecurityValid: () => print("Security check passed"),
  /// );
  /// ```
  const ApiInterceptor({
    this.useLogger = true,
    this.useRetry = true,
    this.useSecurity = true,
    this.useToken = true,
    this.useSentry = false,
    this.onRequestToken,
    this.onResponseSecurityNotValid,
    this.onResponseSecurityValid,
    this.tokenKey,
    @Deprecated("""
        Since 1.0.0-beta.9: Use ApiSecurity in the ApiConfig argument to determine the Hash.
      """)
    this.hash = Hash.SHA256,
    this.errorExclude,
    this.errorTitle,
  });
}
