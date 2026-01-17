import "package:flutter_template/configs/config.dart";
import "package:get/get.dart";

class TransalateModel {
  final String en;
  final String id;

  const TransalateModel({required this.en, required this.id});
}

/// Centralized GetX-based localization.
/// Add new keys here and provide both `en_US` and `id` translations.
class AppTranslations extends Translations {
  static final List<TransalateModel> _entries = [
    // Onboarding screens
    const TransalateModel(en: "Start", id: "Mulai Sekarang"),
    const TransalateModel(en: "Next", id: "Lanjut"),
    const TransalateModel(en: "Go to home", id: "Masuk ke beranda"),
    const TransalateModel(en: "Skip", id: "Lewati"),
    TransalateModel(en: "${Config.name} Care", id: "${Config.name} Care"),
    const TransalateModel(en: "Simple health shopping", id: "Belanja kesehatan simpel"),
    const TransalateModel(
      en: "Discover pharmacy products and healthy lifestyle essentials with a complete catalogue.",
      id: "Temukan produk farmasi dan kebutuhan gaya hidup sehat dengan katalog lengkap.",
    ),
    const TransalateModel(en: "Fast & secure delivery", id: "Pengiriman cepat & aman"),
    const TransalateModel(
      en: "Your orders are professionally packed and shipped with trusted partners.",
      id: "Pesanan Anda dikemas profesional dan dikirim dengan armada terpercaya.",
    ),
    const TransalateModel(en: "Personal consultation service", id: "Layanan konsultasi pribadi"),
    const TransalateModel(
      en: "Get direct pharmacy support from experts whenever you need it.",
      id: "Dapatkan dukungan farmasi langsung dari ahlinya kapan pun dibutuhkan.",
    ),
    // Splash screen
    const TransalateModel(en: "Pharmacy & Lifestyle", id: "Farmasi & Lifestyle"),
    const TransalateModel(
      en: "Trusted health shopping solution in your hand",
      id: "Solusi belanja kesehatan terpercaya\ndalam genggaman Anda",
    ),
    const TransalateModel(
      en: "Preparing the best experience for you",
      id: "Menyiapkan pengalaman terbaik untuk Anda",
    ),
    // Login screen
    const TransalateModel(en: "Welcome back", id: "Selamat datang kembali"),
    const TransalateModel(
      en: "Sign in to continue your healthy journey",
      id: "Masuk untuk melanjutkan perjalanan sehat Anda",
    ),
    const TransalateModel(en: "Email address", id: "Alamat email"),
    TransalateModel(
      en: "example@${Config.name.toLowerCase()}.app",
      id: "contoh@${Config.name.toLowerCase()}.app",
    ),
    const TransalateModel(en: "Password", id: "Kata sandi"),
    const TransalateModel(
      en: "Minimum 8 characters with combination",
      id: "Minimal 8 karakter kombinasi",
    ),
    const TransalateModel(en: "Remember me", id: "Ingat saya"),
    const TransalateModel(en: "Forgot password?", id: "Lupa kata sandi?"),
    const TransalateModel(en: "Sign in", id: "Masuk"),
    const TransalateModel(en: "Sign in with Google", id: "Masuk dengan Google"),
    const TransalateModel(en: "or sign in with", id: "atau masuk dengan"),
    const TransalateModel(en: "Don't have an account?", id: "Belum punya akun?"),
    const TransalateModel(en: "Register now", id: "Daftar sekarang"),
    const TransalateModel(en: "Email is required", id: "Email wajib diisi"),
    const TransalateModel(en: "Invalid email format", id: "Format email tidak valid"),
    const TransalateModel(en: "Password is required", id: "Kata sandi wajib diisi"),
    const TransalateModel(
      en: "Password must be at least 8 characters",
      id: "Kata sandi minimal 8 karakter",
    ),
    const TransalateModel(
      en: "Use a mix of uppercase, lowercase, numbers, and symbols",
      id: "Kombinasikan huruf besar, kecil, angka, dan simbol",
    ),
    const TransalateModel(en: "Email is not registered", id: "Email belum terdaftar"),
    const TransalateModel(
      en: "An error occurred during login",
      id: "Terjadi kesalahan saat proses login",
    ),
    const TransalateModel(en: "Resend", id: "Kirim ulang"),
    const TransalateModel(en: "Verification email sent", id: "Email verifikasi telah dikirim"),
    const TransalateModel(en: "Login successful", id: "Login berhasil"),
    const TransalateModel(
      en: "Unable to sign in with Google",
      id: "Tidak dapat masuk menggunakan Google",
    ),
    const TransalateModel(en: "Coming soon", id: "Fitur segera hadir"),
    const TransalateModel(en: "Account not found", id: "Akun tidak ditemukan"),
    const TransalateModel(en: "Incorrect email or password", id: "Email atau kata sandi salah"),
    const TransalateModel(en: "Email not verified", id: "Email belum terverifikasi"),
    // Forgot password screen
    const TransalateModel(en: "Forgot password", id: "Lupa kata sandi"),
    const TransalateModel(en: "Reset your password", id: "Atur ulang kata sandi Anda"),
    const TransalateModel(
      en: "We will send a reset link or OTP to the registered email",
      id: "Kami akan mengirim tautan atau kode OTP reset ke email terdaftar",
    ),
    const TransalateModel(en: "Send reset link", id: "Kirim tautan reset"),
    const TransalateModel(en: "Verify code", id: "Verifikasi kode"),
    const TransalateModel(en: "Enter OTP", id: "Masukkan kode OTP"),
    const TransalateModel(en: "Code has been sent to", id: "Kode telah dikirim ke"),
    const TransalateModel(en: "Code valid until @time", id: "Kode berlaku hingga @time"),
    const TransalateModel(en: "Code has expired", id: "Kode sudah kadaluarsa"),
    const TransalateModel(en: "Resend", id: "Kirim ulang"),
    const TransalateModel(en: "Resend in @time", id: "Kirim ulang dalam @time"),
    const TransalateModel(en: "OTP code", id: "Kode OTP"),
    const TransalateModel(en: "Enter the 4-digit code", id: "Masukkan 4 digit kode"),
    const TransalateModel(en: "OTP verified", id: "Kode OTP terverifikasi"),
    const TransalateModel(en: "New OTP has been sent", id: "Kode OTP baru telah dikirim"),
    const TransalateModel(en: "Use another email", id: "Gunakan email lain"),
    const TransalateModel(
      en: "Enter the 4-digit code we sent to activate your account",
      id: "Masukkan kode 4 digit yang kami kirim untuk aktivasi akun",
    ),
    const TransalateModel(
      en: "Enter the 4-digit code to continue the password reset process",
      id: "Masukkan kode 4 digit untuk melanjutkan proses reset kata sandi",
    ),
    const TransalateModel(en: "Account verified successfully", id: "Akun berhasil diverifikasi"),
    const TransalateModel(en: "New password", id: "Kata sandi baru"),
    const TransalateModel(en: "Repeat new password", id: "Ulangi kata sandi baru"),
    const TransalateModel(en: "Set a new password", id: "Atur kata sandi baru"),
    const TransalateModel(en: "Save password", id: "Simpan kata sandi"),
    const TransalateModel(en: "Create a strong password", id: "Buat kata sandi yang kuat"),
    const TransalateModel(
      en: "Use a mix of letters, numbers, and symbols to keep your account secure",
      id: "Gunakan kombinasi huruf, angka, dan simbol untuk keamanan akun Anda",
    ),
    const TransalateModel(
      en: "Reset link has been sent to your email",
      id: "Link reset telah dikirim ke email Anda",
    ),
    const TransalateModel(
      en: "Password updated successfully",
      id: "Kata sandi berhasil diperbarui",
    ),
    const TransalateModel(
      en: "An error occurred during reset",
      id: "Terjadi kesalahan saat proses reset",
    ),
    const TransalateModel(en: "OTP code is required", id: "Kode OTP wajib diisi"),
    const TransalateModel(en: "OTP code must be 4 digits", id: "Kode OTP harus 4 digit"),
    const TransalateModel(
      en: "Password confirmation is required",
      id: "Konfirmasi kata sandi wajib diisi",
    ),
    const TransalateModel(
      en: "Password confirmation does not match",
      id: "Konfirmasi kata sandi tidak cocok",
    ),
    const TransalateModel(en: "OTP not found", id: "Kode tidak ditemukan"),
    const TransalateModel(en: "OTP has expired", id: "Kode kadaluarsa"),
    const TransalateModel(en: "OTP is invalid", id: "Kode tidak valid"),
    const TransalateModel(en: "Email not found", id: "Email tidak ditemukan"),
    // Register screen
    TransalateModel(en: "Welcome to\n${Config.name}", id: "Selamat datang\ndi ${Config.name}"),
    const TransalateModel(en: "Create a new account", id: "Buat akun baru"),
    TransalateModel(
      en: "Enjoy easy access to ${Config.name} services with your personal account",
      id: "Nikmati kemudahan akses layanan ${Config.name} dengan akun pribadi Anda",
    ),
    const TransalateModel(en: "Full name", id: "Nama lengkap"),
    const TransalateModel(en: "Example: John Doe", id: "Contoh: Andi Wijaya"),
    const TransalateModel(en: "Phone number (optional)", id: "Nomor telepon (opsional)"),
    const TransalateModel(en: "Register now", id: "Daftar sekarang"),
    const TransalateModel(en: "Already have an account?", id: "Sudah punya akun?"),
    const TransalateModel(en: "Sign in here", id: "Masuk di sini"),
    const TransalateModel(en: "Full name is required", id: "Nama lengkap wajib diisi"),
    const TransalateModel(
      en: "Full name must be at least 3 characters",
      id: "Nama lengkap minimal 3 karakter",
    ),
    const TransalateModel(
      en: "Registration encountered an error",
      id: "Terjadi kesalahan saat proses registrasi",
    ),
    const TransalateModel(
      en: "Registration OTP has been sent to your email",
      id: "Kode OTP telah dikirim ke email Anda",
    ),
    // Notification screen
    const TransalateModel(en: "Notifications", id: "Notifikasi"),
    const TransalateModel(en: "Mark all as read", id: "Tandai semua dibaca"),
    const TransalateModel(en: "All notifications read", id: "Semua notifikasi telah dibaca"),
    const TransalateModel(en: "@count unread notifications", id: "@count notifikasi belum dibaca"),
    const TransalateModel(en: "No notifications", id: "Tidak ada notifikasi"),
    const TransalateModel(
      en: "You don't have any notifications yet",
      id: "Anda belum memiliki notifikasi",
    ),
    const TransalateModel(en: "Back to home", id: "Kembali ke beranda"),
    const TransalateModel(en: "Error loading notifications", id: "Gagal memuat notifikasi"),
    const TransalateModel(
      en: "An unexpected error occurred",
      id: "Terjadi kesalahan tidak terduga",
    ),
    const TransalateModel(en: "Try again", id: "Coba lagi"),
    const TransalateModel(en: "Just now", id: "Baru saja"),
  ];

  @override
  Map<String, Map<String, String>> get keys {
    final en = <String, String>{};
    final id = <String, String>{};
    for (final e in _entries) {
      en[e.id] = e.en;
      id[e.id] = e.id;
    }
    return {"en_US": en, "id": id};
  }
}
