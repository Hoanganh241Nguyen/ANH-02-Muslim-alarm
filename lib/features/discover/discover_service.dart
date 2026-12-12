import 'package:flutter/foundation.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../core/widgets/app_glyphs.dart';
import '../../language/generated/app_localizations.dart';
import '../home/domain/entities/prayer_time.dart';
import '../home/presentation/widgets/home_prayer_timeline.dart';

/// What the dialog can be about. The timed ones come first and only show in
/// their own hours; the rest fit any time of day.
enum DiscoverTopic {
  ramadan('ramadan', AppGlyph.ramadan, timed: true),
  beforePrayer('qibla', AppGlyph.qibla, timed: true),
  afterPrayer('tasbih', AppGlyph.tasbih, timed: true),
  friday('quran', AppGlyph.quran, timed: true),
  morning('azkar', AppGlyph.fajr, timed: true),
  evening('azkar', AppGlyph.maghrib, timed: true),
  sleep('azkar', AppGlyph.isha, timed: true),
  lateNight('quran', AppGlyph.quran, timed: true),
  fastMonday('fasting', AppGlyph.fasting, timed: true),
  fastThursday('fasting', AppGlyph.fasting, timed: true),
  quran('quran', AppGlyph.quran),
  names('names', AppGlyph.names),
  tasbih('tasbih', AppGlyph.tasbih),
  khatm('khatm', AppGlyph.khatm),
  gallery('gallery', AppGlyph.gallery),
  calendar('calendar', AppGlyph.calendar);

  const DiscoverTopic(this.tool, this.glyph, {this.timed = false});

  /// The Home tool its button opens (HomeDailyToolkit.openTool).
  final String tool;
  final AppGlyph glyph;
  final bool timed;
}

/// A topic picked for this moment; [prayer] for those around a prayer.
class DiscoverPick {
  const DiscoverPick(this.topic, {this.prayer});

  final DiscoverTopic topic;
  final PrayerType? prayer;

  String message(AppLocalizations l10n) {
    final name = prayer == null
        ? ''
        : HomePrayerTimeline.prayerName(l10n, prayer!);
    return switch (topic) {
      DiscoverTopic.ramadan => l10n.discoverRamadan,
      DiscoverTopic.beforePrayer => l10n.discoverBeforePrayer(name),
      DiscoverTopic.afterPrayer => l10n.discoverAfterPrayer(name),
      DiscoverTopic.friday => l10n.discoverFriday,
      DiscoverTopic.morning => l10n.discoverMorning,
      DiscoverTopic.evening => l10n.discoverEvening,
      DiscoverTopic.sleep => l10n.discoverSleep,
      DiscoverTopic.lateNight => l10n.discoverLateNight,
      DiscoverTopic.fastMonday => l10n.discoverFastMonday,
      DiscoverTopic.fastThursday => l10n.discoverFastThursday,
      DiscoverTopic.quran => l10n.discoverQuran,
      DiscoverTopic.names => l10n.discoverNames,
      DiscoverTopic.tasbih => l10n.discoverTasbih,
      DiscoverTopic.khatm => l10n.discoverKhatm,
      DiscoverTopic.gallery => l10n.discoverGallery,
      DiscoverTopic.calendar => l10n.discoverCalendar,
    };
  }

  String toolName(AppLocalizations l10n) => switch (topic.tool) {
    'ramadan' => l10n.ramadanTitle,
    'qibla' => l10n.qibla,
    'tasbih' => l10n.tasbih,
    'azkar' => l10n.azkarTitle,
    'fasting' => l10n.toolkitFasting,
    'names' => l10n.namesOfAllah,
    'khatm' => l10n.toolkitKhatm,
    'gallery' => l10n.galleryTitle,
    'calendar' => l10n.islamicCalendar,
    _ => l10n.quran,
  };
}

/// Picks what the dialog shown on each app open is about, so its words fit
/// the moment. Rules and test cases: docs/discover_dialog.md.
class DiscoverService {
  DiscoverService._();
  static final DiscoverService instance = DiscoverService._();

  static const String _boxName = 'discover';
  static const String _kMessageDay = 'message_day';

  /// How close to a prayer counts as "before" and "after" it.
  static const _before = Duration(minutes: 40);
  static const _after = Duration(minutes: 40);

  Box? _box;

  Future<void> _open() async {
    try {
      _box ??= await Hive.openBox(_boxName);
    } catch (e) {
      debugPrint('[Discover] $e');
    }
  }

  static String _day(DateTime t) => '${t.year}-${t.month}-${t.day}';

  /// Whether today's message may be announced on this open: once a day, so
  /// the other opens are about the app's features.
  Future<bool> takeMessageTurn(DateTime now) async {
    await _open();
    if (_box?.get(_kMessageDay) == _day(now)) return false;
    await _box?.put(_kMessageDay, _day(now));
    return true;
  }

  /// Everything that fits [now]. Today's [times] give the hours; without them
  /// (no place known yet) ordinary clock hours do, and nothing is said about
  /// a prayer being close.
  static List<DiscoverPick> fitting(DateTime now, List<PrayerTime> times) {
    DateTime at(PrayerType type, int hour, int minute) =>
        times.where((t) => t.type == type).firstOrNull?.time ??
        DateTime(now.year, now.month, now.day, hour, minute);
    final fajr = at(PrayerType.fajr, 5, 0);
    final dhuhr = at(PrayerType.dhuhr, 12, 0);
    final asr = at(PrayerType.asr, 15, 30);
    final maghrib = at(PrayerType.maghrib, 18, 0);
    final isha = at(PrayerType.isha, 19, 30);
    bool between(DateTime from, DateTime to) =>
        !now.isBefore(from) && now.isBefore(to);

    final next = times.where((t) => t.time.isAfter(now)).firstOrNull;
    final last = times.where((t) => !t.time.isAfter(now)).lastOrNull;
    final ramadan = HijriCalendar.fromDate(now).hMonth == 9;
    final afterAsr = !now.isBefore(asr);

    return [
      if (ramadan) const DiscoverPick(DiscoverTopic.ramadan),
      if (next != null && next.time.difference(now) <= _before)
        DiscoverPick(DiscoverTopic.beforePrayer, prayer: next.type),
      if (last != null && now.difference(last.time) <= _after)
        DiscoverPick(DiscoverTopic.afterPrayer, prayer: last.type),
      if (now.weekday == DateTime.friday && between(fajr, maghrib))
        const DiscoverPick(DiscoverTopic.friday),
      if (between(fajr, dhuhr)) const DiscoverPick(DiscoverTopic.morning),
      // Until bedtime: then the sleep azkar take over.
      if (between(asr, isha)) const DiscoverPick(DiscoverTopic.evening),
      if (!now.isBefore(isha) || now.hour < 1 && now.isBefore(fajr))
        const DiscoverPick(DiscoverTopic.sleep),
      if (now.hour >= 1 && now.isBefore(fajr))
        const DiscoverPick(DiscoverTopic.lateNight),
      // Everyone fasts in Ramadan; the two Eids fall on their own days.
      if (!ramadan && afterAsr && now.weekday == DateTime.sunday)
        const DiscoverPick(DiscoverTopic.fastMonday),
      if (!ramadan && afterAsr && now.weekday == DateTime.wednesday)
        const DiscoverPick(DiscoverTopic.fastThursday),
      for (final topic in DiscoverTopic.values)
        if (!topic.timed) DiscoverPick(topic),
    ];
  }

  /// The one to show now. First the timed topics not seen today, then the one
  /// not seen for the longest. Remembers it, so the next open brings another.
  Future<DiscoverPick> next(DateTime now, List<PrayerTime> times) async {
    await _open();
    int seen(DiscoverPick p) => (_box?.get(p.topic.name) as int?) ?? 0;
    final today = DateTime(now.year, now.month, now.day).millisecondsSinceEpoch;
    final picks = fitting(now, times);
    final fresh = picks.where((p) => p.topic.timed && seen(p) < today);
    final pick =
        fresh.firstOrNull ??
        picks.reduce((best, p) => seen(p) < seen(best) ? p : best);
    await _box?.put(pick.topic.name, now.millisecondsSinceEpoch);
    return pick;
  }
}
