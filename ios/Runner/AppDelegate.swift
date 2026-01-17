import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate {
  private let CHANNEL = "flavor.channel"

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    // Setup flavor method channel
    setupFlavorChannel()

    // Setup notification delegate
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func setupFlavorChannel() {
    guard let controller = window?.rootViewController as? FlutterViewController else {
      return
    }

    let flavorChannel = FlutterMethodChannel(
      name: CHANNEL,
      binaryMessenger: controller.binaryMessenger
    )

    flavorChannel.setMethodCallHandler { [weak self] (call, result) in
      if call.method == "getFlavor" {
        // Get FLAVOR from Info.plist (injected from xcconfig)
        let flavor = Bundle.main.object(forInfoDictionaryKey: "FLAVOR") as? String ?? "dev"
        result(flavor)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
