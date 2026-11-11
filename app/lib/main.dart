import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/mock_guard.dart';
import 'branding.dart';
import 'models/player_provider.dart';
import 'screens/settings_screen.dart' show loadNumDecimalsPrefs, appThemeNotifier;
import 'screens/splash_screen.dart';
import 'services/notification_service.dart';
import 'services/screen_mode.dart';
import 'v3/company.dart';
import 'widgets/glass.dart';
import 'widgets/popups.dart';

/// Keeps the navigator (and every open page) when the company provider is put around it.
final _rootKey = GlobalKey();

final _navigator = GlobalKey<NavigatorState>();

/// A page that fails to build (owner 2026-10-31: never a blank page): says so, a tap starts over.
Widget _failedPage(FlutterErrorDetails details) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _navigator.currentState?.pushAndRemoveUntil(
          MaterialPageRoute<void>(builder: (_) => const SplashScreen()), (_) => false),
      child: const ColoredBox(
        color: Color(0xFF1E1E1E),
        child: Center(child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('Something went wrong here. Tap to reload.', textAlign: TextAlign.center,
              textDirection: TextDirection.ltr,
              style: TextStyle(color: Colors.white, fontSize: 14, decoration: TextDecoration.none)),
        )),
      ),
    );

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // no limit on how many pictures are kept (owner 2026-11-06), only on their memory: the cache's 100 MB cap
  // (0 would mean no cache, so "no limit" is a number it never reaches)
  PaintingBinding.instance.imageCache.maximumSize = 1 << 30;
  if (kReleaseMode) ErrorWidget.builder = _failedPage;
  await loadNumDecimalsPrefs();
  try {
    await NotificationService.init();
  } catch (_) {
    // notifications are never a reason for the game not to start
  }
  await UiLook.load();                        // glass or classic panels, top bar shown
  await ScreenMode.load();                    // full screen (Settings › Full screen)
  runApp(
    ChangeNotifierProvider(
      create: (_) => PlayerProvider(),
      child: const OpenResApp(),
    ),
  );
}

/// The black "Cheating Not Allowed" screen: it takes every touch, so nothing underneath can be used.
class _CheatingLock extends StatelessWidget {
  const _CheatingLock();
  @override
  Widget build(BuildContext context) => AbsorbPointer(child: ColoredBox(
        color: Colors.black,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.gps_off, color: Colors.redAccent, size: 64),
              const SizedBox(height: 16),
              const Text('Cheating Not Allowed', textDirection: TextDirection.ltr,
                  style: TextStyle(color: Colors.redAccent, fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const Text(
                'A GPS emulator or location spoofer has been detected.\n\n'
                'Turn it off and the game opens again.',
                textDirection: TextDirection.ltr, textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFFB0B0B0), fontSize: 13)),
            ]),
          ),
        ),
      ));
}

class OpenResApp extends StatelessWidget {
  const OpenResApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeData>(
      valueListenable: appThemeNotifier,
      builder: (_, theme, __) => MaterialApp(
        navigatorKey: _navigator,
        title: Branding.appTitle,
        debugShowCheckedModeBanner: false,
        theme: theme,
        home: const SplashScreen(),
        navigatorObservers: [ScreenModeObserver(), RootGuard((_) => const SplashScreen())],
        // The app draws edge to edge; keep every screen above Android's navigation bar (owner
        // 2026-10-25: chat and private messages from More had their input under it).
        builder: (ctx, child) => ValueListenableBuilder<Company?>(
          valueListenable: Company.active,
          builder: (_, co, body) => co == null ? body! : ChangeNotifierProvider<Company>.value(value: co, child: body!),
          child: KeyedSubtree(
            key: _rootKey,
            child: Listener(
              // full screen: a swipe from the edge brought a bar back; hide it again after the touch
              onPointerUp: (_) => ScreenMode.nudge(),
              child: AnimatedBuilder(
                animation: Listenable.merge([ScreenMode.changed, ScreenModeObserver.pages]),
                builder: (ctx, inner) {
                  // A hidden bar that a swipe shows for a moment floats over the app: its room is not
                  // taken from the layout, so nothing jumps (owner 2026-10-31).
                  final mq = MediaQuery.of(ctx);
                  if (!ScreenMode.hideStatus) ScreenMode.rememberTop(mq.viewPadding.top);
                  var data = mq.removePadding(removeTop: ScreenMode.hideStatus, removeBottom: ScreenMode.hideNav)
                      .removeViewPadding(removeTop: ScreenMode.hideStatus, removeBottom: ScreenMode.hideNav);
                  if (ScreenMode.hideStatus) {
                    // the bar is hidden, its room stays: titles and back arrows keep clear of the camera,
                    // the map still runs up behind it (owner 2026-11-03)
                    final top = ScreenMode.keptTop(mq.viewPadding.top);
                    data = data.copyWith(padding: data.padding.copyWith(top: top),
                        viewPadding: data.viewPadding.copyWith(top: top));
                  }
                  // iPad and other wide screens (owner 2026-11-11): the game stays a phone-width column in the middle,
                  // with a plain background on either side, so nothing is stretched and touches land where they show
                  return ColoredBox(
                    color: Colors.black,
                    child: Center(child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 560),
                      child: MediaQuery(
                        data: data,
                        child: ColoredBox(
                          color: Theme.of(ctx).colorScheme.surface,
                          // the game's tab bar sits over Android's navigation bar itself (its colour, see-through
                          // on the map); pages opened on top keep clear of it
                          child: SafeArea(top: false, left: false, right: false,
                              bottom: ScreenModeObserver.pages.value > 1, child: inner!),
                        ),
                      ),
                    )),
                  );
                },
                child: Stack(children: [
                  child ?? const SizedBox(),
                  // the cheating lock covers the whole app, the tutorial included (owner 2026-11-11)
                  Positioned.fill(child: ValueListenableBuilder<bool>(
                    valueListenable: MockGuard.detected,
                    builder: (_, on, __) => on ? const _CheatingLock() : const SizedBox.shrink(),
                  )),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
