import Flutter
import GameKit
import StoreKit
import UIKit
import UserNotifications
import FirebaseCore
import FirebaseMessaging

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  // Apple's push token, kept here (2026-11-15): the Firebase plugin is registered after the app's
  // "finished launching" event, so it never hooks in and never receives the token itself. The app
  // hands the token to Firebase once Firebase is started (from Dart, after sign-in).
  private var apnsToken: Data?
  private var apnsError: String?
  private var apnsHanded = false
  private var apnsChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let ok = super.application(application, didFinishLaunchingWithOptions: launchOptions)
    // notifications are shown while the game is open too (the plugins answer through this delegate)
    UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    // the push token from Apple (Firebase messaging needs it; owner 2026-11-12)
    application.registerForRemoteNotifications()
    return ok
  }

  override func application(_ application: UIApplication,
                            didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
    apnsToken = deviceToken
    apnsError = nil
    handTokenToFirebase()
    super.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
  }

  override func application(_ application: UIApplication,
                            didFailToRegisterForRemoteNotificationsWithError error: Error) {
    apnsError = error.localizedDescription
    super.application(application, didFailToRegisterForRemoteNotificationsWithError: error)
  }

  /// A push arrived (2026-11-15). The push only says "something new" (the game's text never passes through
  /// Apple or Google): Dart fetches the notification from the game's inbox and shows it, and the generic
  /// alert is taken away. Called in the foreground, and in the background while iOS lets the app run.
  override func application(_ application: UIApplication,
                            didReceiveRemoteNotification userInfo: [AnyHashable: Any],
                            fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
    guard let channel = apnsChannel else {
      completionHandler(.noData)                // no Flutter engine yet: the app fetches at its next start
      return
    }
    var answered = false
    let finish: (UIBackgroundFetchResult) -> Void = { value in
      if answered { return }
      answered = true
      completionHandler(value)
    }
    channel.invokeMethod("push", arguments: application.applicationState.rawValue) { _ in finish(.newData) }
    DispatchQueue.main.asyncAfter(deadline: .now() + 20) { finish(.noData) }   // iOS allows about 30 s
  }

  /// Takes away the generic "new notification" alerts that came by push; the game's own (local)
  /// notifications stay.
  private func clearPushAlerts() {
    // now and twice more: the generic alert can reach the phone a moment after the app was woken for it
    let center = UNUserNotificationCenter.current()
    for delay in [0.0, 2.0, 5.0] {
      DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
        center.getDeliveredNotifications { delivered in
          let ids = delivered.filter { $0.request.trigger is UNPushNotificationTrigger }.map { $0.request.identifier }
          if !ids.isEmpty { center.removeDeliveredNotifications(withIdentifiers: ids) }
        }
      }
    }
  }

  /// Gives Apple's token to Firebase when both exist. Safe to call again.
  private func handTokenToFirebase() {
    guard let token = apnsToken, FirebaseApp.app() != nil else { return }
    Messaging.messaging().apnsToken = token
    apnsHanded = true
  }

  private func apnsStatus() -> [String: Any] {
    let linked = true
    let started = FirebaseApp.app() != nil
    return ["token": apnsToken != nil, "error": apnsError ?? "", "firebaseLinked": linked,
            "firebaseStarted": started, "handed": apnsHanded]
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    // Push token hand-over (2026-11-15): Dart calls "sync" after Firebase has started.
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OpenResApns") {
      let apns = FlutterMethodChannel(name: "openres/apns", binaryMessenger: registrar.messenger())
      apnsChannel = apns
      apns.setMethodCallHandler { [weak self] call, result in
        guard let self = self else { result(nil); return }
        switch call.method {
        case "sync":
          self.handTokenToFirebase()
          if self.apnsToken == nil { UIApplication.shared.registerForRemoteNotifications() }
          result(self.apnsStatus())
        case "status":
          result(self.apnsStatus())
        case "clearPushAlerts":
          self.clearPushAlerts()
          result(nil)
        default:
          result(FlutterMethodNotImplemented)
        }
      }
    }
    // Store proof for sign-in (owner 2026-11-11): the install's AppTransaction, signed by Apple.
    // The server checks the signature and that it is a Production install of our app.
    // Game Center (owner 2026-11-12): sign the player in to Game Center so the game shows there; achievements are reported with the "report" call (2026-11-18).
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OpenResGameCenter") {
      let gc = FlutterMethodChannel(name: "openres/gamecenter", binaryMessenger: registrar.messenger())
      gc.setMethodCallHandler { call, result in
        if call.method == "report" {
          // achievements earned (the server's codes like "campus_1" are the Game Center ids); answers how many went in
          let ids = ((call.arguments as? [String: Any])?["ids"] as? [String]) ?? []
          guard GKLocalPlayer.local.isAuthenticated, !ids.isEmpty else { result(0); return }
          let list = ids.map { id -> GKAchievement in
            let a = GKAchievement(identifier: id)
            a.percentComplete = 100
            a.showsCompletionBanner = true
            return a
          }
          GKAchievement.report(list) { error in
            DispatchQueue.main.async { result(error == nil ? list.count : 0) }
          }
          return
        }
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
            // owner 2026-11-16: on an App Store install of 0.7.2 the kept record gave nothing, so the sign-in was
            // refused. Now a fresh record is asked from the App Store when the kept one fails, and the reason is
            // handed back (the app sends it to the server) instead of an empty answer.
            var jws: String? = nil
            var why = ""
            do {
              jws = try await AppTransaction.shared.jwsRepresentation
            } catch {
              why = "shared: \(error)"
            }
            if jws == nil || jws!.isEmpty {
              do {
                jws = try await AppTransaction.refresh().jwsRepresentation
              } catch {
                why += " | refresh: \(error)"
              }
            }
            let answer = jws ?? ""
            let reason = why
            // Flutter wants its replies on the main thread
            DispatchQueue.main.async {
              if answer.isEmpty {
                result(FlutterError(code: "no_app_transaction", message: reason, details: nil))
              } else {
                result(answer)
              }
            }
          }
        } else {
          result(FlutterError(code: "old_ios", message: "iOS below 16", details: nil))
        }
      }
    }
  }
}
