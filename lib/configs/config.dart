import "dart:convert";

import "package:flutter/services.dart";

/// App configuration loaded from assets/json/config.json
///
/// Usage:
/// ```dart
/// // Initialize once at app startup (in main.dart)
/// await Config.initialize();
///
/// // Access brand values anywhere
/// Text(Config.name);  // "Recolite"
/// Text("${Config.name} Care");  // "Recolite Care"
/// Text("Member ${Config.name}+");  // "Member Recolite+"
/// ```
class Config {
  Config._();

  static String _name = "flutter_template";

  /// App brand name (e.g., "Recolite")
  static String get name => _name;

  /// Initialize config from JSON asset
  /// Must be called before runApp() in main.dart
  static Future<void> initialize() async {
    try {
      final String jsonString = await rootBundle.loadString("assets/json/config.json");
      final Map<String, dynamic> json = jsonDecode(jsonString);

      _name = json["name"] as String? ?? "App";
    } catch (e) {
      // Fallback values if JSON loading fails
      _name = "App";
    }
  }
}
