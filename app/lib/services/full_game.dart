import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

import 'game_api.dart';
import 'storage_service.dart';

/// The full game unlock (owner 2026-12-07): one store purchase "full_game" (2.99 EUR) lifts the hex limit from 100 per Campus
/// level (500 at most) to 5,000. The store takes the money; the server checks the store's signature (Apple: the signed
/// transaction, Google: the signed purchase data) and unlocks the company. A purchase is finished with the store only after the
/// server accepted it, so a purchase that could not reach the server comes back at the next start and is sent again.
class FullGame extends ChangeNotifier {
  FullGame._();
  static final FullGame instance = FullGame._();

  static const productId = 'full_game';

  StreamSubscription<List<PurchaseDetails>>? _sub;
  ProductDetails? product;
  bool busy = false;
  bool pending = false;
  bool storeMissing = false;
  String? error;

  /// why the store gave no product (shown in small text under "store not available", to find the cause)
  String? diag;

  /// called after the server unlocked the company (the screens refresh the company)
  VoidCallback? onUnlocked;

  bool get _supported => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  /// listens for purchases (also those that were not finished last time) and loads the price
  Future<void> start() async {
    if (_sub != null || !_supported) return;
    _sub = InAppPurchase.instance.purchaseStream.listen(_onPurchases, onError: (_) {});
    await loadProduct();
  }

  Future<void> loadProduct() async {
    if (!_supported) return;
    try {
      if (!await InAppPurchase.instance.isAvailable()) {
        storeMissing = true;
        diag = 'billing not available on this device';
        notifyListeners();
        return;
      }
      final r = await InAppPurchase.instance.queryProductDetails({productId});
      storeMissing = r.productDetails.isEmpty;
      if (r.productDetails.isNotEmpty) {
        product = r.productDetails.first;
        diag = null;
      } else if (r.error != null) {
        diag = 'store error: ${r.error!.code} ${r.error!.message}';
      } else if (r.notFoundIDs.isNotEmpty) {
        diag = 'product not found: ${r.notFoundIDs.join(', ')}';
      } else {
        diag = 'empty answer';
      }
    } catch (e) {
      storeMissing = true;
      final t = e.toString();
      diag = 'exception: ${t.length > 160 ? t.substring(0, 160) : t}';
    }
    notifyListeners();
  }

  Future<void> buy() async {
    if (busy) return;
    error = null;
    if (product == null) await loadProduct();
    final p = product;
    if (p == null) {
      storeMissing = true;
      notifyListeners();
      return;
    }
    busy = true;
    notifyListeners();
    try {
      final started = await InAppPurchase.instance.buyNonConsumable(purchaseParam: PurchaseParam(productDetails: p));
      if (!started) busy = false;
      // the spinner never runs forever: without an answer from the store in 3 minutes the button comes back
      Timer(const Duration(minutes: 3), () {
        if (busy && !pending) {
          busy = false;
          notifyListeners();
        }
      });
    } catch (_) {
      busy = false;
    }
    notifyListeners();
  }

  /// asks the store for earlier purchases of this store account (a new phone, or a purchase the server never saw)
  Future<void> restore() async {
    if (!_supported || busy) return;
    error = null;
    busy = true;
    notifyListeners();
    try {
      await InAppPurchase.instance.restorePurchases();
    } catch (_) {}
    // the store answers through the purchase stream; nothing may come when there is nothing to restore
    Timer(const Duration(seconds: 8), () {
      if (busy && !pending) {
        busy = false;
        notifyListeners();
      }
    });
  }

  Future<void> _onPurchases(List<PurchaseDetails> list) async {
    for (final p in list) {
      if (p.productID != productId) continue;
      switch (p.status) {
        case PurchaseStatus.pending:
          pending = true;
          busy = true;
          break;
        case PurchaseStatus.canceled:
          busy = false;
          pending = false;
          if (p.pendingCompletePurchase) await InAppPurchase.instance.completePurchase(p);
          break;
        case PurchaseStatus.error:
          busy = false;
          pending = false;
          error = p.error?.message;
          if (p.pendingCompletePurchase) await InAppPurchase.instance.completePurchase(p);
          break;
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          pending = false;
          await _verify(p);
          break;
      }
      notifyListeners();
    }
  }

  Future<void> _verify(PurchaseDetails p) async {
    final sid = await StorageService.getSid();
    if (sid == null || sid.isEmpty) {
      busy = false;
      return;
    }
    final Map<String, Object?> params;
    if (p is GooglePlayPurchaseDetails) {
      params = {'platform': 'android', 'proof': p.billingClientPurchase.originalJson, 'signature': p.billingClientPurchase.signature};
    } else {
      params = {'platform': 'ios', 'proof': p.verificationData.serverVerificationData};
    }
    final r = await GameApi.call('/api/v3/purchase/verify', sid, params);
    busy = false;
    if (r.ok) {
      error = null;
      if (p.pendingCompletePurchase) await InAppPurchase.instance.completePurchase(p);
      onUnlocked?.call();
      return;
    }
    // the server looked at it and said no: the store transaction is finished (it would only come back again)
    if (r.code != 'network' && r.code != 'upstream' && r.code != 'purchase_unavailable' && r.code != 'purchase_pending' &&!(r.code ?? '').startsWith('http_')) {
      if (p.pendingCompletePurchase) await InAppPurchase.instance.completePurchase(p);
    }
    error = r.message;
  }
}
