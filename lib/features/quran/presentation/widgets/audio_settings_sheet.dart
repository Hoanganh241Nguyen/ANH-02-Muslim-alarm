import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';
import '../provider/quran_provider.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/scroll_fade.dart';

/// Playback options for the Quran player: seek, speed and repeat.
class AudioSettingsSheet extends StatelessWidget {
  const AudioSettingsSheet({super.key});

  static const speeds = [0.5, 0.75, 1.0, 1.25, 1.5, 2.0];

  static Future<void> show(BuildContext context) {
    AnalyticsService().trackButtonTap('surah_detail', 'audio_settings_open');
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => ChangeNotifierProvider.value(
        value: context.read<QuranProvider>(),
        child: const AudioSettingsSheet(),
      ),
    );
  }

  /// "0.75x", "1x", "1.5x".
  static String speedLabel(double s) {
    final t = s.toString();
    return '${t.endsWith('.0') ? t.substring(0, t.length - 2) : t}x';
  }

  static String loopLabel(AppLocalizations l10n, QuranLoop loop) =>
      switch (loop) {
        QuranLoop.off => l10n.audioLoopOff,
        QuranLoop.ayah => l10n.audioLoopAyah,
        QuranLoop.surah1 => l10n.audioLoopSurahTimes(1),
        QuranLoop.surah2 => l10n.audioLoopSurahTimes(2),
        QuranLoop.surah3 => l10n.audioLoopSurahTimes(3),
        QuranLoop.infinite => l10n.audioLoopInfinite,
      };

  static IconData loopIcon(QuranLoop loop) => switch (loop) {
    QuranLoop.off => Icons.repeat_rounded,
    QuranLoop.ayah => Icons.repeat_one_rounded,
    QuranLoop.infinite => Icons.all_inclusive_rounded,
    _ => Icons.repeat_on_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = context.watch<QuranProvider>();
    final accent = AppColors.adaptiveAccent(context);
    final muted = AppColors.adaptiveSecondaryText(context);
    final inHifz = provider.hifz != null;

    Widget title(String text, IconData icon) => Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 10),
      child: Row(
        children: [
          AppIcon(icon, size: 18, color: accent),
          const SizedBox(width: 8),
          Text(
            text,
            style: AppTypography.body(
              context,
              size: 14,
              weight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );

    Widget seekButton(String label, IconData icon, Duration offset) => Expanded(
      child: OutlinedButton.icon(
        onPressed: () {
          AnalyticsService().trackButtonTap(
            'surah_detail',
            'audio_seek',
            params: {'seconds': offset.inSeconds},
          );
          provider.seekBy(offset);
        },
        icon: AppIcon(icon, size: 20),
        label: Text(label),
      ),
    );

    return SafeArea(
      child: ScrollFade(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.audioSettingsTitle,
                textAlign: TextAlign.center,
                style: AppTypography.body(
                  context,
                  size: 17,
                  weight: FontWeight.w900,
                ),
              ),
              title(l10n.audioSeek, Icons.fast_forward_rounded),
              Row(
                children: [
                  seekButton(
                    '10s',
                    Icons.replay_10_rounded,
                    const Duration(seconds: -10),
                  ),
                  const SizedBox(width: 8),
                  seekButton(
                    '5s',
                    Icons.replay_5_rounded,
                    const Duration(seconds: -5),
                  ),
                  const SizedBox(width: 8),
                  seekButton(
                    '5s',
                    Icons.forward_5_rounded,
                    const Duration(seconds: 5),
                  ),
                  const SizedBox(width: 8),
                  seekButton(
                    '10s',
                    Icons.forward_10_rounded,
                    const Duration(seconds: 10),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: () => provider.seek(Duration.zero),
                icon: const AppIcon(Icons.restart_alt_rounded),
                label: Text(l10n.audioRestartAyah),
              ),
              title(l10n.audioSpeed, Icons.speed_rounded),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final s in speeds)
                    ChoiceChip(
                      label: Text(speedLabel(s)),
                      selected: provider.playbackSpeed == s,
                      onSelected: (_) {
                        AnalyticsService().trackButtonTap(
                          'surah_detail',
                          'audio_speed',
                          params: {'speed': s},
                        );
                        provider.setSpeed(s);
                      },
                    ),
                ],
              ),
              title(l10n.audioRepeat, Icons.repeat_rounded),
              if (inHifz)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    l10n.audioRepeatHifzNote,
                    style: AppTypography.caption(context, color: muted),
                  ),
                ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final loop in QuranLoop.values)
                    ChoiceChip(
                      avatar: AppIcon(loopIcon(loop), size: 18),
                      label: Text(loopLabel(l10n, loop)),
                      selected: provider.loop == loop,
                      onSelected: inHifz
                          ? null
                          : (_) {
                              AnalyticsService().trackButtonTap(
                                'surah_detail',
                                'audio_loop',
                                params: {'mode': loop.name},
                              );
                              provider.setLoop(loop);
                            },
                    ),
                ],
              ),
              if (!inHifz && provider.loop.surahReplays > 0)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    l10n.audioLoopsLeft(provider.surahLoopsLeft),
                    style: AppTypography.caption(context, color: muted),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
