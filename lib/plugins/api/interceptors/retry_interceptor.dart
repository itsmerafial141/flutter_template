import "dart:io";

import "package:dio/dio.dart";
import "package:flutter_template/plugins/api/interceptors/dio_connectivity_request_retrier.dart";

/// Retry Interceptor
/// This class handles automatic retrying of failed network requests
/// due to connection errors.
///
/// An interceptor that retries failed API requests when a connection error occurs.
class RetryInterceptor extends Interceptor {
  /// The request retrier responsible for scheduling a retry attempt.
  final DioConnectivityRequestRetrier requestRetrier;

  /// Constructs an instance of `RetryInterceptor`.
  ///
  /// **Parameters:**
  /// - `requestRetrier`: An instance of `DioConnectivityRequestRetrier` to handle retries.
  ///
  /// **Usage Example:**
  /// ```dart
  /// dio.interceptors.add(
  ///   RetryInterceptor(requestRetrier: DioConnectivityRequestRetrier(dio: dio)),
  /// );
  /// ```
  RetryInterceptor({required this.requestRetrier});

  /// Intercepts API request errors and retries if applicable.
  ///
  /// If the error is a connection error (`SocketException`), it schedules a retry attempt.
  /// If the retry is successful, it resolves the request with the new response.
  /// Otherwise, it propagates the error to the next handler.
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (_shouldRetry(err)) {
      try {
        var response = await requestRetrier.scheduleRequestRetry(err.requestOptions);
        return handler.resolve(response);
      } catch (e) {
        return super.onError(err, handler);
      }
    }
    return super.onError(err, handler);
  }

  /// Determines whether a request should be retried.
  ///
  /// **Parameters:**
  /// - `err`: The Dio exception that occurred.
  ///
  /// **Returns:**
  /// - `true` if the error is a connection error and should be retried, `false` otherwise.
  bool _shouldRetry(DioException err) {
    return err.error != null &&
        err.error is SocketException &&
        err.type == DioExceptionType.connectionError;
  }
}
