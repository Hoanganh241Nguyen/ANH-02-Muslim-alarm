import 'dart:typed_data';

import 'package:flutter/animation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/gift_wheel_service.dart';
import 'package:h01_muslim_alarm/features/skins/presentation/widgets/gift_wheel.dart';
import 'package:h01_muslim_alarm/features/skins/presentation/widgets/wheel_ticks.dart';

/// T1, T2 in docs/gift_wheel.md.
void main() {
  const spin = Duration(milliseconds: 4200);
  final slices = GiftWheelService.prizes.length;

  List<double> ticks(double from, double to) => wheelTickTimes(
    from: from,
    to: to,
    slices: slices,
    duration: spin,
    curve: Curves.easeOutQuart,
  );

  test('T1: one click per slice edge, as it passes the pointer', () {
    var at = 0.0;
    for (var i = 0; i < slices; i++) {
      final to = wheelTurnsFor(i, from: at);
      final times = ticks(at, to);
      expect(times.length, ((to - at) * slices).round());
      for (var k = 1; k < times.length; k++) {
        expect(times[k], greaterThan(times[k - 1])); // slower and slower
      }
      expect(times.first, greaterThan(0));
      expect(times.last, lessThan(4.2));
      // Just before and just after a click, two slices next to each other.
      for (final t in [times[5], times.last]) {
        double turned(double s) =>
            at + (to - at) * Curves.easeOutQuart.transform(s / 4.2);
        expect(
          wheelSliceAt(turned(t - .0005)),
          isNot(wheelSliceAt(turned(t + .0005))),
        );
      }
      at = to;
    }
  });

  test('T2: a valid sound file, silent between the clicks', () {
    final wav = wheelTickWav([.1, 1]);
    final data = ByteData.sublistView(wav);
    expect(String.fromCharCodes(wav.sublist(0, 4)), 'RIFF');
    expect(data.getUint32(4, Endian.little), wav.length - 8);
    expect(data.getUint32(40, Endian.little), wav.length - 44);
    int peak(double from, double to) {
      var top = 0;
      for (var i = (from * 22050).round(); i < (to * 22050).round(); i++) {
        final v = data.getInt16(44 + i * 2, Endian.little).abs();
        if (v > top) top = v;
      }
      return top;
    }

    expect(peak(0, .09), 0);
    expect(peak(.1, .12), greaterThan(5000));
    expect(peak(.2, .9), 0);
    expect(peak(1, 1.02), greaterThan(peak(.1, .12)));
  });
}
