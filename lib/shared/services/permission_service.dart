import "package:flutter_template/shared/enums/permission_type.dart";
import "package:get/get.dart";
import "package:permission_handler/permission_handler.dart";

/// Service untuk mengelola semua permission di aplikasi
class PermissionService extends GetxService {
  PermissionService._internal();
  static final PermissionService instance = PermissionService._internal();

  /// Factory constructor untuk mengakses singleton instance
  factory PermissionService() => instance;

  /// Memeriksa apakah permission sudah diberikan
  Future<bool> isPermissionGranted(PermissionType type) async {
    final status = await type.permission.status;
    return status.isGranted;
  }

  /// Request single permission
  Future<PermissionStatus> requestPermission(PermissionType type) async {
    final status = await type.permission.request();
    return status;
  }

  /// Request multiple permissions sekaligus
  Future<Map<PermissionType, PermissionStatus>> requestMultiplePermissions(
    List<PermissionType> types,
  ) async {
    final permissions = types.map((type) => type.permission).toList();
    final statuses = await permissions.request();

    final result = <PermissionType, PermissionStatus>{};
    for (final type in types) {
      result[type] = statuses[type.permission] ?? PermissionStatus.denied;
    }

    return result;
  }

  /// Cek status permission
  Future<PermissionStatus> checkPermissionStatus(PermissionType type) async {
    return await type.permission.status;
  }

  /// Cek apakah permission permanently denied
  Future<bool> isPermanentlyDenied(PermissionType type) async {
    final status = await type.permission.status;
    return status.isPermanentlyDenied;
  }

  /// Buka app settings untuk user manually enable permission
  Future<bool> openAppSettings() async {
    return await openAppSettings();
  }

  /// Cek apakah semua permissions dalam list sudah granted
  Future<bool> areAllPermissionsGranted(List<PermissionType> types) async {
    for (final type in types) {
      final granted = await isPermissionGranted(type);
      if (!granted) return false;
    }
    return true;
  }

  /// Get status description untuk UI
  String getStatusDescription(PermissionStatus status) {
    switch (status) {
      case PermissionStatus.granted:
        return "Akses diberikan";
      case PermissionStatus.denied:
        return "Akses ditolak";
      case PermissionStatus.restricted:
        return "Akses dibatasi";
      case PermissionStatus.limited:
        return "Akses terbatas";
      case PermissionStatus.permanentlyDenied:
        return "Akses ditolak permanen";
      case PermissionStatus.provisional:
        return "Akses sementara";
    }
  }

  /// Check if should show rationale (Android)
  Future<bool> shouldShowRationale(PermissionType type) async {
    if (!GetPlatform.isAndroid) return false;
    final status = await type.permission.status;
    return status.isDenied && !status.isPermanentlyDenied;
  }
}
