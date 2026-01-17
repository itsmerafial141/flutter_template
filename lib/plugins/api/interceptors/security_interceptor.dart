import "dart:convert";
import "dart:developer";

import "package:dio/dio.dart";
import "package:fast_rsa/fast_rsa.dart";
import "package:flutter_template/plugins/api/api_manager.dart";
import "package:flutter_template/plugins/api/api_security.dart";
import "package:flutter_template/plugins/api/interceptors/api_interceptor.dart";

/// Security Interceptor
/// This class handles API response security by verifying signatures
/// to ensure data integrity and authenticity.
///
/// An interceptor that verifies API response signatures to ensure data integrity.
class SecurityInterceptor extends Interceptor {
  /// Retrieves the API interceptor configuration from  API Manager.
  ApiInterceptor? configItc = ApiManager.instance.config?.configureInterceptor;

  /// Checks if security keys are initialized before verifying signatures.
  bool get _isSecurityKeyInitialized =>
      ApiManager.instance.config?.security?.PRIVATE_KEY != null &&
      ApiManager.instance.config?.security?.PUBLIC_KEY != null;

  /// Retrieves the security configuration from  API Manager.
  ApiSecurity? get security => ApiManager.instance.config?.security;

  /// Intercepts API responses and verifies the security signature.
  ///
  /// If a response contains an `X-Signature` header, the interceptor attempts to
  /// verify the signature to ensure data integrity. If verification fails, it triggers
  /// the `onResponseSecurityNotValid` callback and rejects the response.
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    try {
      if (!_isSecurityKeyInitialized) {
        throw Exception(
          "Security configuration is not initialized. Call ApiSecurity in ApiConfig before using it.",
        );
      }

      var signature =
          response.headers.value("X-Signature") ?? response.headers.value("x-signature");
      var hasSignature = signature != null;
      if (!hasSignature) return super.onResponse(response, handler);

      bool isVerified = false;
      String data = "";

      bool isAll = response.headers.value("x-response")?.toLowerCase() == "all";
      if (isAll) {
        data = jsonEncode(_funcSortList(response.data));
      } else {
        data = jsonEncode(_funcSortList(response.data["data"]));
      }

      isVerified = await _verifySignature(data, signature);

      if (!isVerified) {
        if (configItc?.onResponseSecurityNotValid != null) {
          configItc!.onResponseSecurityNotValid!(response, handler);
        }
        return handler.reject(
          DioException(
            message: "Data not valid",
            error: Exception("Signature not verified"),
            response: Response<dynamic>(requestOptions: response.requestOptions, statusCode: 406),
            stackTrace: StackTrace.current,
            requestOptions: response.requestOptions,
            type: DioExceptionType.cancel,
          ),
        );
      }

      if (configItc?.onResponseSecurityValid != null) configItc!.onResponseSecurityValid!();
      return super.onResponse(response, handler);
    } catch (e, s) {
      log(e.toString(), name: "VAM");
      log(s.toString(), name: "VAM");
      return super.onResponse(response, handler);
    }
  }

  /// Verifies the API response signature.
  ///
  /// **Parameters:**
  /// - `payload`: The response payload as a JSON string.
  /// - `signature`: The signature from the API response header.
  ///
  /// **Returns:**
  /// - `true` if the signature is valid, `false` otherwise.
  Future<bool> _verifySignature(String payload, String signature) async {
    try {
      var result = await RSA.verifyPKCS1v15(
        signature,
        payload,
        security?.hash ?? Hash.SHA256,
        security?.PUBLIC_KEY ?? "",
      );
      return result;
    } on RSAException catch (e, s) {
      log(e.toString(), name: "VAM");
      log(s.toString(), name: "VAM");
      return false;
    } catch (e, s) {
      log(e.toString(), name: "VAM");
      log(s.toString(), name: "VAM");
      return false;
    }
  }

  /// Sorts a map's keys alphabetically to ensure consistent signature verification.
  ///
  /// **Parameters:**
  /// - `list`: The map containing response data.
  ///
  /// **Returns:**
  /// - A new map with sorted keys.
  Map<String, dynamic> _funcSortList(Map list) {
    Map<String, dynamic> newmap = {};
    var keys = [...list.keys]..sort((a, b) => a.compareTo(b));
    for (final String key in keys) {
      newmap[key] = list[key];
    }
    return newmap;
  }
}
