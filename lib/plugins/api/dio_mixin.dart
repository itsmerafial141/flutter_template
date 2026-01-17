import "package:dio/dio.dart";
import "package:fast_rsa/fast_rsa.dart";

/// Provides a mixin for making HTTP requests with Dio.
///
/// This mixin defines standard RESTful methods such as GET, POST, PUT, and DELETE,
/// along with secure variants that include signature verification.
abstract class AppDioMixin {
  /// Sends a GET request to the specified [path].
  ///
  /// **Parameters:**
  /// - [path] : The endpoint path.
  /// - [baseUrl] : (Optional) Custom base URL.
  /// - [queryParameters] : (Optional) Query parameters for the request.
  /// - [headers] : (Optional) Custom headers.
  /// - [data] : (Optional) Additional request payload.
  /// - [cancelToken] : (Optional) Token for request cancellation.
  /// - [onReceiveProgress] : (Optional) Callback for tracking progress.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final response = await ApiManager.api.get("/users");
  /// print(response.data);
  /// ```
  Future<Response<T>> get<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  });

  /// Sends a secure GET request with signature verification.
  ///
  /// **Parameters:**
  /// - [path] : The endpoint path.
  /// - [baseUrl] : (Optional) Custom base URL.
  /// - [queryParameters] : (Optional) Query parameters for the request.
  /// - [headers] : (Optional) Custom headers.
  /// - [data] : (Optional) Additional request payload.
  /// - [cancelToken] : (Optional) Token for request cancellation.
  /// - [onReceiveProgress] : (Optional) Callback for tracking progress.
  /// - [payloadSignature] : (Optional) Payload for verify signature.
  /// - [signatureName] : (Optional) Custom key of value payload signature.
  /// - [hash] : (Optional) Custom hash method signature.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final response = await ApiManager.api.getSecure(
  ///   "/users",
  ///   payloadSignature: {'key' : 'value'},
  ///   signatureName: "X-Signature",
  /// );
  /// ```
  Future<Response<T>> getSecure<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    Map<String, dynamic>? payloadSignature,
    String? signatureName,
    Hash hash = Hash.SHA256,
  });

  /// Sends a POST request to the specified [path].
  ///
  /// **Parameters:**
  /// - [path] : The endpoint path.
  /// - [baseUrl] : (Optional) Custom base URL.
  /// - [queryParameters] : (Optional) Query parameters for the request.
  /// - [headers] : (Optional) Custom headers.
  /// - [data] : (Optional) Additional request payload.
  /// - [cancelToken] : (Optional) Token for request cancellation.
  /// - [onReceiveProgress] : (Optional) Callback for tracking progress.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final response = await ApiManager.api.post("/users", data: {"name": "John"});
  /// print(response.data);
  /// ```
  Future<Response<T>> post<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  });

  /// Sends a secure POST request with signature verification.
  ///
  /// **Parameters:**
  /// - [path] : The endpoint path.
  /// - [baseUrl] : (Optional) Custom base URL.
  /// - [queryParameters] : (Optional) Query parameters for the request.
  /// - [headers] : (Optional) Custom headers.
  /// - [data] : (Optional) Additional request payload.
  /// - [cancelToken] : (Optional) Token for request cancellation.
  /// - [onReceiveProgress] : (Optional) Callback for tracking progress.
  /// - [payloadSignature] : (Optional) Payload for verify signature.
  /// - [signatureName] : (Optional) Custom key of value payload signature.
  /// - [hash] : (Optional) Custom hash method signature.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final response = await ApiManager.api.postSecure(
  ///   "/users",
  ///   payloadSignature: {'key' : 'value'},
  ///   signatureName: "X-Signature",
  /// );
  /// ```
  Future<Response<T>> postSecure<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    Map<String, dynamic>? payloadSignature,
    String? signatureName,
    Hash hash = Hash.SHA256,
  });

  /// Sends a PUT request to the specified [path].
  ///
  /// **Parameters:**
  /// - [path] : The endpoint path.
  /// - [baseUrl] : (Optional) Custom base URL.
  /// - [queryParameters] : (Optional) Query parameters for the request.
  /// - [headers] : (Optional) Custom headers.
  /// - [data] : (Optional) Additional request payload.
  /// - [cancelToken] : (Optional) Token for request cancellation.
  /// - [onReceiveProgress] : (Optional) Callback for tracking progress.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final response = await ApiManager.api.put("/users/1", data: {"name": "Jane"});
  /// print(response.data);
  /// ```
  Future<Response<T>> put<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  });

  /// Sends a secure PUT request with signature verification.
  ///
  /// **Parameters:**
  /// - [path] : The endpoint path.
  /// - [baseUrl] : (Optional) Custom base URL.
  /// - [queryParameters] : (Optional) Query parameters for the request.
  /// - [headers] : (Optional) Custom headers.
  /// - [data] : (Optional) Additional request payload.
  /// - [cancelToken] : (Optional) Token for request cancellation.
  /// - [onReceiveProgress] : (Optional) Callback for tracking progress.
  /// - [payloadSignature] : (Optional) Payload for verify signature.
  /// - [signatureName] : (Optional) Custom key of value payload signature.
  /// - [hash] : (Optional) Custom hash method signature.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final response = await ApiManager.api.putSecure(
  ///   "/users",
  ///   payloadSignature: {'key' : 'value'},
  ///   signatureName: "X-Signature",
  /// );
  /// ```
  Future<Response<T>> putSecure<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    Map<String, dynamic>? payloadSignature,
    String? signatureName,
    Hash hash = Hash.SHA256,
  });

  /// Sends a PATCH request to the specified [path].
  ///
  /// **Parameters:**
  /// - [path] : The endpoint path.
  /// - [baseUrl] : (Optional) Custom base URL.
  /// - [queryParameters] : (Optional) Query parameters for the request.
  /// - [headers] : (Optional) Custom headers.
  /// - [data] : (Optional) Additional request payload.
  /// - [cancelToken] : (Optional) Token for request cancellation.
  /// - [onReceiveProgress] : (Optional) Callback for tracking progress.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final response = await ApiManager.api.patch("/users/1", data: {"name": "Jane"});
  /// print(response.data);
  /// ```
  Future<Response<T>> patch<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  });

  /// Sends a secure PATCH request with signature verification.
  ///
  /// **Parameters:**
  /// - [path] : The endpoint path.
  /// - [baseUrl] : (Optional) Custom base URL.
  /// - [queryParameters] : (Optional) Query parameters for the request.
  /// - [headers] : (Optional) Custom headers.
  /// - [data] : (Optional) Additional request payload.
  /// - [cancelToken] : (Optional) Token for request cancellation.
  /// - [onReceiveProgress] : (Optional) Callback for tracking progress.
  /// - [payloadSignature] : (Optional) Payload for verify signature.
  /// - [signatureName] : (Optional) Custom key of value payload signature.
  /// - [hash] : (Optional) Custom hash method signature.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final response = await ApiManager.api.patchSecure(
  ///   "/users",
  ///   payloadSignature: {'key' : 'value'},
  ///   signatureName: "X-Signature",
  /// );
  /// ```
  Future<Response<T>> patchSecure<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    Map<String, dynamic>? payloadSignature,
    String? signatureName,
    Hash hash = Hash.SHA256,
  });

  /// Sends a DELETE request to the specified [path].
  ///
  /// **Parameters:**
  /// - [path] : The endpoint path.
  /// - [baseUrl] : (Optional) Custom base URL.
  /// - [queryParameters] : (Optional) Query parameters for the request.
  /// - [headers] : (Optional) Custom headers.
  /// - [data] : (Optional) Additional request payload.
  /// - [cancelToken] : (Optional) Token for request cancellation.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final response = await ApiManager.delete("/users/1");
  /// print(response.data);
  /// ```
  Future<Response<T>> delete<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
  });

  /// Sends a secure DELETE request with signature verification.
  ///
  /// **Parameters:**
  /// - [path] : The endpoint path.
  /// - [baseUrl] : (Optional) Custom base URL.
  /// - [queryParameters] : (Optional) Query parameters for the request.
  /// - [headers] : (Optional) Custom headers.
  /// - [data] : (Optional) Additional request payload.
  /// - [cancelToken] : (Optional) Token for request cancellation.
  /// - [payloadSignature] : (Optional) Payload for verify signature.
  /// - [signatureName] : (Optional) Custom key of value payload signature.
  /// - [hash] : (Optional) Custom hash method signature.
  ///
  /// **Usage Example:**
  /// ```dart
  /// final response = await ApiManager.api.deleteSecure(
  ///   "/users",
  ///   payloadSignature: {'key' : 'value'},
  ///   signatureName: "X-Signature",
  /// );
  /// ```
  Future<Response<T>> deleteSecure<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    Map<String, dynamic>? payloadSignature,
    String? signatureName,
    Hash hash = Hash.SHA256,
  });
}
