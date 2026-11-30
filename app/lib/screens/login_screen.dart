import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../branding.dart';
import '../services/api_service.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import '../services/apple_auth.dart';
import '../services/app_attest.dart';
import '../services/ios_push.dart';
import '../services/game_center.dart';
import '../services/google_auth.dart';
import '../services/play_games.dart';
import '../services/storage_service.dart';
import '../models/player.dart';
import '../models/player_provider.dart';
import 'game_screen.dart';

import '../app_colors.dart';
import '../widgets/top_banner.dart';
import '../widgets/popups.dart';
import '../l10n/l10n_ext.dart';
import '../l10n/language_sheet.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _ctrl = TextEditingController();
  final _pwCtrl = TextEditingController();
  int _titleTaps = 0;
  bool _form = false;                        // the log in form instead of the Google button
  bool _loading = false;
  String? _busyWith;                         // 'apple' or 'google': the button that shows the spinner
  bool _showPw = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    if (PlayGames.enabled) _playGames();
  }

  /// Signed in to Play Games and not signed out here: straight in, no tap. Anything else leaves the
  /// normal screen.
  Future<void> _playGames({bool ask = false}) async {
    if ((!ask && await StorageService.getSignedOut()) || !mounted) return;
    setState(() { _loading = true; _error = null; });
    final token = await PlayGames.idToken(ask: ask).timeout(const Duration(minutes: 2), onTimeout: () => null);
    if (!mounted) return;
    if (token == null || _form) {
      setState(() {
        _loading = false;
        if (ask) _error = context.l10n.playGamesFailed;
      });
      return;
    }
    await _withToken(token);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _pwCtrl.dispose();
    super.dispose();
  }

  static final _validName = RegExp(r'^[a-zA-Z0-9 .,\[\]()\-]+$');

  Future<void> _submit() async {
    final name = _ctrl.text.trim();
    if (name.isEmpty) {
      setState(() => _error = context.l10n.enterCompanyName);
      return;
    }
    if (name.length > 20) {
      setState(() => _error = context.l10n.nameMustBe20CharactersOr);
      return;
    }
    if (!_validName.hasMatch(name)) {
      setState(() => _error = context.l10n.onlyLettersAllowed);
      return;
    }
    final password = _pwCtrl.text;
    if (password.isEmpty) {
      setState(() => _error = context.l10n.enterPassword);
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final res = await ApiService.signIn(name, password);
      if (res.error != null) {
        setState(() {
          _error = res.error;
          _loading = false;
        });
        return;
      }

      await _enter(res.hid!, res.sid!, deletionCancelled: res.deletionCancelled);
    } catch (e) {
      setState(() {
        _error = context.l10n.errorWith('$e');
        _loading = false;
      });
    }
  }

  /// Signed in (password or Google): remember the session and open the game.
  Future<void> _enter(String hid, String sid, {bool deletionCancelled = false}) async {
    await StorageService.saveSession(hid, sid);
    await StorageService.saveSignedOut(false);
    IosPush.start(sid);                                  // iPhone push (no-op on Android)
    GameCenter.signIn();                                 // iPhone: Game Center (no-op on Android)
    // the device key before the first game request; a step that does not answer does not hold the sign-in (owner 2026-11-14)
    await AppAttest.attestOnce(sid).timeout(const Duration(seconds: 10), onTimeout: () {});
    // the spinner stays while the company data is fetched again: a refused or failed request is tried again
    Player? player;
    for (var attempt = 0; attempt < 5 && player == null; attempt++) {
      player = await ApiService.getPlayerData(sid);
      if (player == null) await Future<void>.delayed(const Duration(seconds: 1));
      if (!mounted) return;
    }
    if (player == null) {
      setState(() { _loading = false; _error = context.l10n.couldNotReachTheServer; });
      return;
    }
    if (!mounted) return;
    context.read<PlayerProvider>().setPlayer(player, sid: sid);
    if (deletionCancelled) {
      AppNotify.show(context, context.l10n.welcomeBackTheDeletionOfYour);
    }
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const GameScreen()));
  }

  /// Sign in with Google (owner 2026-10-25: the only way). A Google account we don't know yet
  /// names a new company.
  Future<void> _google() async {
    setState(() { _loading = true; _busyWith = 'google'; _error = null; });
    try {
      // left Google's account picker for another app, its answer never comes
      final token = await GoogleAuth.idToken(pick: true).timeout(const Duration(minutes: 2));
      if (token == null) {
        setState(() => _loading = false);
        return;
      }
      await _withToken(token);
    } on TimeoutException {
      if (mounted) setState(() => _loading = false);
    } catch (e) {
      setState(() { _error = GoogleAuth.errorText(e); _loading = false; });
    }
  }

  /// Sign in with Apple (iPhone and iPad): the same flow as Google; a new Apple account names its company.
  Future<void> _apple() async {
    setState(() { _loading = true; _busyWith = 'apple'; _error = null; });
    try {
      final token = await AppleAuth.idToken();
      if (token == null) {
        setState(() => _loading = false);
        return;
      }
      var r = await AppleAuth.signIn(token);
      while (r.code == 'need_name' || r.code == 'name_taken' || r.code == 'invalid_name' || r.code == 'rate_limited') {
        if (!mounted) return;
        final name = await _chooseName(r.code == 'need_name' ? null : r.message);
        if (name == null) {
          setState(() => _loading = false);
          return;
        }
        r = await AppleAuth.signIn(token, name: name);
      }
      if (!r.ok) {
        setState(() { _error = r.message; _loading = false; });
        return;
      }
      if (r.data['created'] == true && mounted) AppNotify.show(context, context.l10n.welcomeName('${r.data['name']}'));
      await _enter(r.data['hID'] as String, r.data['sid'] as String);
    } catch (e) {
      setState(() { _error = AppleAuth.errorText(e); _loading = false; });
    }
  }

  /// A Google ID token (from the button or Play Games) into a company.
  Future<void> _withToken(String token) async {
    try {
      var r = await GoogleAuth.signIn(token);
      while (r.code == 'need_name' || r.code == 'name_taken' || r.code == 'invalid_name' || r.code == 'rate_limited') {
        if (!mounted) return;
        final name = await _chooseName(r.code == 'need_name' ? null : r.message);
        if (name == null) {
          setState(() => _loading = false);
          return;
        }
        r = await GoogleAuth.signIn(token, name: name);
      }
      if (!r.ok) {
        setState(() { _error = r.message; _loading = false; });
        return;
      }
      if (r.data['created'] == true && mounted) AppNotify.show(context, context.l10n.welcomeName('${r.data['name']}'));
      await _enter(r.data['hID'] as String, r.data['sid'] as String);
    } catch (e) {
      setState(() { _error = GoogleAuth.errorText(e); _loading = false; });
    }
  }

  /// A new Google account names its company.
  Future<String?> _chooseName(String? note) async {
    final name = TextEditingController();
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.nameYourCompany),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(context.l10n.t325LettersDigitsSpacesAnd, style: TextStyle(fontSize: 12, color: AppColors.t54)),
          const SizedBox(height: 8),
          TextField(controller: name, maxLength: 25, autofocus: true,
              decoration: InputDecoration(labelText: context.l10n.companyName, border: const OutlineInputBorder(), counterText: '')),
          if (note != null) ...[
            const SizedBox(height: 8),
            Text(note, style: const TextStyle(color: Colors.redAccent, fontSize: 12)),
          ],
        ]),
        actions: [
          TextButton(onPressed: () => popIfCurrent(ctx), child: Text(context.l10n.cancel)),
          FilledButton(
            onPressed: () {
              final n = name.text.trim();
              if (n.isEmpty || !_validName.hasMatch(n)) return;
              popIfCurrent(ctx, n);
            },
            child: Text(context.l10n.create),
          ),
        ],
      ),
    );
  }

  Widget _googleOnly() => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(context.l10n.signInWithYourGoogleAccount,
            style: TextStyle(color: AppColors.t54, fontSize: 13), textAlign: TextAlign.center),
        const SizedBox(height: 24),
        if (_error != null) ...[
          Text(_error!, style: const TextStyle(color: Colors.redAccent), textAlign: TextAlign.center),
          const SizedBox(height: 8),
        ],
        if (AppleAuth.enabled) ...[
          SizedBox(
            width: double.infinity,
            height: 50,                                  // the same height as the Google button below
            child: _loading && _busyWith == 'apple'
                ? FilledButton(
                    onPressed: null,
                    style: FilledButton.styleFrom(backgroundColor: Colors.white, disabledBackgroundColor: Colors.white,
                        shape: const StadiumBorder()),
                    child: const Center(
                        child: SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black))),
                  )
                : SignInWithAppleButton(
                    onPressed: _loading ? () {} : () => _apple(),
                    style: SignInWithAppleButtonStyle.white,
                          borderRadius: const BorderRadius.all(Radius.circular(25)),
                  ),
          ),
          const SizedBox(height: 12),
        ],
        // owner 2026-11-13: while Google signs in, the spinner sits in the middle of this button
        SizedBox(
          height: 50,                                    // the same height as the Apple button above
          width: double.infinity,
          child: FilledButton(
            style: FilledButton.styleFrom(shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25)))),
            onPressed: _loading ? null : _google,
            child: _loading && _busyWith == 'google'
                ? const Center(child: SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)))
                : Row(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.account_circle), const SizedBox(width: 8), Text(context.l10n.signInWithGoogle)]),
          ),
        ),
        if (PlayGames.enabled) ...[
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _loading ? null : () => _playGames(ask: true),
            icon: const Icon(Icons.sports_esports),
            label: Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Text(context.l10n.signInWithPlayGames)),
          ),
        ],
      ]);

  Widget _passwordField(TextEditingController c) =>
      TextField(
        controller: c,
        obscureText: !_showPw,
        textInputAction: TextInputAction.go,
        autofillHints: const [AutofillHints.password],
        onSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          labelText: context.l10n.password,
          border: const OutlineInputBorder(),
          suffixIcon: IconButton(
            icon: Icon(_showPw ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _showPw = !_showPw),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // the language at the bottom of the sign-in screen, on top of the page (owner 2026-11-14)
      body: Stack(children: [
      SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            child: AutofillGroup(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (Branding.logoAsset.isNotEmpty) ...[
                    Image.asset(Branding.logoAsset, height: 96),
                    const SizedBox(height: 16),
                  ],
                  // tapping the title 5 times opens the log in form (only for the Google Play review
                  // account), 5 more go back to Google
                  GestureDetector(
                    onTap: () => setState(() {
                      if (++_titleTaps < 5) return;
                      _titleTaps = 0;
                      _form = !_form;
                      _error = null;
                      _loading = false;
                    }),
                    child: Text(
                      Branding.appTitle,
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 32),
                  if ((GoogleAuth.enabled || AppleAuth.enabled) && !_form) _googleOnly() else ...[
                  TextField(
                    controller: _ctrl,
                    autofocus: true,
                    textInputAction: TextInputAction.next,
                    maxLength: 25,
                    autofillHints: const [AutofillHints.username],
                    decoration: InputDecoration(
                      labelText: context.l10n.companyName,
                      border: const OutlineInputBorder(),
                      counterText: '',
                    ),
                  ),
                  const SizedBox(height: 12),
                  _passwordField(_pwCtrl),
                  const SizedBox(height: 16),
                  if (_error != null) ...[
                    Text(_error!,
                        style: const TextStyle(color: Colors.redAccent),
                        textAlign: TextAlign.center),
                    const SizedBox(height: 8),
                  ],
                  FilledButton(
                    onPressed: _loading ? null : _submit,
                    child: _loading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white))
                        : Text(context.l10n.logIn),
                  ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
      Positioned(left: 0, right: 0, bottom: 0, child: SafeArea(child: Center(child: TextButton.icon(
        onPressed: () => showLanguageSheet(context),
        icon: const Icon(Icons.language, size: 18), label: Text(context.l10n.language))))),
      ]),
    );
  }
}
