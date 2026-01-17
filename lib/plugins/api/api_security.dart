// ignore_for_file: non_constant_identifier_names

import "package:fast_rsa/fast_rsa.dart";

/// Provides security configuration for API encryption.
///
/// This class manages private and public keys for encryption purposes
/// and supports hashing configurations.
class ApiSecurity {
  /// Private key used for encryption
  String? PRIVATE_KEY;

  /// Public key used for encryption
  String? PUBLIC_KEY;

  /// Hashing algorithm used for securing API data
  Hash? hash;

  /// Constructor for setting up security configurations
  ///
  /// **Parameters:**
  /// - `PRIVATE_KEY`: The private key for encryption (required)
  /// - `PUBLIC_KEY`: The public key for encryption (required)
  /// - `hash`: The hashing algorithm (optional)
  ///
  /// **Usage Example:**
  /// ```dart
  /// final security = ApiSecurity(
  ///   PRIVATE_KEY: "private_key_string",
  ///   PUBLIC_KEY: "public_key_string",
  ///   hash: Hash.SHA256,
  /// );
  /// ```
  ApiSecurity({this.PRIVATE_KEY, this.PUBLIC_KEY, this.hash});

  /// Retrieves the currently set hashing algorithm
  Hash? get getHash => hash;

  /// Sets the hashing algorithm
  ///
  /// **Parameters:**
  /// - `hash`: The new hashing algorithm to be used
  ///
  /// **Usage Example:**
  /// ```dart
  /// security.setHash = Hash.SHA512;
  /// ```
  set setHash(Hash hash) => this.hash = hash;

  String? get privateKey => PRIVATE_KEY;

  set privateKey(String? value) => PRIVATE_KEY = value;

  String? get publicKey => PUBLIC_KEY;

  set publicKey(String? value) => PUBLIC_KEY = value;

  Map<String, dynamic> toJson() {
    return {"private_key": privateKey, "public_key": publicKey};
  }
}
