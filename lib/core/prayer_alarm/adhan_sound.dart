/// A sound a prayer can ring with. The files are in assets/audio/, where the
/// native alarm finds them by name (PrayerAlarmSoundService.kt).
enum AdhanSound {
  /// A short "ding", once.
  ding('noti_default.mp3'),

  /// The app's adhan until another is chosen: a short clip, repeated.
  alAfassi('noti_adhan_al_afassi.mp3', flag: '🇰🇼'),

  /// The whole adhan (CC0).
  aaqibAzeez('adhan_aaqib_azeez.mp3'),

  /// The whole adhan, recorded at the Prophet's Mosque. CC BY 3.0: the
  /// recordist must stay named where the sound is offered.
  prophetsMosque('adhan_prophets_mosque.mp3', flag: '🇸🇦'),

  // Whole adhans, public domain, CC0 or CC BY (docs/prayer_alert.md).
  asimJaved('adhan_asim_javed.mp3'),
  asimJavedShort('adhan_asim_javed_short.mp3'),
  moazzamMirza('adhan_moazzam_mirza.mp3', flag: '🇮🇳'),
  babarRashidi('adhan_babar_rashidi.mp3'),
  bagustris('adhan_bagustris.mp3', flag: '🇯🇵'),
  kualaLumpur('adhan_kuala_lumpur.mp3', flag: '🇲🇾'),
  abuDhabi('adhan_abu_dhabi.mp3', flag: '🇦🇪'),
  aswan('adhan_aswan.mp3', flag: '🇪🇬'),
  london('adhan_london.mp3', flag: '🇬🇧'),
  hamtramck('adhan_hamtramck.mp3', flag: '🇺🇸'),
  kalkan('adhan_kalkan.mp3', flag: '🇹🇷'),
  // With "prayer is better than sleep", only said at Fajr.
  abuDhabiFajr('adhan_abu_dhabi_fajr.mp3', flag: '🇦🇪', fajrOnly: true),
  maldivesFajr('adhan_maldives_fajr.mp3', flag: '🇲🇻', fajrOnly: true),
  ciraliFajr('adhan_cirali_fajr.mp3', flag: '🇹🇷', fajrOnly: true),
  kalkanFajr('adhan_kalkan_fajr.mp3', flag: '🇹🇷', fajrOnly: true),

  /// A soft melody, repeated.
  chime('prayer_alarm_tone.mp3');

  const AdhanSound(this.asset, {this.flag, this.fajrOnly = false});

  static const standard = alAfassi;

  /// File name, also what native alarms carry.
  final String asset;
  final String? flag;

  /// The Fajr adhan has two more lines: offered for Fajr alone.
  final bool fajrOnly;

  String get path => 'assets/audio/$asset';

  /// Full recordings and the ding end by themselves; the short clips repeat
  /// until the adhan is stopped. Must match playsOnce in
  /// PrayerAlarmSoundService.kt.
  bool get playsOnce => this == ding || asset.startsWith('adhan_');

  /// A recorded adhan, not a plain sound.
  bool get isAdhan => this != ding && this != chime;

  /// Opens the full-screen adhan. The ding and the chime only show a
  /// notification. Must match AlertStyle in PrayerReminder.kt.
  bool get opensAdhanScreen => isAdhan;

  static AdhanSound? byAsset(Object? asset) {
    for (final sound in values) {
      if (sound.asset == asset) return sound;
    }
    return null;
  }
}
