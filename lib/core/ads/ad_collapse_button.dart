import 'package:flutter/material.dart';

import '../constants/app_icons.dart';
import 'ad_preloader.dart' show HomeNativeOverlayLayout;
import '../widgets/app_icon.dart';

/// The collapse button of the large native (Home, PrayerScreenAds), drawn in
/// a Stack over the ad. Level with the headline, in the room the template
/// and its shimmer keep at the end of the header row (headerEndInset), so it
/// covers none of the ad. It is there from the shimmer on, at the same
/// place, so nothing moves when the ad comes in.
class AdCollapseButton extends StatelessWidget {
  const AdCollapseButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: HomeNativeOverlayLayout.buttonTop,
      right: HomeNativeOverlayLayout.buttonRight,
      child: Semantics(
        button: true,
        label: MaterialLocalizations.of(context).closeButtonTooltip,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Container(
            width: HomeNativeOverlayLayout.buttonSize,
            height: HomeNativeOverlayLayout.buttonSize,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0x33111827)),
            ),
            child: const AppIcon(
              AppIcons.expandMore,
              color: Color(0xFF374151),
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}
