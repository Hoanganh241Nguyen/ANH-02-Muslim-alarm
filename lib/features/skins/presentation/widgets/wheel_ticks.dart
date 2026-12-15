import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/animation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/services/audio_player_dispose.dart';

/// When each edge between two of [slices] passes the pointer, in seconds from
/// the start of a spin that goes [from] -> [to] turns along [curve].
List<double> wheelTickTimes({
  required double from,
  required double to,
  required int slices,
  required Duration duration,
  required Curve curve,
}) {
  final seconds = duration.inMicroseconds / Duration.microsecondsPerSecond;
  final times = <double>[];
  // A slice is centred at k / slices, so the edges are half a slice on.
  for (var k = (from * slices - .5).ceil(); ; k++) {
    final edge = (k + .5) / slices;
    if (edge <= from) continue;
    if (edge >= to) return times;
    final share = (edge - from) / (to - from);
    var low = 0.0, high = 1.0;
    for (var i = 0; i < 30; i++) {
      final mid = (low + high) / 2;
      curve.transform(mid) < share ? low = mid : high = mid;
    }
    times.add(high * seconds);
  }
}

const int _rate = 22050;

/// One sound file with a short wooden click at each of [times]: dozens of
/// clicks a second are too close to be started one by one.
Uint8List wheelTickWav(List<double> times) {
  const clickSeconds = .03;
  final click = (clickSeconds * _rate).round();
  final length = times.isEmpty ? 0 : (times.last * _rate).round() + click;
  final mix = Float64List(length);
  final noise = math.Random(7);
  final shape = List.generate(click, (i) {
    final t = i / _rate;
    final body = math.sin(2 * math.pi * 1750 * t) * math.exp(-t * 190);
    final snap = (noise.nextDouble() * 2 - 1) * math.exp(-t * 900);
    return body * .55 + snap * .45;
  });
  var last = -1.0;
  for (final time in times) {
    // Quieter while the clicks run together, full as they come apart.
    final gap = last < 0 ? .02 : time - last;
    last = time;
    final gain = (.35 + gap * 4).clamp(.35, .85);
    final start = (time * _rate).round();
    for (var i = 0; i < click; i++) {
      mix[start + i] += shape[i] * gain;
    }
  }
  final data = ByteData(44 + length * 2);
  void text(int at, String s) {
    for (var i = 0; i < s.length; i++) {
      data.setUint8(at + i, s.codeUnitAt(i));
    }
  }

  text(0, 'RIFF');
  data.setUint32(4, 36 + length * 2, Endian.little);
  text(8, 'WAVEfmt ');
  data
    ..setUint32(16, 16, Endian.little)
    ..setUint16(20, 1, Endian.little) // PCM
    ..setUint16(22, 1, Endian.little) // mono
    ..setUint32(24, _rate, Endian.little)
    ..setUint32(28, _rate * 2, Endian.little)
    ..setUint16(32, 2, Endian.little)
    ..setUint16(34, 16, Endian.little);
  text(36, 'data');
  data.setUint32(40, length * 2, Endian.little);
  for (var i = 0; i < length; i++) {
    data.setInt16(
      44 + i * 2,
      (mix[i].clamp(-1.0, 1.0) * 32767).round(),
      Endian.little,
    );
  }
  return data.buffer.asUint8List();
}

/// Plays a spin's clicks. Like the celebration's chime it takes no audio
/// focus, so a recitation playing elsewhere keeps going.
class WheelTicks {
  final AudioPlayer _player = AudioPlayer(handleAudioSessionActivation: false);

  /// Readies the clicks of one spin. False when there is no sound to play;
  /// never holds the wheel for long.
  Future<bool> prepare(List<double> times) async {
    try {
      return await _load(
        times,
      ).timeout(const Duration(milliseconds: 500), onTimeout: () => false);
    } catch (_) {
      return false;
    }
  }

  Future<bool> _load(List<double> times) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/wheel_ticks.wav');
    await file.writeAsBytes(wheelTickWav(times));
    // Still "playing" after the last spin ran out: it would start on load.
    await _player.pause();
    await _player.setFilePath(file.path);
    return true;
  }

  void play() => unawaited(_player.play().catchError((_) {}));

  void dispose() => unawaited(_player.disposeQuietly());
}
