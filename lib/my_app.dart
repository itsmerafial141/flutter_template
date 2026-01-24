import "package:flutter/cupertino.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_localizations/flutter_localizations.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_template/app/modules/splash/bindings/splash_binding.dart";
import "package:flutter_template/app/routes/app_pages.dart";
import "package:flutter_template/configs/config.dart";
import "package:flutter_template/configs/themes/app_theme.dart";
import "package:flutter_template/configs/themes/theme_manager.dart";
import "package:flutter_template/shared/enums/flavors.dart";
import "package:flutter_template/shared/services/flavor_servce.dart";
import "package:flutter_template/shared/translations/app_translations.dart";
import "package:get/get.dart";

class MyApp extends StatefulWidget {
  final Locale? initialLocale;
  const MyApp({super.key, this.initialLocale});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    ThemeService.find.addListener(_themeListener);
  }

  @override
  void dispose() {
    super.dispose();
    ThemeService.find.removeListener(_themeListener);
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangePlatformBrightness() {
    super.didChangePlatformBrightness();
    // Force rebuild when system brightness changes
    if (ThemeService.find.themeMode == ThemeMode.system) {
      _themeListener();
    }
  }

  void _themeListener() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: _getDesignSize(),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => _buildMaterialApp(),
    );
  }

  Size _getDesignSize() {
    return switch (defaultTargetPlatform) {
      // TargetPlatform.macOS => const Size(1920, 1080),
      _ => const Size(375, 812),
    };
  }

  Widget _buildMaterialApp() {
    return GetMaterialApp(
      title: Config.name,
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: widget.initialLocale ?? const Locale("en", "US"),
      fallbackLocale: const Locale("en", "US"),
      supportedLocales: const [Locale("en", "US"), Locale("id")],
      initialRoute: Routes.SPLASH,
      initialBinding: SplashBinding(),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeService.find.themeMode,
      defaultTransition: Transition.native,
      getPages: AppPages.routes,
      localizationsDelegates: _getLocalizationsDelegates(),
      builder: _builder,
    );
  }

  Widget _builder(context, child) {
    final widgetChild = SafeArea(top: false, child: child);

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1)),
      child: _buildFlavoredApp(widgetChild),
    );
  }

  Widget _buildFlavoredApp(Widget child) {
    return switch (FlavorService.find.value) {
      Flavor.DEV => _buildBanner("Dev", Colors.yellow[700]!, child),
      Flavor.STAGING => _buildBanner("Staging", Colors.green[700]!, child),
      _ => child,
    };
  }

  Widget _buildBanner(String message, Color color, Widget child) {
    return Banner(message: message, color: color, location: BannerLocation.topEnd, child: child);
  }

  List<LocalizationsDelegate<dynamic>> _getLocalizationsDelegates() {
    return const [
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
      DefaultCupertinoLocalizations.delegate,
    ];
  }
}
