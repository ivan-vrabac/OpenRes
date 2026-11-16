import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/material.dart';
import 'services/ios_push.dart';
import 'widgets/loading_view.dart';
import 'package:provider/provider.dart';
import 'services/mock_guard.dart';
import 'widgets/picture_cache.dart';
import 'branding.dart';
import 'models/player_provider.dart';
import 'screens/settings_screen.dart' show loadNumDecimalsPrefs, appThemeNotifier;
import 'screens/login_screen.dart';
import 'screens/splash_screen.dart';
import 'services/notification_service.dart';
import 'services/screen_mode.dart';
import 'v3/company.dart';
import 'widgets/glass.dart';
import 'widgets/popups.dart';
import 'l10n/app_localizations.dart';
import 'l10n/app_language.dart';
import './l10n/l10n_ext.dart';
import 'l10n/app_global.dart';

/// Keeps the navigator (and every open page) when the company provider is put around it.
final _rootKey = GlobalKey();

final _navigator = appNavKey;

/// A page that fails to build (owner 2026-10-31: never a blank page): says so, a tap starts over.
Widget _failedPage(FlutterErrorDetails details) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _navigator.currentState?.pushAndRemoveUntil(
          MaterialPageRoute<void>(builder: (_) => const SplashScreen()), (_) => false),
      child: ColoredBox(
        color: const Color(0xFF1E1E1E),
        child: Center(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(tr.somethingWentWrongHereTapTo, textAlign: TextAlign.center,
              textDirection: TextDirection.ltr,
              style: const TextStyle(color: Colors.white, fontSize: 14, decoration: TextDecoration.none)),
        )),
      ),
    );

/// Preloads the game pictures again when the phone wakes up or Android trims memory (owner 2026-11-13).
class _PreloadObserver with WidgetsBindingObserver {
  // only a real return from the background reloads the pictures: the first start also reports "resumed",
  // and that reload covered the whole screen with the loading screen on top of the start (owner 2026-11-14)
  bool _wentToBackground = false;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // owner 2026-11-16: NO loading screen on a return any more (it showed even after half a second away). The
    // pictures are pinned for as long as the app lives, so a return shows the game at once; the loading screen is
    // for the start of the app only. On a return the pictures are only listed again, and one that is missing
    // (failed or stuck, rare) is decoded again quietly behind the game.
    if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden) {
      _wentToBackground = true;
    }
    if (state == AppLifecycleState.resumed && _wentToBackground) {
      _wentToBackground = false;
      _again();
      IosPush.resumed();                         // iPhone: the notifications that came while away
    }
  }

  @override
  void didHaveMemoryPressure() => _again();

  void _again({bool screen = false}) {
    final ctx = _navigator.currentContext;
    if (ctx == null) {
      if (screen) uncoverAfterBackground();
      return;
    }
    final check = rewarmGamePictures(ctx, screen: screen);
    if (screen) check.whenComplete(uncoverAfterBackground);
  }
}

DateTime? _sessionRefusedAt;

void main() async {
  sessionRefused = () {
    if (_sessionRefusedAt != null && DateTime.now().difference(_sessionRefusedAt!) < const Duration(seconds: 5)) return;
    _sessionRefusedAt = DateTime.now();
    appNavKey.currentState?.pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
  };
  WidgetsFlutterBinding.ensureInitialized();
  // Android: a push while the app is closed fetches the new notifications (owner 2026-11-14)
  // (2026-11-16: no Dart handler for Android pushes any more. It only started the game's engine in the background
  // and showed nothing; Android shows a push that carries its text, and the app's own service does the rest.)
  WidgetsBinding.instance.addObserver(_PreloadObserver());
  // no limit on how many pictures are kept (owner 2026-11-06), only on their memory: the cache's 100 MB cap
  // (0 would mean no cache, so "no limit" is a number it never reaches)
  PaintingBinding.instance.imageCache.maximumSize = 1 << 30;
  PaintingBinding.instance.imageCache.maximumSizeBytes = 200 << 20;   // owner 2026-11-13: 200 MB, the pinned pictures plus the map tiles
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
/// The loading screen shown while the pictures are loaded again (owner 2026-11-13): like the start-up screen.
class _PreloadingScreen extends StatelessWidget {
  const _PreloadingScreen();
  @override
  Widget build(BuildContext context) => const AbsorbPointer(child: LoadingView());
}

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
              Text(context.l10n.cheatingNotAllowed, textDirection: TextDirection.ltr,
                  style: const TextStyle(color: Colors.redAccent, fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text(
                tr.gpsEmulatorWarning,
                textDirection: TextDirection.ltr, textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFFB0B0B0), fontSize: 13)),
            ]),
          ),
        ),
      ));
}

class OpenResApp extends StatelessWidget {
  const OpenResApp({super.key});

  @override
  Widget build(BuildContext context) {
    // the language follows the Language setting (or the phone's language), the theme as before
    return ValueListenableBuilder<Locale?>(
      valueListenable: appLocale,
      builder: (_, locale, __) => ValueListenableBuilder<ThemeData>(
      valueListenable: appThemeNotifier,
      builder: (_, theme, __) => MaterialApp(
        locale: locale,
        navigatorKey: _navigator,
        title: Branding.appTitle,
        debugShowCheckedModeBanner: false,
        theme: theme,
        // translations (T1): English is the base; the device language is used when there is a translation
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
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
                  return MediaQuery(
                    data: data,
                    child: ColoredBox(
                      color: Theme.of(ctx).colorScheme.surface,
                      // the game's tab bar sits over Android's navigation bar itself (its colour, see-through
                      // on the map); pages opened on top keep clear of it
                      child: SafeArea(top: false, left: false, right: false,
                          bottom: ScreenModeObserver.pages.value > 1, child: inner!),
                    ),
                  );
                },
                child: Stack(children: [
                  child ?? const SizedBox(),
                  // the cheating lock covers the whole app, the tutorial included (owner 2026-11-11)
                  // the loading screen while the pictures are loaded again (owner 2026-11-13)
                  Positioned.fill(child: ValueListenableBuilder<bool>(
                    valueListenable: picturesLoading,
                    // it appears at once and fades out (owner 2026-11-15: it used to just vanish)
                    // always there, shown by its opacity: at once when it is needed, and a fade of half a second when
                    // it goes (the first version switched widgets and could look like it just vanished)
                    builder: (_, busy, __) => IgnorePointer(
                      ignoring: !busy,
                      child: AnimatedOpacity(
                        opacity: busy ? 1 : 0,
                        duration: busy ? Duration.zero : const Duration(milliseconds: 500),
                        curve: Curves.easeOut,
                        child: const _PreloadingScreen(),
                      ),
                    ),
                  )),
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
    ));
  }
}
