// ignore_for_file: constant_identifier_names

import "package:flutter/cupertino.dart";
import "package:flutter_template/configs/colors/app_color.dart";
import "package:permission_handler/permission_handler.dart";

/// Enum untuk tipe-tipe permission yang tersedia di aplikasi
enum PermissionType { CAMERA, LOCATION, NOTIFICATION, STORAGE, MICROPHONE, PHOTOS }

/// Extension untuk PermissionType agar mudah digunakan
extension PermissionTypeExtension on PermissionType {
  /// Mendapatkan Permission dari permission_handler berdasarkan tipe
  Permission get permission {
    switch (this) {
      case PermissionType.CAMERA:
        return Permission.camera;
      case PermissionType.LOCATION:
        // Use locationWhenInUse for iOS compatibility
        return Permission.locationWhenInUse;
      case PermissionType.NOTIFICATION:
        return Permission.notification;
      case PermissionType.STORAGE:
        return Permission.storage;
      case PermissionType.MICROPHONE:
        return Permission.microphone;
      case PermissionType.PHOTOS:
        return Permission.photos;
    }
  }

  /// Mendapatkan icon untuk setiap permission
  IconData get icon {
    switch (this) {
      case PermissionType.CAMERA:
        return CupertinoIcons.camera_fill;
      case PermissionType.LOCATION:
        return CupertinoIcons.location_fill;
      case PermissionType.NOTIFICATION:
        return CupertinoIcons.bell_fill;
      case PermissionType.STORAGE:
        return CupertinoIcons.folder_fill;
      case PermissionType.MICROPHONE:
        return CupertinoIcons.mic_fill;
      case PermissionType.PHOTOS:
        return CupertinoIcons.photo_fill;
    }
  }

  /// Mendapatkan title untuk setiap permission
  String get title {
    switch (this) {
      case PermissionType.CAMERA:
        return "Akses Kamera";
      case PermissionType.LOCATION:
        return "Akses Lokasi";
      case PermissionType.NOTIFICATION:
        return "Akses Notifikasi";
      case PermissionType.STORAGE:
        return "Akses Penyimpanan";
      case PermissionType.MICROPHONE:
        return "Akses Mikrofon";
      case PermissionType.PHOTOS:
        return "Akses Foto";
    }
  }

  /// Mendapatkan description untuk setiap permission
  String get description {
    switch (this) {
      case PermissionType.CAMERA:
        return "Kami memerlukan akses kamera untuk mengambil foto produk, memindai barcode, dan fitur visual lainnya dalam aplikasi.";
      case PermissionType.LOCATION:
        return "Akses lokasi digunakan untuk menampilkan apotek terdekat, estimasi pengiriman yang akurat, dan layanan berbasis lokasi lainnya.";
      case PermissionType.NOTIFICATION:
        return "Izinkan notifikasi untuk mendapatkan update status pesanan, promo terbaru, dan informasi penting lainnya secara real-time.";
      case PermissionType.STORAGE:
        return "Akses penyimpanan diperlukan untuk menyimpan gambar, dokumen resep, dan data penting lainnya di perangkat Anda.";
      case PermissionType.MICROPHONE:
        return "Mikrofon digunakan untuk fitur konsultasi suara dengan apoteker dan layanan customer service berbasis audio.";
      case PermissionType.PHOTOS:
        return "Akses foto diperlukan untuk mengunggah resep dokter, bukti pembayaran, dan gambar produk dari galeri Anda.";
    }
  }

  /// Mendapatkan gradient colors untuk setiap permission
  List<Color> get gradient {
    switch (this) {
      case PermissionType.CAMERA:
        return [AppColor.primaryLight, AppColor.primary];
      case PermissionType.LOCATION:
        return [AppColor.infoLight, AppColor.info];
      case PermissionType.NOTIFICATION:
        return [AppColor.warningLight, AppColor.warning];
      case PermissionType.STORAGE:
        return [AppColor.successLight, AppColor.success];
      case PermissionType.MICROPHONE:
        return [const Color(0xFFE1BEE7), const Color(0xFF9C27B0)];
      case PermissionType.PHOTOS:
        return [const Color(0xFFFFCCBC), const Color(0xFFFF5722)];
    }
  }

  /// Mendapatkan accent color untuk setiap permission
  Color get accentColor {
    switch (this) {
      case PermissionType.CAMERA:
        return AppColor.primary;
      case PermissionType.LOCATION:
        return AppColor.info;
      case PermissionType.NOTIFICATION:
        return AppColor.warning;
      case PermissionType.STORAGE:
        return AppColor.success;
      case PermissionType.MICROPHONE:
        return const Color(0xFF9C27B0);
      case PermissionType.PHOTOS:
        return const Color(0xFFFF5722);
    }
  }

  /// Mendapatkan button text untuk setiap permission
  String get buttonText {
    return "Izinkan Akses";
  }

  /// Mendapatkan skip button text
  String get skipButtonText {
    return "Lewati";
  }
}
