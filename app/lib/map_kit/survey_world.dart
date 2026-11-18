import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;

/// The survey picture, worked out on the phone (owner 2026-11-18). The same numbers as the server's world.py:
/// smooth 3D noise on the globe, one field per resource, tables exported by server/tools/export_survey_world.py
/// into assets/survey_world.json. The server still takes the survey fee and still checks the quality at every
/// build with its own formula, so a rounding difference here (about 1 in 100,000 pixels) can only show a colour
/// one step off, never change what a mine is worth.

const _grads = <List<double>>[
  [1, 1, 0], [-1, 1, 0], [1, -1, 0], [-1, -1, 0], [1, 0, 1], [-1, 0, 1],
  [1, 0, -1], [-1, 0, -1], [0, 1, 1], [0, -1, 1], [0, 1, -1], [0, -1, -1],
];

/// numpy's round: halves go to the even number (Dart's round goes away from zero).
double roundEven(double x) {
  final f = x.floorToDouble();
  final d = x - f;
  if (d < 0.5) return f;
  if (d > 0.5) return f + 1;
  return (f % 2 == 0) ? f : f + 1;
}

class NoiseField {
  final double scale;
  final List<Int32List> perms; // 512 long: the table twice
  final List<List<double>> offsets;
  NoiseField(this.scale, this.perms, this.offsets);

  factory NoiseField.fromJson(Map<String, dynamic> j) {
    final perms = <Int32List>[];
    for (final p in (j['perms'] as List)) {
      final t = Int32List(512);
      for (var i = 0; i < 256; i++) {
        t[i] = (p as List)[i] as int;
        t[i + 256] = t[i];
      }
      perms.add(t);
    }
    return NoiseField((j['scale'] as num).toDouble(), perms,
        [for (final o in (j['offsets'] as List)) [for (final v in (o as List)) (v as num).toDouble()]]);
  }

  static double _fade(double t) => t * t * t * (t * (t * 6 - 15) + 10);

  static double _noise3(double x, double y, double z, Int32List perm) {
    final xf0 = x.floorToDouble(), yf0 = y.floorToDouble(), zf0 = z.floorToDouble();
    final xf = x - xf0, yf = y - yf0, zf = z - zf0;
    final xi = xf0.toInt() & 255, yi = yf0.toInt() & 255, zi = zf0.toInt() & 255;
    final u = _fade(xf), v = _fade(yf), w = _fade(zf);
    double g(int a, int b, int c, double dx, double dy, double dz) {
      final h = perm[perm[perm[xi + a] + yi + b] + zi + c] % 12;
      final gv = _grads[h];
      return gv[0] * dx + gv[1] * dy + gv[2] * dz;
    }

    final n000 = g(0, 0, 0, xf, yf, zf), n100 = g(1, 0, 0, xf - 1, yf, zf);
    final n010 = g(0, 1, 0, xf, yf - 1, zf), n110 = g(1, 1, 0, xf - 1, yf - 1, zf);
    final n001 = g(0, 0, 1, xf, yf, zf - 1), n101 = g(1, 0, 1, xf - 1, yf, zf - 1);
    final n011 = g(0, 1, 1, xf, yf - 1, zf - 1), n111 = g(1, 1, 1, xf - 1, yf - 1, zf - 1);
    final x00 = n000 + u * (n100 - n000), x10 = n010 + u * (n110 - n010);
    final x01 = n001 + u * (n101 - n001), x11 = n011 + u * (n111 - n011);
    final y0 = x00 + v * (x10 - x00), y1 = x01 + v * (x11 - x01);
    return y0 + w * (y1 - y0);
  }

  /// Fractal noise at a point (roughly -1..1).
  double at(double lat, double lng) {
    const d2r = math.pi / 180.0;
    final la = lat * d2r, lo = lng * d2r;
    final cx = math.cos(la) * math.cos(lo), cy = math.cos(la) * math.sin(lo), cz = math.sin(la);
    var total = 0.0, amp = 1.0, norm = 0.0, freq = scale;
    for (var o = 0; o < perms.length; o++) {
      final off = offsets[o];
      total = total + amp * _noise3(cx * freq + off[0], cy * freq + off[1], cz * freq + off[2], perms[o]);
      norm += amp;
      amp *= 0.5;
      freq *= 2.0;
    }
    return total / norm / 0.55;
  }
}

/// Where a survey picture lies and how fine it is (the server's survey_grid, without the pixels).
class SurveyGeometry {
  final double lat, lng, radius; // the survey as ordered
  final double step; // metres per pixel
  final int n; // pixels across
  final double centerLat, centerLng; // the snapped centre
  final double south, west, north, east;
  SurveyGeometry._(this.lat, this.lng, this.radius, this.step, this.n, this.centerLat, this.centerLng,
      this.south, this.west, this.north, this.east);

  factory SurveyGeometry(double lat, double lng, double radius, {int maxN = 511}) {
    final step = math.max(4.0, radius / ((maxN - 1) ~/ 2));
    final half = (radius / step).ceil();
    final n = 2 * half + 1;
    final c = math.max(math.cos(lat * math.pi / 180.0).abs(), 0.001);
    final cy = roundEven(lat * 111320.0 / step) * step;
    final cx = roundEven(lng * 111320.0 * c / step) * step;
    final clat = cy / 111320.0, clng = cx / (111320.0 * c);
    final halfM = (n ~/ 2 + 0.5) * step;
    final dlat = halfM / 111320.0;
    final dlng = halfM / (111320.0 * math.max(math.cos(clat * math.pi / 180.0).abs(), 0.001));
    return SurveyGeometry._(lat, lng, radius, step, n, clat, clng, clat - dlat, clng - dlng, clat + dlat, clng + dlng);
  }
}

class SurveyWorld {
  final Map<String, NoiseField> fields;
  final Map<String, ({String field, double? cut})> items;
  SurveyWorld(this.fields, this.items);

  static SurveyWorld? _cached;

  factory SurveyWorld.fromJson(Map<String, dynamic> j) {
    final fields = <String, NoiseField>{
      for (final e in (j['fields'] as Map<String, dynamic>).entries)
        e.key: NoiseField.fromJson(e.value as Map<String, dynamic>)
    };
    final items = <String, ({String field, double? cut})>{
      for (final e in (j['items'] as Map<String, dynamic>).entries)
        e.key: (field: (e.value as Map)['field'] as String, cut: ((e.value as Map)['cut'] as num?)?.toDouble())
    };
    return SurveyWorld(fields, items);
  }

  static Future<SurveyWorld> load() async => _cached ??=
      SurveyWorld.fromJson(jsonDecode(await rootBundle.loadString('assets/survey_world.json')) as Map<String, dynamic>);

  bool knows(String what) => what == 'sun' || what == 'wind' || items.containsKey(what);

  /// 0 to 100: how rich `what` ("sun", "wind" or an item) is at a point.
  int valueAt(String what, double lat, double lng) {
    if (what == 'sun') {
      final base = math.pow(math.cos((math.min(math.max(lat.abs() - 15, 0.0), 90.0)) * (math.pi / 180.0)), 1.5);
      return roundEven((base * 85 + fields['sun']!.at(lat, lng) * 15).clamp(5.0, 100.0)).toInt();
    }
    if (what == 'wind') {
      return roundEven((50 + fields['wind']!.at(lat, lng) * 50).clamp(5.0, 100.0)).toInt();
    }
    final it = items[what]!;
    final n = fields[it.field]!.at(lat, lng);
    final cut = it.cut;
    if (cut == null) {
      // crops, animals, fish farms: 50 to 100 anywhere
      final g01 = ((n + 0.5) / 1.0).clamp(0.0, 1.0);
      return roundEven(50 + (100 - 50) * g01).toInt();
    }
    final q = ((n - cut) / (1.0 - cut)).clamp(0.0, 1.0);
    return roundEven(q * 100).toInt();
  }

  /// The pixels (rows north to south, only the circle) of one layer, like the server's survey_grid.
  Uint8List grid(String what, SurveyGeometry g) {
    final n = g.n, half = n ~/ 2;
    final c = math.max(math.cos(g.lat * math.pi / 180.0).abs(), 0.001);
    final cyM = roundEven(g.lat * 111320.0 / g.step) * g.step;
    final cxM = roundEven(g.lng * 111320.0 * c / g.step) * g.step;
    final out = Uint8List(n * n);
    final r2 = g.radius * g.radius;
    for (var i = 0; i < n; i++) {
      final offI = (i - half) * g.step;
      final la = (cyM - offI) / 111320.0;
      for (var j = 0; j < n; j++) {
        final offJ = (j - half) * g.step;
        if (offI * offI + offJ * offJ > r2) continue;
        final lo = (cxM + offJ) / (111320.0 * c);
        out[i * n + j] = valueAt(what, la, lo);
      }
    }
    return out;
  }
}
