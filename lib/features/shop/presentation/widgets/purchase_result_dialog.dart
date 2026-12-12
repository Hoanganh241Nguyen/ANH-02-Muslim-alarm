import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../../core/widgets/app_icon.dart';

enum PurchaseResultKind { success, restored, failed }

/// What the user picked in the result dialog.
enum PurchaseResultAction { primary, dismissed }

/// One line of what the purchase unlocked, shown as a ticked row.
typedef PurchasePerk = (IconData icon, String label);

/// Result of a purchase: a celebration with what was unlocked, or a calm
/// failure that says no money was taken and offers to try again.
///
/// Returns [PurchaseResultAction.primary] when the main button was tapped
/// ([primaryLabel], or "Try again" for a failure).
Future<PurchaseResultAction> showPurchaseResultDialog(
  BuildContext context, {
  required PurchaseResultKind kind,
  required String productTitle,
  List<PurchasePerk> perks = const [],
  String? primaryLabel,
  String? errorDetail,
}) async {
  HapticFeedback.mediumImpact();
  final result = await showGeneralDialog<PurchaseResultAction>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withValues(alpha: .6),
    transitionDuration: const Duration(milliseconds: 360),
    pageBuilder: (_, _, _) => _PurchaseResultDialog(
      kind: kind,
      productTitle: productTitle,
      perks: perks,
      primaryLabel: primaryLabel,
      errorDetail: errorDetail,
    ),
    transitionBuilder: (context, animation, _, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeIn,
      );
      return FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween(begin: .88, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
  return result ?? PurchaseResultAction.dismissed;
}

class _PurchaseResultDialog extends StatefulWidget {
  const _PurchaseResultDialog({
    required this.kind,
    required this.productTitle,
    required this.perks,
    this.primaryLabel,
    this.errorDetail,
  });

  final PurchaseResultKind kind;
  final String productTitle;
  final List<PurchasePerk> perks;
  final String? primaryLabel;
  final String? errorDetail;

  @override
  State<_PurchaseResultDialog> createState() => _PurchaseResultDialogState();
}

class _PurchaseResultDialogState extends State<_PurchaseResultDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..forward();

  bool get _failed => widget.kind == PurchaseResultKind.failed;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _pop(PurchaseResultAction action) => Navigator.of(context).pop(action);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final gold = AppColors.softGold;
    const danger = Color(0xFFFF6B6B);
    final tone = _failed ? danger : gold;

    final title = switch (widget.kind) {
      PurchaseResultKind.success => l10n.iapSuccessTitle,
      PurchaseResultKind.restored => l10n.iapRestoredTitle,
      PurchaseResultKind.failed => l10n.iapFailedTitle,
    };
    final body = switch (widget.kind) {
      PurchaseResultKind.success => l10n.iapSuccessBody(widget.productTitle),
      PurchaseResultKind.restored => l10n.iapRestoredBody(widget.productTitle),
      PurchaseResultKind.failed => l10n.iapFailedBody,
    };
    final primary = _failed
        ? l10n.tryAgain
        : (widget.primaryLabel ??
              MaterialLocalizations.of(context).okButtonLabel);
    final secondary = _failed
        ? l10n.close
        : (widget.primaryLabel != null
              ? MaterialLocalizations.of(context).okButtonLabel
              : null);

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 328,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.fromLTRB(24, 30, 24, 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: _failed
                  ? [
                      Color.alphaBlend(
                        danger.withValues(alpha: .10),
                        AppColors.darkSurface,
                      ),
                      AppColors.darkBackground,
                    ]
                  : [AppColors.emerald, AppColors.darkBackground],
            ),
            border: Border.all(color: tone.withValues(alpha: .35)),
            boxShadow: [
              BoxShadow(
                color: tone.withValues(alpha: .2),
                blurRadius: 44,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ResultBadge(
                animation: _controller,
                failed: _failed,
                color: tone,
              ),
              const SizedBox(height: 20),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                body,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: .82),
                  fontSize: 14,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (!_failed && widget.perks.isNotEmpty) ...[
                const SizedBox(height: 18),
                _PerksCard(
                  perks: widget.perks,
                  animation: _controller,
                  color: gold,
                ),
              ],
              if (_failed && (widget.errorDetail?.isNotEmpty ?? false)) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .06),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    widget.errorDetail!,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: .5),
                      fontSize: 11.5,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: () => _pop(PurchaseResultAction.primary),
                icon: AppIcon(
                  _failed ? AppIcons.refresh : AppIcons.checkCircle,
                  size: 20,
                ),
                label: Text(primary),
                style: FilledButton.styleFrom(
                  backgroundColor: tone,
                  foregroundColor: _failed
                      ? Colors.white
                      : AppColors.darkBackground,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              if (secondary != null)
                TextButton(
                  onPressed: () => _pop(PurchaseResultAction.dismissed),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white.withValues(alpha: .75),
                    minimumSize: const Size(double.infinity, 44),
                  ),
                  child: Text(
                    secondary,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Colors.white.withValues(alpha: .75),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              else
                const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

/// Big round badge: a check that draws itself under a burst of sparkles
/// for success, or a shaking exclamation for a failure.
class _ResultBadge extends StatelessWidget {
  const _ResultBadge({
    required this.animation,
    required this.failed,
    required this.color,
  });

  final Animation<double> animation;
  final bool failed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final t = animation.value;
        final pop = Curves.elasticOut.transform((t / .6).clamp(0.0, 1.0));
        // A short shake, fading out, for the failure badge.
        final shake = failed && t < .5
            ? math.sin(t * math.pi * 10) * 7 * (1 - t / .5)
            : 0.0;
        return SizedBox(
          width: 150,
          height: 112,
          child: CustomPaint(
            painter: failed ? null : _BurstPainter(progress: t, color: color),
            child: Center(
              child: Transform.translate(
                offset: Offset(shake, 0),
                child: Transform.scale(
                  scale: .4 + .6 * pop,
                  child: Container(
                    width: 92,
                    height: 92,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          color.withValues(alpha: .32),
                          color.withValues(alpha: .08),
                        ],
                      ),
                      border: Border.all(
                        color: color.withValues(alpha: .7),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: color.withValues(alpha: .35),
                          blurRadius: 30,
                        ),
                      ],
                    ),
                    child: failed
                        ? AppIcon(
                            Icons.priority_high_rounded,
                            color: color,
                            size: 48,
                          )
                        : CustomPaint(
                            painter: _CheckPainter(
                              progress: Curves.easeOutCubic.transform(
                                ((t - .15) / .45).clamp(0.0, 1.0),
                              ),
                              color: color,
                            ),
                          ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CheckPainter extends CustomPainter {
  _CheckPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final w = size.width;
    final path = Path()
      ..moveTo(w * .28, w * .52)
      ..lineTo(w * .44, w * .67)
      ..lineTo(w * .73, w * .36);
    final metric = path.computeMetrics().first;
    canvas.drawPath(
      metric.extractPath(0, metric.length * progress),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_CheckPainter old) =>
      old.progress != progress || old.color != color;
}

/// Sparkles and dots flying out from the badge, then fading.
class _BurstPainter extends CustomPainter {
  _BurstPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final t = ((progress - .2) / .8).clamp(0.0, 1.0);
    if (t <= 0 || t >= 1) return;
    final center = size.center(Offset.zero);
    final eased = Curves.easeOutCubic.transform(t);
    final fade = 1 - Curves.easeIn.transform(t);
    const count = 12;
    for (var i = 0; i < count; i++) {
      final angle = i / count * math.pi * 2 - math.pi / 2;
      final far = i.isEven ? 70.0 : 56.0;
      final r = 46 + (far - 46) * eased;
      final p = center + Offset(math.cos(angle), math.sin(angle)) * r;
      final paint = Paint()
        ..color = (i % 3 == 0 ? Colors.white : color).withValues(
          alpha: fade * .9,
        );
      if (i.isEven) {
        _sparkle(canvas, p, 5.5 * (1 - t * .4), paint);
      } else {
        canvas.drawCircle(p, 2.6 * (1 - t * .5), paint);
      }
    }
  }

  void _sparkle(Canvas canvas, Offset c, double r, Paint paint) {
    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx + r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx - r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - r)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_BurstPainter old) =>
      old.progress != progress || old.color != color;
}

/// What was unlocked, each row sliding in after the last.
class _PerksCard extends StatelessWidget {
  const _PerksCard({
    required this.perks,
    required this.animation,
    required this.color,
  });

  final List<PurchasePerk> perks;
  final Animation<double> animation;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: .2)),
      ),
      child: Column(
        children: [
          for (var i = 0; i < perks.length; i++)
            AnimatedBuilder(
              animation: animation,
              builder: (context, child) {
                final start = .35 + i * .12;
                final t = Curves.easeOutCubic.transform(
                  ((animation.value - start) / .35).clamp(0.0, 1.0),
                );
                return Opacity(
                  opacity: t,
                  child: Transform.translate(
                    offset: Offset(0, 10 * (1 - t)),
                    child: child,
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color.withValues(alpha: .14),
                      ),
                      child: AppIcon(perks[i].$1, color: color, size: 17),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        perks[i].$2,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    AppIcon(AppIcons.checkCircle, color: color, size: 19),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
