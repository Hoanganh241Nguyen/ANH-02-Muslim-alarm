/// A Quran reciter the player can stream and download.
class Reciter {
  const Reciter({
    required this.id,
    required this.name,
    required this.shortName,
    required this.style,
    this.everyAyahFolder,
    this.wordTimings = false,
  });

  /// Stable id: the download folder and the saved choice.
  final String id;

  /// Name as reciters are known worldwide (not translated).
  final String name;

  /// Name that fits the player bar.
  final String shortName;

  final ReciterStyle style;

  /// Folder on everyayah.com (files named SSSAAA.mp3); null for the
  /// default reciter, served from our own storage by global ayah number.
  final String? everyAyahFolder;

  /// Whether word-by-word highlighting has timings for this recording.
  final bool wordTimings;

  /// Stream URL of [globalAyah] (1..6236).
  String remoteUrl(int globalAyah) {
    final folder = everyAyahFolder;
    if (folder == null) return '${Reciters.defaultBase}/$globalAyah.mp3';
    final (surah, ayah) = Reciters.surahAyahOf(globalAyah);
    String pad(int n) => n.toString().padLeft(3, '0');
    return '${Reciters.everyAyahBase}/$folder/${pad(surah)}${pad(ayah)}.mp3';
  }
}

/// Murattal: measured, the usual pace. Mujawwad: slow and melodic.
/// Muallim: teaching, made to repeat after.
enum ReciterStyle { murattal, mujawwad, muallim }

/// The reciters offered, Alafasy (the default) first.
abstract final class Reciters {
  static const String defaultBase =
      'https://f004.backblazeb2.com/file/m27-al-quran/audio';
  static const String everyAyahBase = 'https://everyayah.com/data';

  static const Reciter alafasy = Reciter(
    id: 'alafasy',
    shortName: 'Alafasy',
    name: 'Mishary Rashid Alafasy',
    style: ReciterStyle.murattal,
    wordTimings: true,
  );

  static const List<Reciter> all = [
    alafasy,
    Reciter(
      id: 'sudais',
      shortName: 'Sudais',
      name: 'Abdurrahman As-Sudais',
      style: ReciterStyle.murattal,
      everyAyahFolder: 'Abdurrahmaan_As-Sudais_192kbps',
    ),
    Reciter(
      id: 'shuraim',
      shortName: 'Shuraim',
      name: "Saud Ash-Shuraim",
      style: ReciterStyle.murattal,
      everyAyahFolder: 'Saood_ash-Shuraym_128kbps',
    ),
    Reciter(
      id: 'maher',
      shortName: 'Maher',
      name: 'Maher Al-Muaiqly',
      style: ReciterStyle.murattal,
      everyAyahFolder: 'MaherAlMuaiqly128kbps',
    ),
    Reciter(
      id: 'yasser',
      shortName: 'Yasser',
      name: 'Yasser Ad-Dossari',
      style: ReciterStyle.murattal,
      everyAyahFolder: 'Yasser_Ad-Dussary_128kbps',
    ),
    Reciter(
      id: 'abdulbasit',
      shortName: 'Abdul Basit',
      name: 'Abdul Basit Abdus Samad',
      style: ReciterStyle.murattal,
      everyAyahFolder: 'Abdul_Basit_Murattal_192kbps',
    ),
    Reciter(
      id: 'abdulbasit_mujawwad',
      shortName: 'Abdul Basit',
      name: 'Abdul Basit Abdus Samad',
      style: ReciterStyle.mujawwad,
      everyAyahFolder: 'Abdul_Basit_Mujawwad_128kbps',
    ),
    Reciter(
      id: 'husary',
      shortName: 'Husary',
      name: 'Mahmoud Khalil Al-Husary',
      style: ReciterStyle.murattal,
      everyAyahFolder: 'Husary_128kbps',
    ),
    Reciter(
      id: 'husary_muallim',
      shortName: 'Husary',
      name: 'Mahmoud Khalil Al-Husary',
      style: ReciterStyle.muallim,
      everyAyahFolder: 'Husary_Muallim_128kbps',
    ),
    Reciter(
      id: 'minshawi',
      shortName: 'Minshawi',
      name: 'Mohamed Siddiq Al-Minshawi',
      style: ReciterStyle.murattal,
      everyAyahFolder: 'Minshawy_Murattal_128kbps',
    ),
    Reciter(
      id: 'minshawi_mujawwad',
      shortName: 'Minshawi',
      name: 'Mohamed Siddiq Al-Minshawi',
      style: ReciterStyle.mujawwad,
      everyAyahFolder: 'Minshawy_Mujawwad_192kbps',
    ),
    Reciter(
      id: 'shatri',
      shortName: 'Shatri',
      name: 'Abu Bakr Ash-Shatri',
      style: ReciterStyle.murattal,
      everyAyahFolder: 'Abu_Bakr_Ash-Shaatree_128kbps',
    ),
    Reciter(
      id: 'ajmy',
      shortName: 'Ajmy',
      name: 'Ahmed Al-Ajmy',
      style: ReciterStyle.murattal,
      everyAyahFolder: 'Ahmed_ibn_Ali_al-Ajamy_128kbps_ketaballah.net',
    ),
    Reciter(
      id: 'hudhaify',
      shortName: 'Hudhaify',
      name: 'Ali Al-Hudhaify',
      style: ReciterStyle.murattal,
      everyAyahFolder: 'Hudhaify_128kbps',
    ),
  ];

  static Reciter byId(String? id) =>
      all.firstWhere((r) => r.id == id, orElse: () => alafasy);

  /// Ayahs in each surah, 1..114.
  static const List<int> ayahCounts = [
    7,
    286,
    200,
    176,
    120,
    165,
    206,
    75,
    129,
    109,
    123,
    111,
    43,
    52,
    99,
    128,
    111,
    110,
    98,
    135,
    112,
    78,
    118,
    64,
    77,
    227,
    93,
    88,
    69,
    60,
    34,
    30,
    73,
    54,
    45,
    83,
    182,
    88,
    75,
    85,
    54,
    53,
    89,
    59,
    37,
    35,
    38,
    29,
    18,
    45,
    60,
    49,
    62,
    55,
    78,
    96,
    29,
    22,
    24,
    13,
    14,
    11,
    11,
    18,
    12,
    12,
    30,
    52,
    52,
    44,
    28,
    28,
    20,
    56,
    40,
    31,
    50,
    40,
    46,
    42,
    29,
    19,
    36,
    25,
    22,
    17,
    19,
    26,
    30,
    20,
    15,
    21,
    11,
    8,
    8,
    19,
    5,
    8,
    8,
    11,
    11,
    8,
    3,
    9,
    5,
    4,
    7,
    3,
    6,
    3,
    5,
    4,
    5,
    6,
  ];

  /// Surah and ayah (both from 1) of global ayah [globalAyah].
  static (int, int) surahAyahOf(int globalAyah) {
    var left = globalAyah;
    for (var i = 0; i < ayahCounts.length; i++) {
      if (left <= ayahCounts[i]) return (i + 1, left);
      left -= ayahCounts[i];
    }
    return (114, ayahCounts.last);
  }
}
