import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/quran/data/quran_translation_service.dart';

void main() {
  test('app languages map to a QuranEnc translation', () {
    expect(QuranTranslationService.keyFor('vi'), 'vietnamese_rwwad');
    expect(QuranTranslationService.keyFor('pt_BR'), 'portuguese_nasr');
    expect(QuranTranslationService.keyFor('id'), 'indonesian_affairs');
  });

  test('English and languages QuranEnc lacks keep the bundled text', () {
    expect(QuranTranslationService.keyFor('en'), isNull);
    expect(QuranTranslationService.keyFor('ru'), isNull);
  });
}
