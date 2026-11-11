import Flutter
import StoreKit
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    // Store proof for sign-in (owner 2026-11-11): the install's AppTransaction, signed by Apple.
    // The server checks the signature and that it is a Production install of our app.
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OpenResStore") {
      let channel = FlutterMethodChannel(name: "openres/store", binaryMessenger: registrar.messenger())
      channel.setMethodCallHandler { call, result in
        guard call.method == "appTransaction" else {
          result(FlutterMethodNotImplemented)
          return
        }
        if #available(iOS 16.0, *) {
          Task {
            do {
              let verified = try await AppTransaction.shared
              // Flutter wants its replies on the main thread
              DispatchQueue.main.async { result(verified.jwsRepresentation) }
            } catch {
              DispatchQueue.main.async { result(nil) }
            }
          }
        } else {
          result(nil)
        }
      }
    }
  }
}
