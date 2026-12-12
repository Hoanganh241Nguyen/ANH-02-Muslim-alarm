import 'dart:async';

import 'package:flutter/material.dart';

import '../constants/app_icons.dart';
import '../services/remote_config_service.dart';
import 'ad_policy.dart';
import 'base_native_ad.dart';
import 'ad_unit_ids.dart';
import '../widgets/app_icon.dart';

class NativeFullscreenAdPage extends StatefulWidget {
  const NativeFullscreenAdPage({
    super.key,
    required this.nextScreen,
    this.type = ScreenAds.nativeFullscreen,
    this.countedAs = FullscreenAd.interSplash,
    this.buildBehind = true,
  });

  final Widget nextScreen;
  final ScreenAds type;

  /// Which of AdPolicy's counts it adds to.
  final FullscreenAd countedAs;

  /// Whether [nextScreen] gets ready under the ad. Not when it has natives of
  /// its own that would show unseen (onboarding): it then opens on closing.
  final bool buildBehind;

  @override
  State<NativeFullscreenAdPage> createState() => _NativeFullscreenAdPageState();
}

class _NativeFullscreenAdPageState extends State<NativeFullscreenAdPage> {
  bool _adClosed = false;
  bool _adLoaded = false;
  bool _canClose = false;
  Timer? _closeTimer;
  Timer? _loadTimer;

  @override
  void initState() {
    super.initState();
    // An ad that has not loaded by then is dropped, so it never pops up late
    // over the screen being used.
    _loadTimer = Timer(RemoteConfigService.nativeFullscreenLoadTimeout, () {
      if (!_adLoaded) _closeAd();
    });
  }

  void _onLoaded() {
    if (!mounted || _adLoaded || _adClosed) return;
    _loadTimer?.cancel();
    AdPolicy.instance.record(widget.countedAs);
    setState(() => _adLoaded = true);
    // The close button appears a little after the ad is on screen.
    _closeTimer = Timer(RemoteConfigService.nativeFullscreenCloseDelay, () {
      if (mounted) setState(() => _canClose = true);
    });
  }

  @override
  void dispose() {
    _closeTimer?.cancel();
    _loadTimer?.cancel();
    super.dispose();
  }

  void _closeAd() {
    if (_adClosed || !mounted) return;
    setState(() => _adClosed = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          if (widget.buildBehind || _adClosed)
            Positioned.fill(child: widget.nextScreen),
          if (!_adClosed)
            Positioned.fill(
              child: BaseNativeAd(
                type: widget.type,
                height: double.infinity,
                decoration: const BoxDecoration(color: Color(0xFF111827)),
                showPlaceholder: false,
                onLoaded: _onLoaded,
                // Can be called while the slot is being built (gone offline).
                onUnavailable: () => WidgetsBinding.instance
                    .addPostFrameCallback((_) => _closeAd()),
              ),
            ),
          if (!_adClosed && _adLoaded && _canClose)
            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Material(
                    color: Colors.black.withValues(alpha: .48),
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: _closeAd,
                      child: const SizedBox(
                        width: 28,
                        height: 28,
                        child: AppIcon(
                          AppIcons.close,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
