import "package:dio/dio.dart";
import "package:flutter_template/plugins/api/api_security.dart";
import "package:flutter_template/shared/services/api_service.dart";

extension AppDioExtension<T> on Future<Response<T>> {
  Future<Response<T>> copyWith({ApiSecurity? security}) {
    var currentSecutiry = ApiService.find.config?.security;
    ApiService.find.config?.security = security;
    return whenComplete(() {
      ApiService.find.config?.security = currentSecutiry;
    });
  }
}
