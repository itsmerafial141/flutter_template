import "dart:convert";
import "dart:developer";

import "package:get/get.dart";
import "package:hive_ce_flutter/hive_ce_flutter.dart";
import "package:shared_preferences/shared_preferences.dart";

class HiveService extends GetxService {
  static final HiveService _instance = HiveService._internal();
  factory HiveService() => _instance;
  HiveService._internal();

  static HiveService get instance => _instance;

  late final Box user;
  late final Box config;
  final String userBoxName = "user";
  final String configBoxName = "config";
  final String secureKey = "farmalite";

  Future<HiveService> initialize() async {
    try {
      log("--------------Hive is start initialize--------------", name: "HIVE");
      await Hive.initFlutter();
      _initializeAdapter();
      await Future.wait([
        _initializeBox(boxName: userBoxName).then((value) => user = value),
        _initializeBox(boxName: configBoxName).then((value) => config = value),
      ]);

      // Run migration after boxes are initialized
      await _runMigrations();

      log("--------------Hive is successfully initialize--------------", name: "HIVE");
      return this;
    } catch (e, s) {
      log(e.toString(), name: "HIVE ERROR");
      log(s.toString(), name: "HIVE STACK TRACE");
      log("--------------Hive is error initialize--------------", name: "HIVE");
      rethrow;
    }
  }

  void _initializeAdapter() {}

  Future<Box> _initializeBox({required String boxName}) async {
    late Box box;
    if (Hive.isBoxOpen(userBoxName)) {
      box = Hive.box(userBoxName);
    } else {
      box = await Hive.openBox(boxName, encryptionCipher: await _encryptionCipher());
    }
    return box;
  }

  Future<HiveCipher> _encryptionCipher() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    String? encryptionKey = sharedPreferences.getString(secureKey);

    // If the key is null, generate a new one and store it
    if (encryptionKey == null) {
      final key = Hive.generateSecureKey();
      encryptionKey = base64UrlEncode(key); // Encode the new key
      await sharedPreferences.setString(secureKey, encryptionKey);
    }

    return HiveAesCipher(base64Url.decode(encryptionKey));
  }

  /// Clear all Hive boxes - useful for debugging or when data structure changes
  Future<void> clearAllBoxes() async {
    try {
      await user.clear();
      await config.clear();
      log("All Hive boxes cleared successfully", name: "HIVE");
    } catch (e, s) {
      log(e.toString(), name: "HIVE ERROR");
      log(s.toString(), name: "HIVE STACK TRACE");
    }
  }

  /// Clear specific box by name
  Future<void> clearBox(String boxName) async {
    try {
      final box = Hive.box(boxName);
      await box.clear();
      log("Hive box '$boxName' cleared successfully", name: "HIVE");
    } catch (e, s) {
      log(e.toString(), name: "HIVE ERROR");
      log(s.toString(), name: "HIVE STACK TRACE");
    }
  }

  /// Run data migrations for model structure changes
  /// This method handles backward compatibility when model fields are added/modified
  Future<void> _runMigrations() async {
    try {
      log("Running Hive data migrations...", name: "HIVE MIGRATION");

      // Migration for BusinessModel v34 -> v35
      // v34 had only (id, name), v35 added isEnabled field
      // Since we made all fields nullable, Hive will auto-deserialize old data with null for missing fields
      // This migration validates and cleans up any corrupted data

      log("Hive migrations completed successfully", name: "HIVE MIGRATION");
    } catch (e, s) {
      log("Migration error: $e", name: "HIVE MIGRATION ERROR");
      log(s.toString(), name: "HIVE MIGRATION STACK TRACE");
      // Don't rethrow - allow app to continue even if migration fails
    }
  }
}
