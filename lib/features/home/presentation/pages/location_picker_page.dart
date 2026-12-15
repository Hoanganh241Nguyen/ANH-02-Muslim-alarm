import 'dart:convert';
import 'dart:isolate';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';
import '../providers/prayer_time_provider.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../core/widgets/scroll_fade.dart';

class WorldCity {
  const WorldCity(this.name, this.region, this.country, this.lat, this.lng);

  final String name;
  final String region;
  final String country;
  final double lat;
  final double lng;
}

class WorldCities {
  const WorldCities(this.countries, this.cities, this.folded);

  /// ISO code to English name, sorted by name.
  final Map<String, String> countries;

  /// Largest first within each country.
  final List<WorldCity> cities;

  /// Lowercased, accent-free city names, parallel to [cities].
  final List<String> folded;

  static Future<WorldCities>? _cache;

  static Future<WorldCities> load() => _cache ??= () async {
    final raw = await rootBundle.loadString(
      'assets/json/world_cities.json',
      cache: false,
    );
    return Isolate.run(() => _parse(raw));
  }();

  static WorldCities _parse(String raw) {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final countries = (json['countries'] as Map).cast<String, String>();
    final cities = <WorldCity>[];
    final folded = <String>[];
    for (final row in json['cities'] as List) {
      final r = row as List;
      final city = WorldCity(
        r[0] as String,
        r[1] as String,
        r[2] as String,
        (r[3] as num).toDouble(),
        (r[4] as num).toDouble(),
      );
      cities.add(city);
      folded.add(fold(city.name));
    }
    return WorldCities(countries, cities, folded);
  }

  /// Lowercase without common Latin diacritics, so "sao paulo" finds
  /// "São Paulo" and "ha noi" finds "Hà Nội" when typed "ha noi".
  static String fold(String s) {
    const from =
        'àáâãäåāăąèéêëēĕėęěìíîïĩīĭįòóôõöøōŏőùúûüũūŭůűųýÿçćčđďğłñńňřśşšţťžźżạảấầẩẫậắằẳẵặẹẻẽếềểễệỉịọỏốồổỗộớờởỡợụủứừửữựỳỵỷỹơư';
    const to =
        'aaaaaaaaaeeeeeeeeeiiiiiiiiooooooooouuuuuuuuuuyycccddglnnnrsssttzzzaaaaaaaaaaaaeeeeeeeeiioooooooooooouuuuuuuyyyyou';
    final b = StringBuffer();
    for (final ch in s.toLowerCase().split('')) {
      final i = from.indexOf(ch);
      b.write(i >= 0 ? to[i] : ch);
    }
    return b.toString();
  }
}

/// Picks the place used for prayer times: the device location, or a city
/// chosen by country, or searched by name across the world.
class LocationPickerPage extends StatefulWidget {
  const LocationPickerPage({super.key});

  static Future<void> open(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (_) => const LocationPickerPage()));

  @override
  State<LocationPickerPage> createState() => _LocationPickerPageState();
}

class _LocationPickerPageState extends State<LocationPickerPage> {
  final _search = TextEditingController();
  WorldCities? _data;
  String? _country;
  String _q = '';

  @override
  void initState() {
    super.initState();
    AnalyticsService().trackScreenView('location_picker', source: 'home');
    WorldCities.load().then((d) {
      if (mounted) setState(() => _data = d);
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _setQuery(String v) => setState(() => _q = WorldCities.fold(v.trim()));

  void _pickCountry(String? iso) {
    _search.clear();
    setState(() {
      _country = iso;
      _q = '';
    });
  }

  Future<void> _pickCity(WorldCity city) async {
    final data = _data!;
    final name = [
      city.name,
      data.countries[city.country] ?? city.country,
    ].join(', ');
    AnalyticsService().trackButtonTap(
      'location_picker',
      'city_select',
      params: {'country': city.country},
    );
    await context.read<PrayerTimeProvider>().setManualLocation(
      latitude: city.lat,
      longitude: city.lng,
      name: name,
      countryCode: city.country,
    );
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _useDevice() async {
    AnalyticsService().trackButtonTap('location_picker', 'use_device');
    final provider = context.read<PrayerTimeProvider>();
    Navigator.of(context).pop();
    await provider.useDeviceLocation();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.adaptiveAccent(context);
    final provider = context.watch<PrayerTimeProvider>();
    final data = _data;
    return PopScope(
      canPop: _country == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _pickCountry(null);
      },
      child: Scaffold(
        appBar: AppBar(
          leadingWidth: AppBackButton.barWidth,
          leading: const AppBackButton(),
          title: Text(
            _country == null
                ? l10n.locationPickerTitle
                : data?.countries[_country] ?? '',
          ),
        ),
        body: data == null
            ? Center(child: CircularProgressIndicator(color: accent))
            : Column(
                children: [
                  if (_country == null)
                    ListTile(
                      leading: AppIcon(
                        Icons.my_location_rounded,
                        color: accent,
                      ),
                      title: Text(
                        l10n.locationUseDevice,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        provider.isManualLocation
                            ? l10n.locationManualNow(provider.currentAddress)
                            : l10n.locationDeviceNow,
                      ),
                      trailing: provider.isManualLocation
                          ? null
                          : AppIcon(Icons.check_circle_rounded, color: accent),
                      onTap: _useDevice,
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                    child: TextField(
                      controller: _search,
                      onChanged: _setQuery,
                      decoration: InputDecoration(
                        prefixIcon: const AppIcon(Icons.search_rounded),
                        hintText: _country == null
                            ? l10n.locationSearchHint
                            : l10n.locationSearchCityHint,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  Expanded(child: _list(data, l10n)),
                ],
              ),
      ),
    );
  }

  Widget _list(WorldCities data, AppLocalizations l10n) {
    final rows = <Widget>[];
    if (_country == null) {
      final countries = data.countries.entries
          .where((e) => _q.isEmpty || WorldCities.fold(e.value).contains(_q))
          .toList();
      if (_q.length >= 2) {
        final cities = <WorldCity>[];
        for (var i = 0; i < data.cities.length && cities.length < 40; i++) {
          if (data.folded[i].startsWith(_q)) cities.add(data.cities[i]);
        }
        if (cities.isNotEmpty) {
          rows.add(_header(l10n.locationCities));
          rows.addAll(cities.map((c) => _cityTile(c, data, withCountry: true)));
        }
        if (countries.isNotEmpty) rows.add(_header(l10n.locationCountries));
      }
      rows.addAll(
        countries.map(
          (e) => ListTile(
            leading: Text(_flag(e.key), style: const TextStyle(fontSize: 22)),
            title: Text(e.value),
            trailing: const AppIcon(Icons.chevron_right_rounded),
            onTap: () => _pickCountry(e.key),
          ),
        ),
      );
    } else {
      for (var i = 0; i < data.cities.length; i++) {
        final c = data.cities[i];
        if (c.country != _country) continue;
        if (_q.isNotEmpty && !data.folded[i].contains(_q)) continue;
        rows.add(_cityTile(c, data));
        if (rows.length >= 500) break;
      }
    }
    if (rows.isEmpty) {
      return Center(
        child: Text(
          l10n.locationNoMatch,
          style: TextStyle(color: AppColors.adaptiveSecondaryText(context)),
        ),
      );
    }
    return ScrollFade(
      child: ListView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: rows,
      ),
    );
  }

  Widget _header(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
    child: Text(text, style: AppTypography.caption(context)),
  );

  Widget _cityTile(WorldCity c, WorldCities data, {bool withCountry = false}) {
    final sub = [
      if (c.region.isNotEmpty && c.region != c.name) c.region,
      if (withCountry) data.countries[c.country] ?? c.country,
    ].join(', ');
    return ListTile(
      leading: withCountry
          ? Text(_flag(c.country), style: const TextStyle(fontSize: 22))
          : const AppIcon(Icons.location_city_rounded),
      title: Text(c.name),
      subtitle: sub.isEmpty ? null : Text(sub),
      onTap: () => _pickCity(c),
    );
  }

  static String _flag(String iso) {
    if (iso.length != 2) return '🏳️';
    final up = iso.toUpperCase();
    return String.fromCharCodes(up.codeUnits.map((c) => 0x1F1E6 + c - 65));
  }
}
