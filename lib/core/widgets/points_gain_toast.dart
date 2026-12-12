import 'dart:async';

import 'package:flutter/material.dart';

import '../../language/generated/app_localizations.dart';
import '../constants/app_colors.dart';
import '../services/reward_points_service.dart';
import '../theme/skin_controller.dart';
import 'points_celebration.dart';

/// Wraps the app (MaterialApp.builder) and slides a small gold banner down
/// from the top whenever a daily task earns points, wherever the user is:
/// reading a surah, counting tasbih, marking prayers. The ad task has its
/// own full celebration, so it is skipped here.
class PointsGainToastHost extends StatefulWidget {
  const PointsGainToastHost({super.key, required this.child});

  final Widget child;

  @override
  State<PointsGainToastHost> createState() => _PointsGainToastHostState();
}

class _PointsGainToastHostState extends State<PointsGainToastHost>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  );
  StreamSubscription<DailyTask>? _sub;
  DailyTask? _task;
  int _total = 0;

  @override
  void initState() {
    super.initState();
    _sub = RewardPointsService.instance.earned.listen(_onEarned);
  }

  void _onEarned(DailyTask task) {
    if (task == DailyTask.watchAd || SkinController.instance.isPremium) {
      return;
    }
    setState(() {
      _task = task;
      _total = RewardPointsService.instance.balance;
    });
    _anim.forward(from: 0);
  }

  @override
  void dispose() {
    _sub?.cancel();
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        AnimatedBuilder(
          animation: _anim,
          builder: (context, _) {
            final task = _task;
            if (task == null || _anim.value == 0 || _anim.value == 1) {
              return const SizedBox.shrink();
            }
            final reduce = MediaQuery.disableAnimationsOf(context);
            final t = _anim.value * 3.2; // seconds
            // In 0.45s with a little overshoot, out over the last 0.35s.
            final inT = reduce
                ? 1.0
                : Curves.easeOutBack.transform((t / .45).clamp(0.0, 1.0));
            final outT = Curves.easeIn.transform(
              ((t - 2.85) / .35).clamp(0.0, 1.0),
            );
            final shown = (inT * (1 - outT));
            final top = MediaQuery.paddingOf(context).top + 8;
            return Positioned(
              top: top + (shown - 1) * 90,
              left: 16,
              right: 16,
              child: IgnorePointer(
                ignoring: outT > 0,
                child: Opacity(
                  opacity: (inT.clamp(0.0, 1.0) * (1 - outT)).toDouble(),
                  child: Center(
                    child: GestureDetector(
                      onTap: () {
                        if (_anim.value < .89) _anim.value = .89;
                      },
                      child: _Banner(
                        task: task,
                        total: _total,
                        shine: reduce
                            ? 1
                            : ((t - .3) / .9).clamp(0.0, 1.0).toDouble(),
                        turn: _anim.value,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({
    required this.task,
    required this.total,
    required this.shine,
    required this.turn,
  });

  final DailyTask task;
  final int total;
  final double shine;
  final double turn;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final gold = AppColors.softGold;
    final deep = AppColors.emerald;
    return Material(
      type: MaterialType.transparency,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 420),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(deep, Colors.black, .35)!,
              Color.lerp(deep, Colors.black, .6)!,
            ],
          ),
          border: Border.all(color: gold.withValues(alpha: .85), width: 1.3),
          boxShadow: [
            BoxShadow(
              color: gold.withValues(alpha: .35),
              blurRadius: 18,
              spreadRadius: -2,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: .35),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(21),
          child: CustomPaint(
            foregroundPainter: _ShinePainter(shine, gold),
            painter: _LatticePainter(gold),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 9, 16, 9),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox.square(
                    dimension: 40,
                    child: CustomPaint(
                      painter: PointsStarBadgePainter(
                        turn: turn,
                        gold: gold,
                        deep: deep,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.pointsGainToast(task.points, total),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Color.lerp(gold, Colors.white, .25),
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _taskText(l10n, task),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: .8),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _taskText(AppLocalizations l10n, DailyTask task) => switch (task) {
  DailyTask.prayers => l10n.pointsTaskPrayers,
  DailyTask.quran => l10n.pointsTaskQuran,
  DailyTask.tasbih => l10n.pointsTaskTasbih,
  DailyTask.azkar => l10n.pointsTaskAzkar,
  DailyTask.invite => l10n.pointsTaskInvite,
  DailyTask.watchAd => l10n.pointsCelebrateTitle,
};

/// Faint eight-pointed star lattice across the banner.
class _LatticePainter extends CustomPainter {
  _LatticePainter(this.gold);

  final Color gold;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = .7
      ..color = gold.withValues(alpha: .1);
    const step = 26.0;
    for (var y = 0.0; y < size.height + step; y += step) {
      for (var x = 0.0; x < size.width + step; x += step) {
        canvas.drawPath(rubElHizbPath(Offset(x, y), 8, 0), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_LatticePainter old) => old.gold != gold;
}

/// One light sweep across the banner as it lands.
class _ShinePainter extends CustomPainter {
  _ShinePainter(this.t, this.gold);

  final double t;
  final Color gold;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0 || t >= 1) return;
    final x = -80 + (size.width + 160) * Curves.easeInOut.transform(t);
    final rect = Rect.fromLTWH(x - 40, 0, 80, size.height);
    canvas.save();
    canvas.translate(x, size.height / 2);
    canvas.transform(Matrix4.skewX(-.35).storage);
    canvas.translate(-x, -size.height / 2);
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          colors: [
            Colors.white.withValues(alpha: 0),
            Color.lerp(gold, Colors.white, .6)!.withValues(alpha: .28),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(rect),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ShinePainter old) => old.t != t;
}
