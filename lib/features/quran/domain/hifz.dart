/// A memorisation session: ayahs [startIndex]..[endIndex] (0-based within the
/// surah), each played [repeatEach] times, the whole range [rounds] times
/// (0 = keep looping, capped at [endlessRounds]).
class HifzSettings {
  const HifzSettings({
    required this.startIndex,
    required this.endIndex,
    this.repeatEach = 3,
    this.rounds = 1,
    this.hideText = false,
  });

  static const endlessRounds = 50;

  final int startIndex;
  final int endIndex;
  final int repeatEach;
  final int rounds;
  final bool hideText;

  int get ayahCount => endIndex - startIndex + 1;
  int get effectiveRounds => rounds == 0 ? endlessRounds : rounds;
  int get perRound => ayahCount * repeatEach;

  /// Ayah index (within the surah) for each playlist position.
  List<int> playlist() => [
    for (var r = 0; r < effectiveRounds; r++)
      for (var a = startIndex; a <= endIndex; a++)
        for (var k = 0; k < repeatEach; k++) a,
  ];

  /// Where playlist position [position] is: which repetition (1-based) of
  /// its ayah, and which round (1-based).
  ({int repetition, int round}) progressAt(int position) => (
    repetition: position % repeatEach + 1,
    round: position ~/ perRound + 1,
  );
}
