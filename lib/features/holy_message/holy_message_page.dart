import 'package:flutter/material.dart';

import '../../core/widgets/tool_page.dart' show ScreenSizedBackdrop;
import 'package:flutter/services.dart';

import '../../core/ads/ad_unit_ids.dart';
import '../../core/ads/base_banner_ad.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/holy_message_service.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/skin_backdrop.dart';
import '../../core/theme/skin_controller.dart';
import '../../language/generated/app_localizations.dart';
import 'holy_message_card.dart';
import '../../core/widgets/app_icon.dart';
import '../../core/widgets/base_app_bar.dart';
import '../../core/widgets/scroll_fade.dart';

/// Today's Islamic message, opened from the teaser popup or the Home
/// toolkit. No ad to get in; one banner at the bottom. Follows the skin.
class HolyMessagePage extends StatelessWidget {
  const HolyMessagePage({super.key, required this.messageIndex});

  final int messageIndex;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: SkinController.instance,
      builder: (context, _) {
        final skin = SkinController.current;
        final l10n = AppLocalizations.of(context);
        final message = HolyMessageService.messageAt(l10n, messageIndex);
        return Scaffold(
          backgroundColor: skin.background,
          body: Column(
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ScreenSizedBackdrop(child: SkinBackdropView(skin: skin)),
                    SafeArea(
                      bottom: false,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
                            child: Row(
                              children: [
                                const AppBackButton(),
                                Expanded(
                                  child: Text(
                                    l10n.holyMessage,
                                    textAlign: TextAlign.center,
                                    style: AppTypography.displayIslamic(
                                      color: skin.ink,
                                      size: 24,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  tooltip: MaterialLocalizations.of(
                                    context,
                                  ).copyButtonLabel,
                                  onPressed: () {
                                    AnalyticsService().trackButtonTap(
                                      'holy_message',
                                      'copy',
                                    );
                                    Clipboard.setData(
                                      ClipboardData(text: message),
                                    );
                                  },
                                  icon: AppIcon(
                                    Icons.copy_rounded,
                                    color: skin.text,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Center(
                              child: ScrollFade(
                                child: SingleChildScrollView(
                                  padding: const EdgeInsets.fromLTRB(
                                    22,
                                    12,
                                    22,
                                    24,
                                  ),
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      maxWidth: 420,
                                    ),
                                    child: HolyMessageCard(
                                      art:
                                          holyMessageArt[messageIndex %
                                              holyMessageArt.length],
                                      body: HadithText(message, size: 21),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                color: skin.background,
                child: const SafeArea(
                  top: false,
                  child: BaseBannerAd(
                    type: ScreenAds.holyMessage,
                    refreshEvery: BaseBannerAd.refreshInterval,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
