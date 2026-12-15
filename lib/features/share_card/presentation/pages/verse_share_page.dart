import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../core/widgets/scroll_fade.dart';

/// What gets drawn on a share card: an ayah or a dua.
class VerseShareContent {
  const VerseShareContent({
    required this.arabic,
    this.transliteration = '',
    this.translation = '',
    required this.reference,
  });

  final String arabic;
  final String transliteration;
  final String translation;

  /// "Al-Baqarah 2:255" or the dua's source.
  final String reference;

  String get plainText => [
    arabic,
    if (translation.isNotEmpty) translation,
    '— $reference',
  ].join('\n\n');
}

class _CardBackground {
  const _CardBackground.gradient(this.colors) : asset = null;
  const _CardBackground.image(this.asset) : colors = null;

  final List<Color>? colors;
  final String? asset;
}

const _backgrounds = <_CardBackground>[
  _CardBackground.gradient([Color(0xFF0F3D33), Color(0xFF1F6F5C)]),
  _CardBackground.gradient([Color(0xFF1B1A3A), Color(0xFF4B3B8F)]),
  _CardBackground.gradient([Color(0xFF2B1D0E), Color(0xFF8A6427)]),
  _CardBackground.gradient([Color(0xFF0B1E33), Color(0xFF235A8C)]),
  _CardBackground.image('assets/images/skins/bg_medina.webp'),
  _CardBackground.image('assets/images/skins/bg_andalus.webp'),
  _CardBackground.image('assets/images/skins/bg_isfahan.webp'),
  _CardBackground.image('assets/images/skins/bg_desert.webp'),
  _CardBackground.image('assets/images/skins/bg_amethyst.webp'),
  _CardBackground.image('assets/images/skins/bg_onyx_gold.webp'),
  _CardBackground.image('assets/images/skins/bg_ramadan.webp'),
];

/// Lets the user style a verse/dua card and share or save it as a PNG.
class VerseSharePage extends StatefulWidget {
  const VerseSharePage({super.key, required this.content});

  final VerseShareContent content;

  static Future<void> open(BuildContext context, VerseShareContent content) {
    return Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => VerseSharePage(content: content)));
  }

  @override
  State<VerseSharePage> createState() => _VerseSharePageState();
}

class _VerseSharePageState extends State<VerseSharePage> {
  final _cardKey = GlobalKey();
  int _bg = 0;
  bool _showTranslation = true;
  bool _showTranslit = false;
  bool _busy = false;

  VerseShareContent get _c => widget.content;

  Future<File?> _render() async {
    final boundary =
        _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    if (bytes == null) return null;
    final dir = await getTemporaryDirectory();
    final file = File(
      '${dir.path}/quran_pro_${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
    return file;
  }

  Future<void> _share() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final file = await _render();
      if (file == null) return;
      await SharePlus.instance.share(
        ShareParams(files: [XFile(file.path)], text: _c.plainText),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save() async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    var ok = false;
    try {
      if (await Gal.hasPermission(toAlbum: true) ||
          await Gal.requestPermission(toAlbum: true)) {
        final file = await _render();
        if (file != null) {
          await Gal.putImage(file.path, album: 'Quran Pro');
          ok = true;
        }
      }
    } catch (_) {
      ok = false;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    messenger.showSnackBar(
      SnackBar(content: Text(ok ? l10n.gallerySaved : l10n.gallerySaveFailed)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        leadingWidth: AppBackButton.barWidth,
        leading: const AppBackButton(),
        title: Text(l10n.shareImageTitle),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: ScrollFade(
                  bottom: true,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: RepaintBoundary(
                      key: _cardKey,
                      child: _ShareCard(
                        content: _c,
                        background: _backgrounds[_bg],
                        showTranslation: _showTranslation,
                        showTranslit: _showTranslit,
                        brand: l10n.appTitle.split(':').first,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 64,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _backgrounds.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, i) {
                  final bg = _backgrounds[i];
                  final selected = i == _bg;
                  return GestureDetector(
                    onTap: () => setState(() => _bg = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 52,
                      height: 52,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selected
                              ? AppColors.adaptiveAccent(context)
                              : Colors.transparent,
                          width: 3,
                        ),
                        gradient: bg.colors == null
                            ? null
                            : LinearGradient(colors: bg.colors!),
                        image: bg.asset == null
                            ? null
                            : DecorationImage(
                                image: ResizeImage(
                                  AssetImage(bg.asset!),
                                  width: 160,
                                ),
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Wrap(
                spacing: 8,
                children: [
                  if (_c.translation.isNotEmpty)
                    FilterChip(
                      label: Text(l10n.shareImageTranslation),
                      selected: _showTranslation,
                      onSelected: (v) => setState(() => _showTranslation = v),
                    ),
                  if (_c.transliteration.isNotEmpty)
                    FilterChip(
                      label: Text(l10n.shareImageTransliteration),
                      selected: _showTranslit,
                      onSelected: (v) => setState(() => _showTranslit = v),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _busy ? null : _save,
                      icon: const AppIcon(Icons.download_rounded),
                      label: Text(l10n.save),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _busy ? null : _share,
                      icon: _busy
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const AppIcon(Icons.share_rounded),
                      label: Text(l10n.shareImageShare),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShareCard extends StatelessWidget {
  const _ShareCard({
    required this.content,
    required this.background,
    required this.showTranslation,
    required this.showTranslit,
    required this.brand,
  });

  final VerseShareContent content;
  final _CardBackground background;
  final bool showTranslation;
  final bool showTranslit;
  final String brand;

  @override
  Widget build(BuildContext context) {
    // Long passages shrink so the card stays shareable.
    final len = content.arabic.length;
    final arabicSize = len > 600
        ? 18.0
        : len > 300
        ? 21.0
        : len > 120
        ? 24.0
        : 28.0;
    const gold = Color(0xFFE9C46A);
    return AspectRatio(
      aspectRatio: 4 / 5,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: background.colors == null
                ? null
                : LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: background.colors!,
                  ),
            image: background.asset == null
                ? null
                : DecorationImage(
                    image: AssetImage(background.asset!),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black.withValues(alpha: .45),
                      BlendMode.darken,
                    ),
                  ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 16),
            child: Column(
              children: [
                const AppIcon(Icons.auto_awesome, color: gold, size: 18),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: SizedBox(
                      width: 300,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            content.arabic,
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                            style: AppTypography.arabic(
                              color: Colors.white,
                              size: arabicSize,
                              weight: FontWeight.w400,
                              height: 1.8,
                            ),
                          ),
                          if (showTranslit &&
                              content.transliteration.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            Text(
                              content.transliteration,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: gold,
                                fontSize: 12.5,
                                fontStyle: FontStyle.italic,
                                height: 1.4,
                              ),
                            ),
                          ],
                          if (showTranslation &&
                              content.translation.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text(
                              content.translation,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: .9),
                                fontSize: 13.5,
                                height: 1.45,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
                Text(
                  content.reference,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: gold,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  brand,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: .6),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: .6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
