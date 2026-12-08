part of '../qibla_page.dart';

/// Islamic Qibla compass: the skin's bezel artwork stays still, its dial
/// artwork turns with the heading, and the Qibla needle with the Kaaba
/// medallion turns toward Mecca. See [CompassTheme].
extension _QiblaCompass on _QiblaPageState {
  static const double _dim = 300;
  static const double _scale = _dim / 320;

  Widget _buildCompass(double headingAngle, double qiblaAngle, bool isAligned) {
    // A compass picked or unlocked on the Skins page shows at once.
    return ListenableBuilder(
      listenable: SkinController.instance,
      builder: (context, _) =>
          _compassFace(headingAngle, qiblaAngle, isAligned),
    );
  }

  Widget _compassFace(double headingAngle, double qiblaAngle, bool isAligned) {
    final headingRad = headingAngle * (math.pi / 180);
    final qiblaRad = qiblaAngle * (math.pi / 180);
    const badge = 42 * _scale;
    final theme = SkinController.instance.compassTheme;
    final dial = _dim * theme.dialScale;

    return SizedBox(
      width: _dim,
      height: _dim,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Lift the medallion off the background.
          Container(
            width: _dim,
            height: _dim,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x80000000),
                  blurRadius: 22,
                  offset: Offset(0, 8),
                ),
              ],
            ),
          ),
          if (CompassEffects.has(theme, CompassEffectLayer.halo))
            CompassEffects(
              theme: theme,
              layer: CompassEffectLayer.halo,
              size: _dim,
              aligned: isAligned,
            ),
          Image.asset(
            theme.ringAsset,
            width: _dim,
            height: _dim,
            filterQuality: FilterQuality.medium,
            gaplessPlayback: true,
          ),

          // Dial artwork and cardinal letters follow the heading.
          TweenAnimationBuilder<double>(
            tween: Tween<double>(end: headingRad),
            duration: const Duration(milliseconds: 50),
            curve: Curves.linear,
            builder: (context, angle, child) =>
                Transform.rotate(angle: angle, child: child),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: dial,
                  height: dial,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Color(0x99000000), blurRadius: 8),
                    ],
                  ),
                  child: Image.asset(
                    theme.dialAsset,
                    width: dial,
                    height: dial,
                    filterQuality: FilterQuality.medium,
                    gaplessPlayback: true,
                  ),
                ),
                if (CompassEffects.has(theme, CompassEffectLayer.dial))
                  CompassEffects(
                    theme: theme,
                    layer: CompassEffectLayer.dial,
                    size: _dim,
                  ),
                CustomPaint(
                  size: const Size(_dim, _dim),
                  painter: CardinalBadgesPainter(theme: theme),
                ),
              ],
            ),
          ),
          if (CompassEffects.has(theme, CompassEffectLayer.bezel))
            CompassEffects(
              theme: theme,
              layer: CompassEffectLayer.bezel,
              size: _dim,
            ),

          // Rotating Qibla needle with the Kaaba medallion at its tip.
          TweenAnimationBuilder<double>(
            tween: Tween<double>(end: qiblaRad),
            duration: const Duration(milliseconds: 50),
            curve: Curves.linear,
            builder: (context, angle, child) => Transform.rotate(
              angle: angle,
              child: SizedBox(
                width: _dim,
                height: _dim,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(_dim, _dim),
                      painter: QiblaNeedlePainter(
                        isAligned: isAligned,
                        theme: theme,
                      ),
                    ),
                    Positioned(
                      top: _dim / 2 - 90 * _scale - badge / 2,
                      left: _dim / 2 - badge / 2,
                      child: Transform.rotate(
                        angle: -angle,
                        child: _kaabaBadge(badge, isAligned, theme),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Top overlay: glass sheen, heading marker and the centre hub.
          CustomPaint(
            size: const Size(_dim, _dim),
            painter: CompassGlassPainter(theme: theme),
          ),

          // Light on the glass and rim that follows the phone's tilt.
          TiltGlare(size: _dim, glassScale: theme.dialScale),
        ],
      ),
    );
  }

  Widget _kaabaBadge(double diameter, bool isAligned, CompassTheme theme) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFFFFDF8),
        border: Border.all(
          color: isAligned ? AppColors.successGreen : theme.metal.mid,
          width: 3,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x55000000),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Image.asset(
          'assets/images/icon/kaaba.webp',
          fit: BoxFit.contain,
          filterQuality: FilterQuality.high,
        ),
      ),
    );
  }
}
