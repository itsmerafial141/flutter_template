import "dart:async";

import "package:connectivity_plus/connectivity_plus.dart";
import "package:dio/dio.dart";
import "package:flutter_template/shared/extensions/future_extension.dart";

/// Dio Connectivity Request Retrier
/// This class is responsible for retrying failed requests when the device
/// regains internet connectivity.
///
/// Handles retrying network requests when connectivity is restored.
class DioConnectivityRequestRetrier {
  /// The Dio instance used to retry requests.
  final Dio dio;

  /// The Connectivity instance to listen for network changes.
  final Connectivity connectivity;

  /// Creates an instance of `DioConnectivityRequestRetrier`.
  ///
  /// **Parameters:**
  /// - `dio`: The Dio client instance.
  /// - `connectivity`: The connectivity manager for monitoring network changes.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final retrier = DioConnectivityRequestRetrier(
  ///   dio: Dio(),
  ///   connectivity: Connectivity(),
  /// );
  /// ```
  DioConnectivityRequestRetrier({required this.dio, required this.connectivity});

  /// Schedules a request retry when internet connectivity is restored.
  ///
  /// **Parameters:**
  /// - `requestOptions`: The options of the failed request.
  ///
  /// **Returns:**
  /// - A `Future<Response>` that completes when the request is retried.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final response = await retrier.scheduleRequestRetry(requestOptions);
  /// ```
  Future<Response> scheduleRequestRetry(RequestOptions requestOptions) async {
    late StreamSubscription streamSubscription;
    final responseCompleter = Completer<Response>();

    // Listen for connectivity changes
    streamSubscription = connectivity.onConnectivityChanged.listen((connectivityResult) async {
      if (!connectivityResult.contains(ConnectivityResult.none)) {
        streamSubscription.cancel().unawait;
        responseCompleter.complete(
          dio.request(
            requestOptions.path,
            cancelToken: requestOptions.cancelToken,
            data: requestOptions.data,
            onReceiveProgress: requestOptions.onReceiveProgress,
            onSendProgress: requestOptions.onSendProgress,
            queryParameters: requestOptions.queryParameters,
            options: Options(
              method: dio.options.method,
              sendTimeout: dio.options.sendTimeout,
              receiveTimeout: dio.options.receiveTimeout,
              extra: dio.options.extra,
              headers: dio.options.headers,
              preserveHeaderCase: dio.options.preserveHeaderCase,
              responseType: dio.options.responseType,
              contentType: dio.options.contentType,
              validateStatus: dio.options.validateStatus,
              receiveDataWhenStatusError: dio.options.receiveDataWhenStatusError,
              followRedirects: dio.options.followRedirects,
              maxRedirects: dio.options.maxRedirects,
              persistentConnection: dio.options.persistentConnection,
              requestEncoder: dio.options.requestEncoder,
              responseDecoder: dio.options.responseDecoder,
              listFormat: dio.options.listFormat,
            ),
          ),
        );
      }
    });

    return responseCompleter.future;
  }
}
