import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/quran/data/reciters.dart';

void main() {
  test('global ayah maps to surah and ayah', () {
    expect(Reciters.ayahCounts.fold<int>(0, (a, b) => a + b), 6236);
    expect(Reciters.surahAyahOf(1), (1, 1));
    expect(Reciters.surahAyahOf(7), (1, 7));
    expect(Reciters.surahAyahOf(8), (2, 1));
    expect(Reciters.surahAyahOf(262), (2, 255));
    expect(Reciters.surahAyahOf(6236), (114, 6));
  });

  test('stream URLs per reciter', () {
    expect(
      Reciters.alafasy.remoteUrl(262),
      '${Reciters.defaultBase}/262.mp3',
    );
    expect(
      Reciters.byId('sudais').remoteUrl(262),
      'https://everyayah.com/data/Abdurrahmaan_As-Sudais_192kbps/002255.mp3',
    );
    expect(Reciters.byId('gone').id, Reciters.alafasy.id);
  });

  test('ids are unique and only Alafasy has word timings', () {
    final ids = Reciters.all.map((r) => r.id).toSet();
    expect(ids.length, Reciters.all.length);
    expect(Reciters.all.where((r) => r.wordTimings).map((r) => r.id), [
      'alafasy',
    ]);
  });
}
