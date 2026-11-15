import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../branding.dart';
import '../services/storage_service.dart';
import '../services/api_service.dart';
import '../services/app_attest.dart';
import '../services/ios_push.dart';
import '../services/game_center.dart';
import '../models/player_provider.dart';
import 'login_screen.dart';
import 'legal_screen.dart';
import 'game_screen.dart';
import '../widgets/picture_cache.dart';
import '../l10n/l10n_ext.dart';
import '../l10n/app_language.dart';

class SplashScreen extends StatefulWidget {
  /// openMore: the game opens on the More tab (used after a language change)
  const SplashScreen({super.key, this.openMore = false});
  final bool openMore;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  /// The server could not be reached: say so, with a button to try again, instead of spinning for ever.
  bool _offline = false;
  Future<void>? _picturesReady;   // the game's pictures, decoded and kept (widgets/picture_cache.dart)

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    if (mounted && _offline) setState(() => _offline = false);
    // all the game's pictures are decoded and kept from the start (owner 2026-11-13), not after the game opens
    if (mounted) _picturesReady = warmGamePictures(context);
    // the game's texts in the device language (T3/T4), loaded like the pictures; English when none
    await loadAppLanguage();
    // no server answer for the terms, and none accepted before: nothing can go on yet
    if (await Legal.load() == null && await Legal.accepted() == null) {
      if (mounted) setState(() => _offline = true);
      return;
    }
    // terms of use + privacy policy: accepted for this version, or the app closes (owner 2026-10-25)
    if (!mounted) return;
    if (!await Legal.ensure(context)) return;
    // Older installs stored only the player ID; they have no session and must sign in.
    final sid = await StorageService.getSid();
    if (sid == null || sid.isEmpty) {
      _go(const LoginScreen());
      return;
    }
    // the device key first: the server refuses a request without it once the company has one (owner 2026-11-14)
    await AppAttest.attestOnce(sid).timeout(const Duration(seconds: 10), onTimeout: () {});
    final player = await ApiService.getPlayerData(sid);
    if (player == null || !mounted) {
      _go(const LoginScreen());
      return;
    }
    context.read<PlayerProvider>().setPlayer(player, sid: sid);
    IosPush.start(sid);                                  // iPhone push (no-op on Android)
    GameCenter.signIn();                                 // iPhone: Game Center (no-op on Android)
    _go(GameScreen(openMore: widget.openMore));
  }

  // owner 2026-11-13: the first screen opens only when the game's pictures are in memory (no blank frames)
  Future<void> _go(Widget screen) async {
    // everything is loaded before the game opens, as long as it takes, with a bar that shows how far it is
    // (owner 2026-11-15: the 3 seconds of 2026-11-14 let the game open half loaded). A picture that does not
    // finish is skipped after 3 seconds by the loader; 45 seconds is only a last limit.
    await (_picturesReady ?? Future<void>.value()).timeout(const Duration(seconds: 45), onTimeout: () {});
    if (!mounted) return;
    // the loading screen stays over the game until the map has its data and its hexes are drawn
    if (screen is GameScreen) unawaited(holdUntilGameSettled());
    Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
        if (Branding.logoAsset.isNotEmpty) ...[
          Image.asset(Branding.logoAsset, height: 96),
          const SizedBox(height: 16),
        ],
        Text(Branding.appTitle, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        const SizedBox(height: 24),
        if (!_offline) ValueListenableBuilder<double>(
          valueListenable: picturesProgress,
          builder: (_, done, __) => Column(mainAxisSize: MainAxisSize.min, children: [
            SizedBox(width: 220, child: ClipRRect(borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(value: done <= 0 ? null : done, minHeight: 6))),
            const SizedBox(height: 8),
            Text('${(done * 100).round()}%', style: const TextStyle(fontSize: 13)),
          ]),
        )
        else ...[
          Text(context.l10n.couldNotReachTheServer, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 6),
          Text(context.l10n.checkYourInternetConnectionAndTry, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: Colors.white70)),
          const SizedBox(height: 16),
          FilledButton(onPressed: _init, child: Text(context.l10n.tryAgain)),
        ],
      ]))),
    );
  }
}
