import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../data/quran_translation_service.dart';
import '../../domain/entities/ayah.dart';
import '../../domain/entities/surah.dart';
import '../provider/quran_provider.dart';
import 'surah_detail_page.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../core/widgets/scroll_fade.dart';

/// Folds Arabic so a query typed without harakat still matches: strips
/// diacritics and tatweel, and merges alef/ya/ta-marbuta variants.
String normalizeArabic(String s) {
  final b = StringBuffer();
  for (final r in s.runes) {
    if ((r >= 0x064B && r <= 0x065F) ||
        r == 0x0670 ||
        (r >= 0x06D6 && r <= 0x06ED) ||
        r == 0x0640 ||
        r == 0xFEFF) {
      continue;
    }
    switch (r) {
      case 0x0623 || 0x0625 || 0x0622 || 0x0671:
        b.writeCharCode(0x0627);
      case 0x0649:
        b.writeCharCode(0x064A);
      case 0x0629:
        b.writeCharCode(0x0647);
      default:
        b.writeCharCode(r);
    }
  }
  return b.toString();
}

/// Lowercases Latin text and drops apostrophes/hyphens used in
/// transliteration, so "rahman" finds "Rahmaan" partly and "alhamdu" finds
/// "Al-hamdu".
String normalizeLatin(String s) =>
    s.toLowerCase().replaceAll(RegExp(r"['`’ʿʾ\-]"), '');

bool _isArabic(String s) => RegExp(r'[؀-ۿ]').hasMatch(s);

enum _Field { arabic, translit, translation, local }

class _Hit {
  const _Hit(this.index, this.field);
  final int index;
  final _Field field;
}

class _Index {
  const _Index(this.arabic, this.translit, this.translation, this.local);
  final List<String> arabic;
  final List<String> translit;
  final List<String> translation;

  /// App-language translation, lowercased; empty where not downloaded.
  final List<String> local;

  static _Index build(List<List<String>> raw) => _Index(
    [for (final s in raw[0]) normalizeArabic(s)],
    [for (final s in raw[1]) normalizeLatin(s)],
    [for (final s in raw[2]) s.toLowerCase()],
    [for (final s in raw[3]) s.toLowerCase()],
  );
}

/// Searches every ayah by Arabic text, transliteration, the bundled English
/// translation and the downloaded app-language translation, or jumps by
/// reference ("2:255"). Results can be narrowed to one juz.
class AyahSearchPage extends StatefulWidget {
  const AyahSearchPage({super.key, this.initialQuery = ''});

  final String initialQuery;

  @override
  State<AyahSearchPage> createState() => _AyahSearchPageState();
}

class _AyahSearchPageState extends State<AyahSearchPage> {
  static const _maxShown = 300;

  late final TextEditingController _controller = TextEditingController(
    text: widget.initialQuery,
  );
  Timer? _debounce;
  _Index? _index;
  List<Ayah> _ayahs = const [];
  Map<int, Surah> _surahs = const {};
  List<_Hit> _hits = const [];
  int? _juz;
  String _query = '';

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('ayah_search', source: 'quran');
    // After the first frame: it reads the app's language from the context.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _prepare();
    });
  }

  Future<void> _prepare() async {
    final provider = context.read<QuranProvider>();
    if (provider.quranList.isEmpty) await provider.loadSurahs();
    if (!mounted) return;
    _ayahs = provider.quranList;
    _surahs = {for (final s in provider.surahsAll) s.number: s};
    final lang = Localizations.localeOf(context).languageCode;
    await QuranTranslationService.instance.warmSaved(lang);
    if (!mounted) return;
    final raw = [
      [for (final a in _ayahs) a.text],
      [for (final a in _ayahs) a.transliteration],
      [for (final a in _ayahs) a.translation],
      [for (final a in _ayahs) _localTranslation(a) ?? ''],
    ];
    // Not a closure: one made here would also carry this page to the other
    // isolate, which fails ("object is unsendable") and left search dead.
    final index = await compute(_Index.build, raw);
    if (!mounted) return;
    setState(() => _index = index);
    _run(_controller.text);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () => _run(value));
  }

  String? _localTranslation(Ayah a) {
    final lang = Localizations.localeOf(context).languageCode;
    if (QuranTranslationService.keyFor(lang) == null) return null;
    return QuranTranslationService.instance.cachedSurah(
      lang,
      a.surahNumber,
    )?[a.number];
  }

  void _run(String raw) {
    final index = _index;
    final q = raw.trim();
    if (index == null) return;
    if (q.isEmpty) {
      setState(() {
        _query = '';
        _hits = const [];
      });
      return;
    }
    final hits = <_Hit>[];
    final ref = RegExp(r'^(\d{1,3})\s*[:.\s]\s*(\d{1,3})$').firstMatch(q);
    if (ref != null) {
      final s = int.parse(ref.group(1)!);
      final n = int.parse(ref.group(2)!);
      final i = _ayahs.indexWhere((a) => a.surahNumber == s && a.number == n);
      if (i != -1) hits.add(_Hit(i, _Field.arabic));
    } else if (q.length >= 2) {
      final arabic = _isArabic(q);
      final qa = normalizeArabic(q);
      final ql = normalizeLatin(q);
      final qt = q.toLowerCase();
      for (var i = 0; i < _ayahs.length; i++) {
        if (_juz != null && _ayahs[i].juz != _juz) continue;
        if (arabic) {
          if (index.arabic[i].contains(qa)) hits.add(_Hit(i, _Field.arabic));
          continue;
        }
        if (index.local[i].contains(qt)) {
          hits.add(_Hit(i, _Field.local));
        } else if (index.translation[i].contains(qt)) {
          hits.add(_Hit(i, _Field.translation));
        } else if (index.translit[i].contains(ql)) {
          hits.add(_Hit(i, _Field.translit));
        }
      }
    }
    if (q.length == 2 || ref != null) {
      AnalyticsService().trackButtonTap('ayah_search', 'search_type');
    }
    setState(() {
      _query = q;
      _hits = hits;
    });
  }

  void _open(Ayah ayah) {
    final surah = _surahs[ayah.surahNumber];
    if (surah == null) return;
    AnalyticsService().trackButtonTap(
      'ayah_search',
      'result_open',
      params: {'surah_number': ayah.surahNumber, 'ayah': ayah.number},
    );
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SurahDetailPage(surah: surah, initialAyah: ayah.number),
      ),
    );
  }

  Future<void> _pickJuz() async {
    final l10n = AppLocalizations.of(context);
    final picked = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ScrollFade(
          child: GridView.count(
            crossAxisCount: 6,
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: [
              ActionChip(
                label: Text(l10n.ayahSearchAll),
                onPressed: () => Navigator.pop(context, 0),
              ),
              for (var j = 1; j <= 30; j++)
                ChoiceChip(
                  label: Text('$j'),
                  selected: _juz == j,
                  onSelected: (_) => Navigator.pop(context, j),
                ),
            ],
          ),
        ),
      ),
    );
    if (picked == null) return;
    setState(() => _juz = picked == 0 ? null : picked);
    _run(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final muted = AppColors.adaptiveSecondaryText(context);
    return Scaffold(
      appBar: AppBar(
        leadingWidth: AppBackButton.barWidth,
        leading: const AppBackButton(),
        titleSpacing: 0,
        title: TextField(
          controller: _controller,
          autofocus: widget.initialQuery.isEmpty,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: l10n.ayahSearchHint,
            border: InputBorder.none,
          ),
          onChanged: _onChanged,
          onSubmitted: _run,
        ),
        actions: [
          if (_controller.text.isNotEmpty)
            IconButton(
              icon: const AppIcon(Icons.close_rounded),
              onPressed: () {
                _controller.clear();
                _run('');
              },
            ),
        ],
      ),
      body: _index == null
          ? Center(child: CircularProgressIndicator(color: accent))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _query.isEmpty
                              ? l10n.ayahSearchTip
                              : l10n.ayahSearchCount(_hits.length),
                          style: AppTypography.caption(context),
                        ),
                      ),
                      FilterChip(
                        avatar: const AppIcon(
                          Icons.filter_list_rounded,
                          size: 18,
                        ),
                        label: Text(
                          _juz == null ? l10n.juz2 : '${l10n.juz2} $_juz',
                        ),
                        selected: _juz != null,
                        onSelected: (_) => _pickJuz(),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _query.isNotEmpty && _hits.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Text(
                              l10n.ayahSearchEmpty,
                              textAlign: TextAlign.center,
                              style: TextStyle(color: muted),
                            ),
                          ),
                        )
                      : ScrollFade(
                          child: ListView.separated(
                            keyboardDismissBehavior:
                                ScrollViewKeyboardDismissBehavior.onDrag,
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                            itemCount: _hits.length.clamp(0, _maxShown),
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, i) => _tile(_hits[i]),
                          ),
                        ),
                ),
              ],
            ),
    );
  }

  Widget _tile(_Hit hit) {
    final ayah = _ayahs[hit.index];
    final surah = _surahs[ayah.surahNumber];
    final accent = AppColors.adaptiveAccent(context);
    final text = AppColors.adaptiveText(context);
    final snippet = switch (hit.field) {
      _Field.arabic => null,
      _Field.translit => ayah.transliteration,
      _Field.translation => ayah.translation,
      _Field.local => _localTranslation(ayah) ?? ayah.translation,
    };
    return Material(
      color: AppColors.adaptiveCard(context, lightAlpha: .92),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _open(ayah),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${surah?.englishName ?? ''} • ${ayah.surahNumber}:${ayah.number}',
                style: AppTypography.caption(
                  context,
                ).copyWith(color: accent, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(
                ayah.text,
                maxLines: snippet == null ? 3 : 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: AppTypography.arabic(
                  color: text,
                  size: 19,
                  weight: FontWeight.w400,
                  height: 1.7,
                ),
              ),
              if (snippet != null) ...[
                const SizedBox(height: 6),
                Text.rich(
                  _highlight(
                    snippet,
                    hit.field == _Field.translit ? null : _query.toLowerCase(),
                    text.withValues(alpha: .8),
                    accent,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Bolds each case-insensitive match of [q], starting the snippet a little
  /// before the first match so it is visible in three lines.
  TextSpan _highlight(String s, String? q, Color base, Color hl) {
    final style = TextStyle(color: base, fontSize: 13, height: 1.4);
    if (q == null || q.isEmpty) return TextSpan(text: s, style: style);
    final lower = s.toLowerCase();
    var start = lower.indexOf(q);
    if (start < 0) return TextSpan(text: s, style: style);
    var offset = 0;
    var prefix = '';
    if (start > 60) {
      offset = s.lastIndexOf(' ', start - 40).clamp(0, start);
      prefix = '…';
    }
    final spans = <TextSpan>[if (prefix.isNotEmpty) TextSpan(text: prefix)];
    var i = offset;
    while (start >= 0) {
      if (start > i) spans.add(TextSpan(text: s.substring(i, start)));
      spans.add(
        TextSpan(
          text: s.substring(start, start + q.length),
          style: TextStyle(color: hl, fontWeight: FontWeight.w800),
        ),
      );
      i = start + q.length;
      start = lower.indexOf(q, i);
    }
    if (i < s.length) spans.add(TextSpan(text: s.substring(i)));
    return TextSpan(style: style, children: spans);
  }
}
