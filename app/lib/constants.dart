import 'package:flutter/widgets.dart';
import 'branding.dart';
import 'l10n/app_global.dart';

const String kBaseUrl = Branding.apiBaseUrl;

/// Decimal places of short numbers (owner 2026-11-03: always two, no setting any more).
const int kNumDecimals = 2;

/// Market colours: ASK red / BID green like a stock ticker.
const kAskColor = Color(0xFFEF5350);
const kBidColor = Color(0xFF4CAF50);

/// Short-scale suffixes, biggest first: far past anything played, so no score ever prints in full or
/// in exponent form (owner 2026-11-03).
/// The short-scale suffixes in the app's language, biggest first (translated per language).
List<(double, String)> bigSuffixes() => [
  (1e33, tr.suffixDc), (1e30, tr.suffixNo), (1e27, tr.suffixOc), (1e24, tr.suffixSp), (1e21, tr.suffixSx),
  (1e18, tr.suffixQi), (1e15, tr.suffixQ), (1e12, tr.suffixT), (1e9, tr.suffixB), (1e6, tr.suffixM), (1e3, tr.suffixK),
];

/// [v] with the biggest suffix it reaches at or above [from], with [d] decimals; null below [from].
/// Without a decimal that says nothing (owner 2026-11-07): 1.50 is 1.5, 1.00 is 1, 1.25 stays.
String trimDec(String s) => s.contains('.') && !s.contains('e') ? s.replaceFirst(RegExp(r'\.?0+$'), '') : s;

///
/// [dir] (owner 2026-11-16): 0 rounds to the nearest, -1 always down, 1 always up. "What you have" is shown
/// rounded down and "what it takes" rounded up, so a short number never says you have enough when you do not.
String? suffixed(num v, int d, {double from = 1e3, bool lowerK = false, int dir = 0}) {
  if (!v.isFinite) return v.isNaN ? '-' : (v < 0 ? '-∞' : '∞');
  final a = v.abs();
  final list = bigSuffixes();
  for (var i = 0; i < list.length; i++) {
    final (base, suf) = list[i];
    if (base < from) break;
    if (a >= base) {
      var x = a / base;
      if (x < 1e15) {
        x = roundTo(x, d, v < 0 ? -dir : dir);
        // 999,999 is 1M, not 1000K
        if (x >= 1000 && i > 0) return suffixed(v < 0 ? -x * base : x * base, d, from: from, lowerK: lowerK);
      }
      final body = x >= 1e15 ? x.toStringAsExponential(2) : trimDec(x.toStringAsFixed(d));
      return '${v < 0 ? '-' : ''}$body${lowerK && suf == 'K' ? 'k' : suf}';
    }
  }
  return null;
}

/// [x] at [d] decimals: nearest ([dir] 0), down (-1) or up (1). The tiny slack keeps 10.1 from becoming 10.11
/// through the way decimals are stored.
double roundTo(double x, int d, int dir) {
  var p = 1.0;
  for (var i = 0; i < d; i++) { p *= 10; }
  final y = x * p;
  final r = dir < 0 ? (y + 1e-7).floorToDouble() : dir > 0 ? (y - 1e-7).ceilToDouble() : y.roundToDouble();
  return r / p;
}

/// The whole number with thousands commas (and cents when it has them): the activity log shows exact
/// amounts (owner 2026-11-03). Past 1e21 it falls back to the short form.
String fmtFull(num v) {
  if (!v.isFinite || v.abs() >= 1e21) return fmtNum(v);
  final a = v.abs();
  // at most two decimals, and none that say nothing (owner 2026-11-16): 543.5, not 543.50
  final s = trimDec(a.toStringAsFixed(a == a.roundToDouble() ? 0 : 2));
  final parts = s.split('.');
  final w = parts[0];
  final buf = StringBuffer(v < 0 ? '-' : '');
  for (var i = 0; i < w.length; i++) {
    if (i > 0 && (w.length - i) % 3 == 0) buf.write(',');
    buf.write(w[i]);
  }
  if (parts.length > 1) buf.write('.${parts[1]}');
  return buf.toString();
}

/// Large numbers with a suffix and [kNumDecimals] decimals (1.23K, 4.56M ... up to Dc); below 1,000 whole.
String fmtNum(num n, {int? decimals, int dir = 0}) {
  if (!n.isFinite) return suffixed(n, 0)!;
  final d = decimals ?? kNumDecimals;
  return suffixed(n, d, dir: dir) ?? roundTo(n.toDouble(), 0, dir).toStringAsFixed(0);
}

/// Tantalum-180m (kept in mg) in the unit that reads best (owner 2026-11-07: "10M mg" looked silly):
/// 5 mg, 1.5 g, 10.01 kg, and t past a million grams (it should never get there).
String fmtMass(num mg) {
  final a = mg.abs();
  if (a >= 1e9) return '${fmtNum(mg / 1e9)} t';
  if (a >= 1e6) return '${trimDec((mg / 1e6).toStringAsFixed(2))} kg';
  if (a >= 1000) return '${trimDec((mg / 1000).toStringAsFixed(2))} g';
  return '${trimDec(mg.toStringAsFixed(a < 10 ? 2 : 0))} mg';
}

