import "package:dio/dio.dart";

class DioErrorService {
  /// ## How To Use
  /// - DioErrorConverter.fromDioError(dioError, errorDictionary: errorDictionary, sourceMessageError: sourceMessageError);
  /// - dioError = error from dio
  /// - errorDictionary = error dictionary is used to convert error message from BE to error message that we want to show to user
  /// - sourceMessageError = source message error is used to get error message from BE
  ///
  /// ```dart
  /// DioErrorConverter.fromDioError(
  ///   dioError,
  ///   sourceMessageError: dioError.response?.data['message'] ?? '',
  ///   errorDictionary: {
  ///     'invalid pin validation!': 'Pin yang Anda masukkan salah',
  ///   },
  /// ),
  /// ```
  static String fromDioError(
    DioException dioError, {

    /// ^ Error dictionary is used to convert error message from BE to error message that we want to show to user
    Map<String, String> errorDictionary = const {},

    /// ^ Source message error is used to get error message from BE
    String? sourceMessageError = "",
  }) {
    String errorMessage = "";

    switch (dioError.type) {
      case DioExceptionType.cancel:
        errorMessage = "Maaf, permintaan ke server dibatalkan. Silakan coba lagi.";
      case DioExceptionType.connectionTimeout:
        errorMessage = "Tidak ada koneksi internet saat ini. Periksa pengaturan jaringan Anda.";
      case DioExceptionType.connectionError:
        errorMessage = "Tidak ada koneksi internet saat ini. Periksa pengaturan jaringan Anda.";
      case DioExceptionType.receiveTimeout:
        errorMessage = "Maaf, waktu untuk menerima data telah habis. Silakan coba lagi.";
      case DioExceptionType.sendTimeout:
        errorMessage =
            "Maaf, permintaan tidak dapat terkirim karena waktu yang diberikan telah berakhir. Silakan coba lagi.";
      case DioExceptionType.badResponse:
        errorMessage = handleStatusCode(dioError.response?.statusCode);
      case DioExceptionType.unknown:
        if ((dioError.message ?? "").contains("SocketException")) {
          errorMessage =
              "Mohon maaf, akses terblokir oleh sistem keamanan. Harap periksa koneksi internet Anda atau hubungi dukungan teknis. Terima kasih.";
          break;
        }
        errorMessage = "Maaf, terjadi kesalahan yang tidak terduga. Silakan coba lagi.";
      default:
        errorMessage = "Terjadi kesalahan pada sistem, silakan coba lagi.";
    }
    return errorMessage;
  }

  static String handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 0:
        return "Terjadi kesalahan pada sistem, silakan coba lagi.";
      case 1:
        return "Terjadi kesalahan pada sistem, silakan coba lagi";
      case 400:
        return "Maaf, permintaan tidak valid atau tidak dapat diproses. Silakan coba lagi.";

      case 401:
        return "Maaf, otentikasi gagal. Silakan coba lagi.";

      case 403:
        return "Anda tidak dapat mengakses halaman ini. Silakan ubah jaringan internet dan coba lagi.";

      case 404:
        return "Maaf, sumber yang Anda cari tidak ditemukan. Silakan coba lagi.";
      case 405:
        return 'Maaf, metode yang digunakan tidak diizinkan. Harap periksa header "Allow" untuk melihat metode HTTP yang diizinkan. Silakan coba lagi.';
      case 415:
        return "Maaf, jenis media yang diminta tidak didukung. Jenis konten atau nomor versi yang diminta tidak valid. Silakan coba lagi.";
      case 422:
        return "Maaf, validasi data gagal. Silakan coba lagi.";
      case 429:
        return "Maaf, terlalu banyak permintaan. Silakan coba lagi.";

      case 500:
        return "Maaf, terjadi kesalahan internal server. Silakan coba lagi.";

      case 503:
        return "Maaf, layanan tidak tersedia. Silakan coba lagi.";

      default:
        return "Maaf, terjadi kesalahan. Silakan coba lagi.";
    }
  }
}
