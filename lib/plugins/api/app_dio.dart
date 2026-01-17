import "dart:convert";

import "package:dio/dio.dart";
import "package:fast_rsa/fast_rsa.dart";
import "package:flutter_template/plugins/api/api_config.dart";
import "package:flutter_template/plugins/api/api_manager.dart";
import "package:flutter_template/plugins/api/dio_mixin.dart";

class AppDio extends AppDioMixin {
  final Dio dio;
  final ApiConfig? config;
  AppDio(this.dio, this.config);

  @override
  Future<Response<T>> get<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) {
    dio.options.baseUrl = baseUrl ?? ApiManager.instance.baseUrl;
    return dio.get(
      path,
      queryParameters: queryParameters,
      data: data,
      options: Options(headers: headers),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  @override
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
  }) async {
    dio.options.baseUrl = baseUrl ?? ApiManager.instance.baseUrl;
    return dio.get(
      path,
      queryParameters: queryParameters,
      data: data,
      options: Options(
        headers: await getSecureHeader(
          data: data,
          hash: hash,
          headers: headers,
          payloadSignature: payloadSignature,
          signatureName: signatureName,
        ),
      ),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  @override
  Future<Response<T>> post<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) {
    dio.options.baseUrl = baseUrl ?? ApiManager.instance.baseUrl;
    return dio.post(
      path,
      queryParameters: queryParameters,
      data: data,
      options: Options(headers: headers),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  @override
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
  }) async {
    dio.options.baseUrl = baseUrl ?? ApiManager.instance.baseUrl;
    return dio.post(
      path,
      queryParameters: queryParameters,
      data: data,
      options: Options(
        headers: await getSecureHeader(
          data: data,
          hash: hash,
          headers: headers,
          payloadSignature: payloadSignature,
          signatureName: signatureName,
        ),
      ),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  @override
  Future<Response<T>> put<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) {
    dio.options.baseUrl = baseUrl ?? ApiManager.instance.baseUrl;
    return dio.put(
      path,
      queryParameters: queryParameters,
      data: data,
      options: Options(headers: headers),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  @override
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
  }) async {
    dio.options.baseUrl = baseUrl ?? ApiManager.instance.baseUrl;
    return dio.put(
      path,
      queryParameters: queryParameters,
      data: data,
      options: Options(
        headers: await getSecureHeader(
          data: data,
          hash: hash,
          headers: headers,
          payloadSignature: payloadSignature,
          signatureName: signatureName,
        ),
      ),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  @override
  Future<Response<T>> patch<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) {
    dio.options.baseUrl = baseUrl ?? ApiManager.instance.baseUrl;
    return dio.patch(
      path,
      queryParameters: queryParameters,
      data: data,
      options: Options(headers: headers),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  @override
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
  }) async {
    dio.options.baseUrl = baseUrl ?? ApiManager.instance.baseUrl;
    return dio.patch(
      path,
      queryParameters: queryParameters,
      data: data,
      options: Options(
        headers: await getSecureHeader(
          data: data,
          hash: hash,
          headers: headers,
          payloadSignature: payloadSignature,
          signatureName: signatureName,
        ),
      ),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  @override
  Future<Response<T>> delete<T>(
    String path, {
    String? baseUrl,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Object? data,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) {
    dio.options.baseUrl = baseUrl ?? ApiManager.instance.baseUrl;
    return dio.delete(
      path,
      queryParameters: queryParameters,
      data: data,
      options: Options(headers: headers),
      cancelToken: cancelToken,
    );
  }

  @override
  Future<Response<T>> deleteSecure<T>(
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
  }) async {
    dio.options.baseUrl = baseUrl ?? ApiManager.instance.baseUrl;
    return dio.delete(
      path,
      queryParameters: queryParameters,
      data: data,
      options: Options(
        headers: await getSecureHeader(
          data: data,
          hash: hash,
          headers: headers,
          payloadSignature: payloadSignature,
          signatureName: signatureName,
        ),
      ),
      cancelToken: cancelToken,
    );
  }

  Future<Map<String, dynamic>?> getSecureHeader({
    Map<String, dynamic>? headers,
    Map<String, dynamic>? payloadSignature,
    String? signatureName,
    Hash hash = Hash.SHA256,
    Object? data,
  }) async {
    Map<String, dynamic> header = {};
    String signature;
    if (payloadSignature != null) {
      signature = await _encryptPayload(payloadSignature as Object, hash);
    } else {
      signature = await _encryptPayload(data, hash);
    }
    if ((signatureName ?? "").isNotEmpty) {
      header = {signatureName ?? "": signature};
    } else {
      header = {"X-Signature": signature};
    }
    if (headers != null) header.addAll(headers);
    return header;
  }

  Future<String> _encryptPayload(Object? payload, Hash? hash) async {
    try {
      var result = await RSA.signPKCS1v15(
        jsonEncode(payload),
        hash ?? Hash.SHA256,
        config?.security?.PRIVATE_KEY ?? "",
      );
      return result;
    } catch (_) {
      rethrow;
    }
  }
}
