import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_colors.dart';
import '../constants.dart' show fmtFull;
import '../l10n/l10n_ext.dart';
import '../services/full_game.dart';
import '../v3/company.dart';
import 'popups.dart';

const kGold = Color(0xFFFFC94D);

/// The golden "Unlock full game" button (owner 2026-12-07: Campus tab, top left, opposite the Info button). Hidden once unlocked.
class FullGameButton extends StatelessWidget {
  const FullGameButton({super.key});

  @override
  Widget build(BuildContext context) {
    final co = context.watch<Company>();
    if (co.state['unlocked'] != false) return const SizedBox.shrink();
    return Tooltip(
      message: context.l10n.unlockFullGame,
      child: Material(
        color: kGold.withValues(alpha: 0.16),
        shape: StadiumBorder(side: BorderSide(color: kGold.withValues(alpha: 0.7))),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: () => showFullGameSheet(context),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.workspace_premium, size: 16, color: kGold),
              const SizedBox(width: 4),
              Text(context.l10n.fullGame, style: const TextStyle(color: kGold, fontWeight: FontWeight.w700, fontSize: 12)),
            ]),
          ),
        ),
      ),
    );
  }
}

/// The unlock sheet: why, what it gives, the price, Restore, and the free store code for those who can not pay.
Future<void> showFullGameSheet(BuildContext context) {
  final co = context.read<Company>();
  final fg = FullGame.instance;
  fg.onUnlocked = () => co.refresh();
  fg.start();
  if (fg.product == null) fg.loadProduct();
  return showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => SafeArea(child: AnimatedBuilder(
      animation: Listenable.merge([fg, co]),
      builder: (ctx, _) {
        final unlocked = co.state['unlocked'] != false;
        final free = (co.state['freeHexLimit'] as num?)?.toInt() ?? 500;
        final full = (co.state['fullMaxHexes'] as num?)?.toInt() ?? 5000;
        final price = fg.product?.price;
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const Icon(Icons.workspace_premium, size: 40, color: kGold),
            const SizedBox(height: 6),
            Text(context.l10n.unlockFullGame, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            if (unlocked)
              Text(context.l10n.fullGameThanks, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600))
            else ...[
              Text(context.l10n.fullGameSupport, textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: AppColors.t70)),
              const SizedBox(height: 10),
              Text(context.l10n.fullGameBenefit(fmtFull(free), fmtFull(full)), textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
              const SizedBox(height: 14),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: kGold, foregroundColor: Colors.black, minimumSize: const Size.fromHeight(48)),
                onPressed: fg.busy || fg.storeMissing ? null : fg.buy,
                icon: fg.busy
                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black54))
                    : const Icon(Icons.lock_open),
                label: Text(price == null ? context.l10n.unlockFullGame : context.l10n.fullGameBuy(price),
                    style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
              if (fg.pending) ...[
                const SizedBox(height: 8),
                Text(context.l10n.fullGamePending, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.t60)),
              ],
              if (fg.storeMissing) ...[
                const SizedBox(height: 8),
                Text(context.l10n.fullGameUnavailable, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: Colors.orangeAccent)),
                if (fg.diag != null)
                  Text(fg.diag!, textAlign: TextAlign.center, style: TextStyle(fontSize: 10, color: AppColors.t54)),
              ],
              if (fg.error != null) ...[
                const SizedBox(height: 8),
                Text(fg.error!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: Colors.redAccent)),
              ],
              TextButton(onPressed: fg.busy ? null : fg.restore, child: Text(context.l10n.fullGameRestore)),
              Text(context.l10n.fullGameFreeCode, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: AppColors.t54)),
            ],
            Center(child: TextButton(onPressed: () => popIfCurrent(ctx), child: Text(context.l10n.close))),
          ]),
        );
      },
    )),
  );
}
