import "package:dio/dio.dart";

class RefreshTokenInterceptor extends Interceptor {
  // RefreshTokenInterceptor();

  // static Completer<AuthModel>? _refreshCompleter;
  // static bool _isForceLoggingOut = false;

  // bool _shouldAttemptRefresh(DioException err) {
  //   final statusCode = err.response?.statusCode;
  //   if (statusCode == 401 || statusCode == 403) return true;
  //   final message = err.response?.data?["message"]?.toString().toLowerCase();
  //   if (message == null) return false;
  //   return message.contains("token") ||
  //       message.contains("unauthorized") ||
  //       message.contains("unauthenticated");
  // }

  // @override
  // Future onError(DioException err, ErrorInterceptorHandler handler) async {
  //   if (!_shouldAttemptRefresh(err)) return handler.next(err);
  //   if (!(DataService.instance.user.getToken?.isNotEmpty ?? true)) return handler.next(err);

  //   final authModel = DataService.instance.user.getAuthModel();
  //   final refreshToken = authModel?.refreshToken;
  //   if (refreshToken == null || refreshToken.isEmpty) {
  //     await _forceLogout();
  //     return handler.next(err);
  //   }

  //   if (_refreshCompleter != null) {
  //     try {
  //       final result = await _refreshCompleter!.future;
  //       final token = result.accessToken;
  //       if (token == null || token.isEmpty) {
  //         throw BaseResponse.fromUnknownError();
  //       }
  //       return handler.resolve(await _retryRequest(err, token));
  //     } catch (_) {
  //       return handler.next(err);
  //     }
  //   }

  //   _refreshCompleter = Completer<AuthModel>();

  //   try {
  //     final refreshed = await AuthRepository.instance.refreshToken(refreshToken: refreshToken);
  //     await AuthService.instance.refreshSession(refreshed);
  //     var param = BusinessParam(businessId: BusinessController.find.defaultBusiness?.id ?? 1);
  //     final responseUser = await AuthRepository.instance.getCurrentUser(param: param);
  //     await DataService.instance.user.setUserModel(responseUser);
  //     final newToken = refreshed.accessToken;
  //     if (newToken == null || newToken.isEmpty) {
  //       throw BaseResponse.fromUnknownError();
  //     }
  //     _refreshCompleter?.complete(refreshed);
  //     return handler.resolve(await _retryRequest(err, newToken));
  //   } on BaseResponse catch (e) {
  //     // Complete error untuk notify pending requests
  //     // Note: Error ini akan ter-capture oleh global error handler (runZonedGuarded)
  //     // dan dikirim ke Sentry. Format error sudah di-improve di BaseResponse.toString()
  //     _refreshCompleter?.completeError(e);
  //     await _forceLogout(message: e.message);
  //     // Pass original error to next handler (will be logged by SentryInterceptor)
  //     return handler.next(err);
  //   } catch (e, s) {
  //     e.printError();
  //     s.printError();
  //     if (!(_refreshCompleter?.isCompleted ?? false)) {
  //       _refreshCompleter?.completeError(BaseResponse.fromUnknownError());
  //     }
  //     await _forceLogout();
  //     return handler.next(err);
  //   } finally {
  //     _refreshCompleter = null;
  //   }
  // }

  // Future<Response<dynamic>> _retryRequest(DioException err, String newToken) {
  //   final requestOptions = err.requestOptions;
  //   final headers = Map<String, dynamic>.from(requestOptions.headers)
  //     ..update("Authorization", (_) => "Bearer $newToken", ifAbsent: () => "Bearer $newToken");

  //   final newOptions = requestOptions.copyWith(
  //     headers: headers,
  //     data: requestOptions.data,
  //     path: requestOptions.path,
  //     method: requestOptions.method,
  //     queryParameters: requestOptions.queryParameters,
  //   );

  //   return ApiManager.instance.dio.fetch<dynamic>(newOptions);
  // }

  // Future<void> _forceLogout({String? message}) async {
  //   if (_isForceLoggingOut) return;
  //   _isForceLoggingOut = true;
  //   try {
  //     await AuthService.instance.signOut(isTokenExpired: true);
  //     if (Get.currentRoute != Routes.LOGIN) {
  //       var arguments = LoginArgument(
  //         onReady: () async {
  //           await Future.delayed(const Duration(milliseconds: 300));
  //           DialogService.instance
  //               .showInfoDialog(
  //                 title: "Sesi Berkahir",
  //                 content: "Sesi anda telah berakhir. Silakan masuk kembali",
  //               )
  //               .unawait;
  //         },
  //       );
  //       Get.offAllNamed(Routes.LOGIN, arguments: arguments).unawait;
  //     }
  //   } catch (e, s) {
  //     e.printError();
  //     s.printError();
  //   } finally {
  //     _isForceLoggingOut = false;
  //   }
  // }
}
