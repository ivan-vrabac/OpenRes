import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openres/map_kit/survey_world.dart';

/// The phone's survey picture must give the server's numbers (golden values made by the server's own code:
/// server/tools/export_survey_world.py).
void main() {
  final world = SurveyWorld.fromJson(jsonDecode(File('assets/survey_world.json').readAsStringSync()) as Map<String, dynamic>);
  final golden = jsonDecode(File('test/survey_golden.json').readAsStringSync()) as Map<String, dynamic>;

  test('single points match the server', () {
    var bad = 0, off = 0;
    final points = golden['points'] as List;
    for (final p in points) {
      final v = world.valueAt(p[0] as String, (p[1] as num).toDouble(), (p[2] as num).toDouble());
      if (v != p[3]) {
        bad++;
        if ((v - (p[3] as int)).abs() > 1) off++;
      }
    }
    // ignore: avoid_print
    print('points: ${points.length}, different: $bad, by more than one: $off');
    // an exact match except where libm rounds a last digit differently: a few by one step, none by more
    expect(off, 0);
    expect(bad, lessThanOrEqualTo(points.length ~/ 500));
  });

  test('survey pictures match the server', () {
    for (final g in golden['grids'] as List) {
      final geo = SurveyGeometry((g['lat'] as num).toDouble(), (g['lng'] as num).toDouble(), (g['r'] as num).toDouble());
      expect(geo.n, g['n']);
      expect(geo.step, closeTo((g['step'] as num).toDouble(), 1e-9));
      expect(geo.centerLat, closeTo((g['clat'] as num).toDouble(), 1e-9));
      expect(geo.centerLng, closeTo((g['clng'] as num).toDouble(), 1e-9));
      final mine = world.grid(g['what'] as String, geo);
      // the server gives a hash of its picture: the phone's must be the very same bytes
      expect(sha256.convert(mine).toString(), g['sha256'], reason: '${g['what']} ${g['r']} m');
    }
  });
}
