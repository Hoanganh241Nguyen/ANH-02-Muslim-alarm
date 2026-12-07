import 'dart:async';

import 'package:flutter/material.dart';

import '../constants/app_icons.dart';
import '../../injection_container.dart';
import '../services/remote_config_service.dart';
import 'ad_policy.dart';
import 'base_native_ad.dart';
import 'ad_unit_ids.dart';

class NativeFullscreenAdPage extends StatefulWidget {
  final Widget nextScreen;

  const NativeFullscreenAdPage({super.key, required this.nextScreen});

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
    // `native_fullscreen_load_timeout_ms`: an ad that has not loaded by then
    // is dropped, so it never pops up late over the screen being used.
    final timeout = sl<RemoteConfigService>().nativeFullscreenLoadTimeoutMs;
    if (timeout > 0) {
      _loadTimer = Timer(Duration(milliseconds: timeout), () {
        if (!_adLoaded) _closeAd();
      });
    }
  }

  void _onLoaded() {
    if (!mounted || _adLoaded || _adClosed) return;
    _loadTimer?.cancel();
    AdPolicy.instance.record(FullscreenAd.interSplash);
    setState(() => _adLoaded = true);
    // The close button appears `native_fullscreen_close_delay_ms` after the
    // ad is on screen.
    final delay = sl<RemoteConfigService>().nativeFullscreenCloseDelayMs;
    _closeTimer = Timer(Duration(milliseconds: delay), () {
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
          Positioned.fill(child: widget.nextScreen),
          if (!_adClosed)
            Positioned.fill(
              child: BaseNativeAd(
                type: ScreenAds.nativeFullscreen,
                height: double.infinity,
                decoration: const BoxDecoration(color: Color(0xFF111827)),
                showPlaceholder: false,
                onLoaded: _onLoaded,
                onUnavailable: _closeAd,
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
                        child: Icon(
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
