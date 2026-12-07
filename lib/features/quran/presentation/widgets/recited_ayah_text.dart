import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../../data/quran_audio_downloads.dart';
import '../../data/word_timings.dart';

/// Arabic text of an ayah. While its audio plays, the word being recited is
/// drawn in [highlightColor] and follows the reciter word by word.
class RecitedAyahText extends StatelessWidget {
  const RecitedAyahText({
    super.key,
    required this.text,
    required this.surah,
    required this.ayah,
    required this.style,
    required this.highlightColor,
    this.player,
  });

  final String text;
  final int surah;
  final int ayah;
  final TextStyle style;
  final Color highlightColor;

  /// The player while this ayah is the one loaded in it; null otherwise.
  final AudioPlayer? player;

  @override
  Widget build(BuildContext context) {
    final player = this.player;
    // Timings fit one recording: other reciters highlight the whole ayah.
    final timings = QuranAudioDownloads.instance.reciter.wordTimings
        ? WordTimings.of(surah, ayah)
        : null;
    if (player == null || timings == null) return _plain();
    return StreamBuilder<PlayerState>(
      stream: player.playerStateStream,
      initialData: player.playerState,
      builder: (context, state) {
        final s = state.data;
        final active =
            s != null &&
            s.processingState != ProcessingState.idle &&
            s.processingState != ProcessingState.completed;
        if (!active) return _plain();
        return StreamBuilder<Duration>(
          stream: player.createPositionStream(
            minPeriod: const Duration(milliseconds: 40),
            maxPeriod: const Duration(milliseconds: 120),
          ),
          initialData: player.position,
          builder: (context, position) {
            final ms = (position.data ?? Duration.zero).inMilliseconds;
            return _highlighted(WordTimings.tokenAt(timings, ms));
          },
        );
      },
    );
  }

  Widget _plain() => Text(text, textAlign: TextAlign.right, style: style);

  Widget _highlighted(int? current) {
    final tokens = WordTimings.tokensOf(text);
    if (current == null || current >= tokens.length) return _plain();
    final glow = highlightColor.withValues(alpha: .55);
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          for (var i = 0; i < tokens.length; i++)
            TextSpan(
              text: i == tokens.length - 1 ? tokens[i] : '${tokens[i]} ',
              style: i == current
                  ? TextStyle(
                      color: highlightColor,
                      shadows: [Shadow(color: glow, blurRadius: 14)],
                    )
                  : null,
            ),
        ],
      ),
      textAlign: TextAlign.right,
    );
  }
}
