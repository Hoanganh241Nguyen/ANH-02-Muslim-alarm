import 'package:flutter/material.dart';

import '../../language/generated/app_localizations.dart';
import '../constants/app_colors.dart';
import '../services/analytics_service.dart';
import 'adhan_background.dart';
import 'prayer_alarm_model.dart';
import 'prayer_alarm_screen.dart';

/// Grid of pictures for the adhan alarm screen, with a silent preview.
class AdhanBackgroundPage extends StatefulWidget {
  const AdhanBackgroundPage({super.key});

  static Future<void> open(BuildContext context) => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const AdhanBackgroundPage()),
      );

  @override
  State<AdhanBackgroundPage> createState() => _AdhanBackgroundPageState();
}

class _AdhanBackgroundPageState extends State<AdhanBackgroundPage> {
  late String _selected = AdhanBackground.current();

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('adhan_background', source: 'settings');
  }

  Future<void> _select(String asset) async {
    setState(() => _selected = asset);
    AnalyticsService().trackButtonTap(
      'adhan_background',
      'select',
      params: {'asset': asset.split('/').last},
    );
    await AdhanBackground.select(asset);
  }

  void _preview() {
    AnalyticsService().trackButtonTap('adhan_background', 'preview');
    const name = 'Maghrib';
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PrayerAlarmScreen(
          preview: true,
          alarm: PrayerAlarmModel(
            id: 0,
            prayerName: name,
            prayerNameLocalized: PrayerAlarmModel.localizedName(name),
            scheduledTime: DateTime.now(),
            quote: AppLocalizations.of(context).adhanPreviewQuote,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adhanBackgroundTitle)),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 9 / 16,
        ),
        itemCount: AdhanBackground.options.length,
        itemBuilder: (context, i) {
          final asset = AdhanBackground.options[i];
          final selected = asset == _selected;
          return GestureDetector(
            onTap: () => _select(asset),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: selected ? accent : Colors.transparent,
                  width: 3,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image(
                      image: ResizeImage(AssetImage(asset), width: 300),
                      fit: BoxFit.cover,
                    ),
                    if (selected)
                      Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(Icons.check_circle_rounded, color: accent),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _preview,
        icon: const Icon(Icons.visibility_rounded),
        label: Text(l10n.adhanPreview),
      ),
    );
  }
}
