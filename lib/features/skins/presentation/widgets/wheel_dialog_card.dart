import 'package:flutter/material.dart';

import '../../../../core/widgets/art_card.dart' show OnArt;
import '../../../holy_message/holy_message_card.dart';
import '../../../../core/widgets/scroll_fade.dart';

/// The wheel's dialogs: a picture, a heading, a title and a line under it in
/// a fine gold frame. [actions] stay put, the rest scrolls on short screens.
class WheelDialogCard extends StatelessWidget {
  const WheelDialogCard({
    super.key,
    required this.picture,
    required this.heading,
    required this.title,
    required this.body,
    required this.actions,
  });

  final Widget picture;
  final String heading;
  final String title;
  final String body;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    const radius = 30.0;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFFEDBE), Color(0xFF9C7A35), OnArt.gold],
              stops: [0, .55, 1],
            ),
            boxShadow: [
              BoxShadow(
                color: OnArt.gold.withValues(alpha: .16),
                blurRadius: 44,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(1.6),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(radius - 1.6),
              child: ColoredBox(
                color: OnArt.base,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: ScrollFade(
                        top: false,
                        bottom: true,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(24, 24, 24, 4),
                          child: Column(
                            children: [
                              picture,
                              const SizedBox(height: 18),
                              HolyMessageHeading(heading),
                              const SizedBox(height: 10),
                              Text(
                                title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: OnArt.title,
                                  fontSize: 21,
                                  height: 1.3,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                body,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: OnArt.caption,
                                  fontSize: 14,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                      child: Row(
                        children: [
                          for (final (i, action) in actions.indexed) ...[
                            if (i > 0) const SizedBox(width: 12),
                            Expanded(child: action),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
