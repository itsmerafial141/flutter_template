import "package:dio/dio.dart";
import "package:dluang/plugins/api/api_manager.dart";
import "package:dluang/plugins/api/api_security.dart";

extension AppDioExtension<T> on Future<Response<T>> {
  Future<Response<T>> copyWith({ApiSecurity? security}) {
    var currentSecutiry = ApiManager.instance.config?.security;
    ApiManager.instance.config?.security = security;
    return whenComplete(() {
      ApiManager.instance.config?.security = currentSecutiry;
    });
  }
}
