import "package:flutter/material.dart";
import "package:flutter/services.dart";

/// Utilities to manage System UI (status bar and navigation bar)
/// in an edge-to-edge, content-aware way.
class SystemUiHelper {
  const SystemUiHelper._();

  /// Enables edge-to-edge mode and sets a safe, transparent default style.
  ///
  /// Call this once during app initialization (e.g., in main()).
  static Future<void> setupEdgeToEdge({bool enforceNavContrast = false}) async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarContrastEnforced: enforceNavContrast,
      ),
    );
  }

  /// Produces a [SystemUiOverlayStyle] whose icon brightness is derived from
  /// the perceived luminance of the background colors near the bars.
  ///
  /// - If [topBg] is light, status bar icons are dark; otherwise light.
  /// - If [bottomBg] is light, nav bar icons are dark; otherwise light.
  /// - Bars remain transparent by default to blend with underlying content.
  static SystemUiOverlayStyle styleFor({
    required Color topBg,
    required Color bottomBg,
    bool transparentBars = true,
    bool enforceNavContrast = false,
  }) {
    final bool topIsLight = topBg.computeLuminance() > 0.5;
    final bool bottomIsLight = bottomBg.computeLuminance() > 0.5;

    return SystemUiOverlayStyle(
      // Android status bar
      statusBarColor: transparentBars ? Colors.transparent : topBg,
      statusBarIconBrightness: topIsLight ? Brightness.dark : Brightness.light,
      // iOS status bar
      statusBarBrightness: topIsLight ? Brightness.light : Brightness.dark,

      // Android navigation bar
      systemNavigationBarColor: bottomBg,
      systemNavigationBarIconBrightness: bottomIsLight ? Brightness.dark : Brightness.light,
      systemNavigationBarDividerColor: bottomBg,
      systemNavigationBarContrastEnforced: enforceNavContrast,
    );
  }

  /// Wraps [child] in an [AnnotatedRegion] to apply the provided style.
  ///
  /// Useful to scope system UI style to specific areas such as a custom
  /// AppBar region or a BottomNavigationBar wrapper.
  static Widget annotated({
    required Color topBg,
    required Color bottomBg,
    required Widget child,
    bool transparentBars = true,
    bool enforceNavContrast = false,
  }) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: styleFor(
        topBg: topBg,
        bottomBg: bottomBg,
        transparentBars: transparentBars,
        enforceNavContrast: enforceNavContrast,
      ),
      child: child,
    );
  }
}
