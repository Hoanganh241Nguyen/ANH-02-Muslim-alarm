import 'dart:async';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../../data/quran_audio_downloads.dart';
import '../../data/word_timings.dart';

/// Arabic text of an ayah. While its audio plays, the word being recited is
/// drawn in [highlightColor] and follows the reciter word by word.
///
/// The position ticks about 25 times a second, but the word changes only a
/// few times a second: the text is rebuilt (and laid out again) only when
/// the recited word changes, not on every tick.
class RecitedAyahText extends StatefulWidget {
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
  State<RecitedAyahText> createState() => _RecitedAyahTextState();
}

class _RecitedAyahTextState extends State<RecitedAyahText> {
  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<Duration>? _positionSub;
  List<int>? _timings;
  List<String>? _tokens;

  /// Token being recited; null when nothing is highlighted.
  int? _current;

  @override
  void initState() {
    super.initState();
    _listen();
  }

  @override
  void didUpdateWidget(RecitedAyahText old) {
    super.didUpdateWidget(old);
    if (old.text != widget.text) _tokens = null;
    // Also when the timings changed: they load after the page opens, and
    // depend on the reciter.
    if (old.player != widget.player ||
        old.surah != widget.surah ||
        old.ayah != widget.ayah ||
        !identical(_timingsFor(widget.player), _timings)) {
      _listen();
    }
  }

  List<int>? _timingsFor(AudioPlayer? player) =>
      player != null && QuranAudioDownloads.instance.reciter.wordTimings
      ? WordTimings.of(widget.surah, widget.ayah)
      : null;

  @override
  void dispose() {
    _cancel();
    super.dispose();
  }

  void _cancel() {
    _stateSub?.cancel();
    _positionSub?.cancel();
    _stateSub = null;
    _positionSub = null;
  }

  void _listen() {
    _cancel();
    _current = null;
    final player = widget.player;
    // Timings fit one recording: other reciters highlight the whole ayah.
    _timings = _timingsFor(player);
    if (player == null || _timings == null) return;
    _onState(player.playerState);
    _stateSub = player.playerStateStream.listen(_onState);
  }

  void _onState(PlayerState state) {
    final player = widget.player;
    if (player == null) return;
    final active =
        state.processingState != ProcessingState.idle &&
        state.processingState != ProcessingState.completed;
    if (!active) {
      _positionSub?.cancel();
      _positionSub = null;
      _setCurrent(null);
      return;
    }
    if (_positionSub != null) return;
    _onPosition(player.position);
    _positionSub = player
        .createPositionStream(
          minPeriod: const Duration(milliseconds: 40),
          maxPeriod: const Duration(milliseconds: 120),
        )
        .listen(_onPosition);
  }

  void _onPosition(Duration position) {
    final timings = _timings;
    if (timings == null) return;
    _setCurrent(WordTimings.tokenAt(timings, position.inMilliseconds));
  }

  void _setCurrent(int? token) {
    if (token == _current) return;
    if (!mounted) {
      _current = token;
      return;
    }
    setState(() => _current = token);
  }

  @override
  Widget build(BuildContext context) {
    final current = _current;
    if (widget.player == null || _timings == null || current == null) {
      return _plain();
    }
    final tokens = _tokens ??= WordTimings.tokensOf(widget.text);
    if (current >= tokens.length) return _plain();
    final glow = widget.highlightColor.withValues(alpha: .55);
    return Text.rich(
      TextSpan(
        style: widget.style,
        children: [
          for (var i = 0; i < tokens.length; i++)
            TextSpan(
              text: i == tokens.length - 1 ? tokens[i] : '${tokens[i]} ',
              style: i == current
                  ? TextStyle(
                      color: widget.highlightColor,
                      shadows: [Shadow(color: glow, blurRadius: 14)],
                    )
                  : null,
            ),
        ],
      ),
      textAlign: TextAlign.right,
    );
  }

  Widget _plain() =>
      Text(widget.text, textAlign: TextAlign.right, style: widget.style);
}
