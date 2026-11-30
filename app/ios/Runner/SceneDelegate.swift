import Flutter
import UIKit

class SceneDelegate: FlutterSceneDelegate {
  // The game draws behind the status bar and the Dynamic Island (owner 2026-11-11: no black strip at the top).
  // The Flutter view is laid out under the bars, and the screen behind them is black like the map's own colour.
  override func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
                      options connectionOptions: UIScene.ConnectionOptions) {
    super.scene(scene, willConnectTo: session, options: connectionOptions)
    if let vc = window?.rootViewController {
      vc.edgesForExtendedLayout = .all
      vc.extendedLayoutIncludesOpaqueBars = true
      vc.view.backgroundColor = .black
    }
  }
}
