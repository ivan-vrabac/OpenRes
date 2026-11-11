import Flutter
import GameKit
import StoreKit
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let ok = super.application(application, didFinishLaunchingWithOptions: launchOptions)
    // the push token from Apple (Firebase messaging needs it; owner 2026-11-12)
    application.registerForRemoteNotifications()
    return ok
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    // Store proof for sign-in (owner 2026-11-11): the install's AppTransaction, signed by Apple.
    // The server checks the signature and that it is a Production install of our app.
    // Game Center (owner 2026-11-12): sign the player in to Game Center so the game shows there. No achievements yet.
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OpenResGameCenter") {
      let gc = FlutterMethodChannel(name: "openres/gamecenter", binaryMessenger: registrar.messenger())
      gc.setMethodCallHandler { call, result in
        guard call.method == "authenticate" else {
          result(FlutterMethodNotImplemented)
          return
        }
        var replied = false
        GKLocalPlayer.local.authenticateHandler = { viewController, _ in
          if let vc = viewController {
            // Game Center's own sign-in sheet, shown over the game
            DispatchQueue.main.async {
              let root = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }.first?.windows.first?.rootViewController
              root?.present(vc, animated: true)
            }
            return
          }
          if replied { return }
          replied = true
          let name = GKLocalPlayer.local.isAuthenticated ? GKLocalPlayer.local.displayName : nil
          DispatchQueue.main.async { result(name ?? "") }
        }
      }
    }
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
