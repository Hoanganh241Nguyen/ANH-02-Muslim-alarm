import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../constants/app_icons.dart';
import 'app_glyphs.dart';

/// A drop-in [Icon] that draws the app's own glyph where there is one for
/// that Material icon, and the Material icon itself where there is none
/// (arrows, close, plus...) or where it is too small for the detail.
///
/// It stays an [Icon], so themes, buttons and `find.byIcon` treat it alike.
class AppIcon extends Icon {
  const AppIcon(
    super.icon, {
    super.key,
    super.size,
    super.color,
    super.weight,
    super.shadows,
    super.semanticLabel,
  });

  static const double _smallest = 13;

  static final Map<IconData, AppGlyph> _glyphs = {
    // Navigation and tools.
    AppIcons.mosque: AppGlyph.home,
    AppIcons.explore: AppGlyph.compass,
    Icons.explore_outlined: AppGlyph.compass,
    AppIcons.menuBook: AppGlyph.quran,
    Icons.auto_stories_rounded: AppGlyph.khatm,
    AppIcons.autoAwesome: AppGlyph.names,
    Icons.auto_awesome: AppGlyph.names,
    AppIcons.stars: AppGlyph.names,
    Icons.calendar_month_rounded: AppGlyph.calendar,
    Icons.calendar_today_rounded: AppGlyph.calendar,
    AppIcons.mail: AppGlyph.message,
    Icons.volunteer_activism_rounded: AppGlyph.azkar,
    AppIcons.history: AppGlyph.qada,
    AppIcons.ramadan: AppGlyph.ramadan,
    Icons.restaurant_menu_rounded: AppGlyph.fasting,
    AppIcons.gridView: AppGlyph.more,
    AppIcons.widgets: AppGlyph.more,
    AppIcons.factCheck: AppGlyph.tracker,
    Icons.checklist_rounded: AppGlyph.tracker,
    Icons.water_drop_rounded: AppGlyph.wudu,
    // The day.
    AppIcons.fajr: AppGlyph.fajr,
    AppIcons.wbSunny: AppGlyph.dhuhr,
    AppIcons.lightMode: AppGlyph.dhuhr,
    AppIcons.brightness7: AppGlyph.dhuhr,
    AppIcons.asr: AppGlyph.asr,
    AppIcons.wbTwilight: AppGlyph.maghrib,
    AppIcons.nightlightRound: AppGlyph.isha,
    AppIcons.darkMode: AppGlyph.isha,
    Icons.nights_stay_rounded: AppGlyph.isha,
    Icons.bedtime_rounded: AppGlyph.isha,
    // Duas and fasting days.
    Icons.alarm_rounded: AppGlyph.alarm,
    Icons.alarm_on_rounded: AppGlyph.alarm,
    Icons.campaign_rounded: AppGlyph.minaret,
    Icons.campaign_outlined: AppGlyph.minaret,
    Icons.account_balance_rounded: AppGlyph.mosque,
    Icons.home_rounded: AppGlyph.house,
    Icons.restaurant_rounded: AppGlyph.food,
    Icons.flight_takeoff_rounded: AppGlyph.travel,
    Icons.healing_rounded: AppGlyph.rain,
    Icons.replay_rounded: AppGlyph.renew,
    Icons.family_restroom_rounded: AppGlyph.family,
    Icons.elderly_rounded: AppGlyph.parents,
    Icons.spa_rounded: AppGlyph.patience,
    Icons.balance_rounded: AppGlyph.justice,
    Icons.eco_rounded: AppGlyph.rizq,
    Icons.school_rounded: AppGlyph.knowledge,
    Icons.today_rounded: AppGlyph.today,
    Icons.event_repeat_rounded: AppGlyph.today,
    Icons.landscape_rounded: AppGlyph.mountain,
    Icons.water_rounded: AppGlyph.waves,
    Icons.brightness_1_outlined: AppGlyph.fullMoon,
    Icons.celebration_rounded: AppGlyph.festive,
    Icons.do_not_disturb_on_rounded: AppGlyph.forbidden,
    AppIcons.block: AppGlyph.forbidden,
    // Everything else.
    Icons.smart_display_rounded: AppGlyph.video,
    Icons.ondemand_video_rounded: AppGlyph.video,
    Icons.lock_open_rounded: AppGlyph.unlock,
    Icons.record_voice_over_rounded: AppGlyph.voice,
    AppIcons.star: AppGlyph.rate,
    AppIcons.starRate: AppGlyph.rate,
    Icons.people_alt_rounded: AppGlyph.people,
    Icons.settings_rounded: AppGlyph.settings,
    AppIcons.palette: AppGlyph.theme,
    Icons.palette_outlined: AppGlyph.theme,
    Icons.workspace_premium_rounded: AppGlyph.premium,
    AppIcons.locationOn: AppGlyph.location,
    AppIcons.localFireDepartment: AppGlyph.flame,
    AppIcons.notifications: AppGlyph.bell,
    AppIcons.notificationsNone: AppGlyph.bell,
    AppIcons.notificationsActive: AppGlyph.bellRing,
    Icons.notifications_active_outlined: AppGlyph.bellRing,
    AppIcons.notificationsOff: AppGlyph.bellOff,
    AppIcons.search: AppGlyph.search,
    Icons.search: AppGlyph.search,
    AppIcons.bookmark: AppGlyph.bookmarkOn,
    AppIcons.bookmarkBorder: AppGlyph.bookmark,
    AppIcons.favorite: AppGlyph.favoriteOn,
    Icons.favorite_border_rounded: AppGlyph.favorite,
    AppIcons.playCircleFill: AppGlyph.play,
    Icons.play_circle_outline_rounded: AppGlyph.play,
    AppIcons.pauseCircleFilled: AppGlyph.pause,
    AppIcons.headphones: AppGlyph.audio,
    Icons.volume_up_rounded: AppGlyph.sound,
    AppIcons.download: AppGlyph.download,
    Icons.share_rounded: AppGlyph.share,
    Icons.ios_share_rounded: AppGlyph.share,
    AppIcons.lock: AppGlyph.lock,
    AppIcons.checkCircle: AppGlyph.done,
    AppIcons.offlinePin: AppGlyph.done,
    AppIcons.language: AppGlyph.language,
    AppIcons.accessTime: AppGlyph.clock,
    Icons.schedule_rounded: AppGlyph.clock,
    Icons.card_giftcard_rounded: AppGlyph.gift,
    AppIcons.info: AppGlyph.info,
    Icons.info_outline_rounded: AppGlyph.info,
    Icons.cloud_off_rounded: AppGlyph.offline,
    Icons.wifi_off_rounded: AppGlyph.offline,
  };

  @override
  Widget build(BuildContext context) {
    final glyph = _glyphs[icon];
    final theme = IconTheme.of(context);
    final box = size ?? theme.size ?? 24;
    if (glyph == null || box < _smallest) return super.build(context);
    final tint = color ?? theme.color ?? const Color(0xFF000000);
    return Semantics(
      label: semanticLabel,
      child: ExcludeSemantics(
        child: GlyphIcon(
          glyph,
          size: box,
          color: tint.withValues(alpha: tint.a * (theme.opacity ?? 1)),
          shadows: shadows ?? theme.shadows,
        ),
      ),
    );
  }
}

/// One of the app's own glyphs, in a single colour.
class GlyphIcon extends StatelessWidget {
  const GlyphIcon(
    this.glyph, {
    super.key,
    required this.color,
    this.size = 24,
    this.shadows,
  });

  final AppGlyph glyph;
  final Color color;
  final double size;
  final List<Shadow>? shadows;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _GlyphPainter(glyph, color, size, shadows)),
  );
}

class _GlyphPainter extends CustomPainter {
  const _GlyphPainter(this.glyph, this.color, this.extent, this.shadows);

  final AppGlyph glyph;
  final Color color;

  /// Kept, in the middle, when a parent stretches the icon's box.
  final double extent;
  final List<Shadow>? shadows;

  static const double _grid = 48;
  static final Map<AppGlyph, List<(GlyphRole, Path)>> _parsed = {};

  @override
  void paint(Canvas canvas, Size size) {
    final scale = extent / _grid;
    canvas.save();
    canvas.translate((size.width - extent) / 2, (size.height - extent) / 2);
    // Every shape and stroke overlaps another, so a see-through colour is put
    // on the finished drawing, not on each part.
    final box = (Offset.zero & Size.square(extent)).inflate(extent * .5);
    for (final shadow in shadows ?? const <Shadow>[]) {
      canvas.saveLayer(
        box,
        Paint()
          ..colorFilter = ColorFilter.mode(shadow.color, BlendMode.srcIn)
          ..imageFilter = ui.ImageFilter.blur(
            sigmaX: shadow.blurSigma,
            sigmaY: shadow.blurSigma,
            tileMode: TileMode.decal,
          ),
      );
      canvas.translate(shadow.offset.dx, shadow.offset.dy);
      _draw(canvas, scale, const Color(0xFF000000));
      canvas.restore();
    }
    if (color.a == 1) {
      _draw(canvas, scale, color);
    } else {
      canvas.saveLayer(
        box,
        Paint()..color = Color.from(alpha: color.a, red: 0, green: 0, blue: 0),
      );
      _draw(canvas, scale, color.withValues(alpha: 1));
      canvas.restore();
    }
    canvas.restore();
  }

  void _draw(Canvas canvas, double scale, Color ink) {
    final parts = _parsed[glyph] ??= [
      for (final (role, d) in glyphPaths[glyph]!) (role, _path(d)),
    ];
    final holes = parts.any(
      (p) => p.$1 == GlyphRole.cut || p.$1 == GlyphRole.slash,
    );
    // Lines thinner than a pixel and a bit turn grey.
    final px = scale * _grid;
    final weight = px < 18 ? 1.22 : (px < 22 ? 1.1 : 1.0);

    canvas.save();
    canvas.scale(scale);
    if (holes) {
      canvas.saveLayer(const Rect.fromLTWH(-2, -2, 52, 52), Paint());
    }
    void fill(Path path, [double alpha = 1]) =>
        canvas.drawPath(path, Paint()..color = ink.withValues(alpha: alpha));
    void stroke(Path path, double width, {bool erase = false}) =>
        canvas.drawPath(
          path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = width * weight
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round
            ..color = ink
            ..blendMode = erase ? BlendMode.clear : BlendMode.srcOver,
        );
    for (final (role, path) in parts) {
      switch (role) {
        case GlyphRole.soft:
          fill(path, .2);
        case GlyphRole.dark:
          fill(path, .38);
        case GlyphRole.edge || GlyphRole.body:
          fill(path, .2);
          stroke(path, 2.8);
        case GlyphRole.line:
          stroke(path, 2.8);
        case GlyphRole.thin:
          stroke(path, 1.7);
        case GlyphRole.bold:
          stroke(path, 3.8);
        case GlyphRole.solid || GlyphRole.gem || GlyphRole.free:
          fill(path);
        case GlyphRole.on:
          path.fillType = PathFillType.evenOdd;
          fill(path);
          stroke(path, 2.8);
        case GlyphRole.cut:
          stroke(path, 2.6, erase: true);
        case GlyphRole.slash:
          stroke(path, 8.6, erase: true);
          stroke(path, 3.4);
      }
    }
    if (holes) canvas.restore();
    canvas.restore();
  }

  /// Reads the SVG commands the generator writes: M L H V C A a Z.
  static Path _path(String d) {
    final path = Path();
    var at = Offset.zero;
    var start = Offset.zero;
    for (final m in RegExp(r'([MLHVCAaZ])([^MLHVCAaZ]*)').allMatches(d)) {
      final v = [
        for (final n in RegExp(r'-?\d*\.?\d+').allMatches(m[2]!))
          double.parse(n[0]!),
      ];
      switch (m[1]!) {
        case 'M':
          start = at = Offset(v[0], v[1]);
          path.moveTo(at.dx, at.dy);
        case 'L':
          at = Offset(v[0], v[1]);
          path.lineTo(at.dx, at.dy);
        case 'H':
          at = Offset(v[0], at.dy);
          path.lineTo(at.dx, at.dy);
        case 'V':
          at = Offset(at.dx, v[0]);
          path.lineTo(at.dx, at.dy);
        case 'C':
          path.cubicTo(v[0], v[1], v[2], v[3], v[4], v[5]);
          at = Offset(v[4], v[5]);
        case 'A' || 'a':
          final to = Offset(v[5], v[6]);
          at = m[1] == 'a' ? at + to : to;
          path.arcToPoint(
            at,
            radius: Radius.elliptical(v[0], v[1]),
            rotation: v[2],
            largeArc: v[3] == 1,
            clockwise: v[4] == 1,
          );
        case 'Z':
          path.close();
          at = start;
      }
    }
    return path;
  }

  @override
  bool shouldRepaint(_GlyphPainter old) =>
      old.glyph != glyph ||
      old.color != color ||
      old.extent != extent ||
      old.shadows != shadows;
}
