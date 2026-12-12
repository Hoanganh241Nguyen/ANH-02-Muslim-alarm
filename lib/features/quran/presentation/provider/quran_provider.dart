import 'dart:async';

import 'package:flutter/material.dart';
import '../../../../core/services/verse_widget_service.dart';
import 'package:just_audio/just_audio.dart';
import 'package:audio_service/audio_service.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../gamification/presentation/providers/gamification_provider.dart';
import '../../data/datasources/quran_local_data_source.dart';
import '../../data/quran_audio_downloads.dart';
import '../../data/reciter_access.dart';
import '../../data/reciters.dart';
import '../../domain/entities/surah.dart';
import '../../domain/entities/ayah.dart';
import '../../domain/hifz.dart';
import '../services/audio_handler.dart';

class QuranProvider extends ChangeNotifier {
  final QuranLocalDataSource localDataSource;
  final QuranAudioHandler audioHandler;
  final GamificationProvider? gamificationProvider;
  Timer? _playbackNotifyThrottle;
  final List<StreamSubscription<dynamic>> _audioSubscriptions = [];
  bool _isDisposed = false;

  QuranProvider({
    required this.localDataSource,
    required this.audioHandler,
    this.gamificationProvider,
  }) {
    _initAudioPlayer();
  }

  void _initAudioPlayer() {
    _audioSubscriptions.add(
      audioHandler.player.playerStateStream.listen((state) {
        if (state.processingState == ProcessingState.completed) {
          _onPlaylistCompleted();
        }
        if (!_isDisposed) notifyListeners();
      }),
    );
    unawaited(_loadSpeed());

    _audioSubscriptions.add(
      audioHandler.player.sequenceStateStream.listen((sequenceState) {
        if (_isDisposed || sequenceState == null) return;
        final position = sequenceState.currentIndex;
        _hifzPosition = position;
        final map = _hifzMap;
        final currentIndex = map == null
            ? position
            : (position >= 0 && position < map.length ? map[position] : -1);
        if (currentIndex >= 0 && currentIndex < _ayahs.length) {
          _currentAyah = _ayahs[currentIndex];
          if (!_isDisposed) {
            notifyListeners();
          }
        }
      }),
    );

    // No listener on the position: it ticks many times a second, and a
    // notify here rebuilt every page listening to this provider (the whole
    // reader, the surah list below it). The player bar and the recited word
    // listen to the player's position themselves.
    _audioSubscriptions.add(
      audioHandler.player.durationStream.listen((dur) => _notifyPlaybackSoon()),
    );
  }

  List<Surah> _surahs = [];
  List<Surah> _filteredSurahs = [];
  List<Surah> get surahs => _filteredSurahs.isEmpty && _searchQuery.isEmpty
      ? _surahs
      : _filteredSurahs;

  /// Every surah, whatever the search.
  List<Surah> get surahsAll => _surahs;

  String _searchQuery = "";
  String get searchQuery => _searchQuery;

  void searchSurah(String query) {
    _searchQuery = query.trim();
    if (_searchQuery.isEmpty) {
      _filteredSurahs = [];
    } else {
      final lowerQuery = _searchQuery.toLowerCase();
      _filteredSurahs = _surahs
          .where(
            (s) =>
                s.englishName.toLowerCase().contains(lowerQuery) ||
                s.englishTranslate.toLowerCase().contains(lowerQuery) ||
                s.name.contains(_searchQuery) ||
                s.number.toString() == _searchQuery ||
                (_ayahsBySurah[s.number] ?? const []).any(
                  (ayah) =>
                      ayah.text.toLowerCase().contains(lowerQuery) ||
                      ayah.transliteration.toLowerCase().contains(lowerQuery) ||
                      ayah.translation.toLowerCase().contains(lowerQuery),
                ),
          )
          .toList();
      _filteredSurahs.sort((a, b) {
        final aNameMatch =
            a.englishName.toLowerCase().contains(lowerQuery) ||
            a.englishTranslate.toLowerCase().contains(lowerQuery) ||
            a.name.contains(_searchQuery);
        final bNameMatch =
            b.englishName.toLowerCase().contains(lowerQuery) ||
            b.englishTranslate.toLowerCase().contains(lowerQuery) ||
            b.name.contains(_searchQuery);

        if (aNameMatch && !bNameMatch) return -1;
        if (!aNameMatch && bNameMatch) return 1;
        return a.number.compareTo(b.number);
      });
    }
    notifyListeners();
  }

  // Continue Reading state
  Surah? _lastReadSurah;
  int? _lastReadAyah;
  Surah? get lastReadSurah => _lastReadSurah;
  int? get lastReadAyah => _lastReadAyah;

  void saveLastRead(Surah surah, int ayahNumber) {
    _lastReadSurah = surah;
    _lastReadAyah = ayahNumber;
    notifyListeners();
  }

  List<Ayah> _ayahs = [];
  List<Ayah> get ayahs => _ayahs;

  List<Ayah> _quranList = [];
  List<Ayah> get quranList => _quranList;

  final Map<int, List<Ayah>> _ayahsBySurah = {};
  final Map<int, List<Ayah>> _ayahsByJuz = {};
  final Map<int, List<Ayah>> _ayahsByPage = {};

  List<Ayah> getAyahsByJuz(int juz) => _ayahsByJuz[juz] ?? const [];
  List<Ayah> getAyahsByPage(int page) => _ayahsByPage[page] ?? const [];
  List<int> get pageList {
    final pages = _ayahsByPage.keys.toList()..sort();
    return pages;
  }

  List<Surah> getSurahsForJuz(int juz) {
    final surahNumbers = <int>{};
    for (final ayah in getAyahsByJuz(juz)) {
      surahNumbers.add(ayah.surahNumber);
    }

    return _surahs
        .where((surah) => surahNumbers.contains(surah.number))
        .toList()
      ..sort((a, b) => a.number.compareTo(b.number));
  }

  Surah? firstSurahForJuz(int juz) {
    final ayahs = getAyahsByJuz(juz);
    if (ayahs.isEmpty) return null;
    return _firstSurahByNumber(ayahs.first.surahNumber);
  }

  Surah? firstSurahForPage(int page) {
    final ayahs = getAyahsByPage(page);
    if (ayahs.isEmpty) return null;
    return _firstSurahByNumber(ayahs.first.surahNumber);
  }

  Surah? _firstSurahByNumber(int surahNumber) {
    for (final surah in _surahs) {
      if (surah.number == surahNumber) return surah;
    }
    return _surahs.isEmpty ? null : _surahs.first;
  }

  Surah? _currentSurah;
  Surah? get currentSurah => _currentSurah;

  Ayah? _currentAyah;
  Ayah? get currentAyah => _currentAyah;

  bool _hasActiveAudioSession = false;
  bool get hasActiveAudioSession => _hasActiveAudioSession;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  double _playbackSpeed = 1.0;
  double get playbackSpeed => _playbackSpeed;

  QuranLoop _loop = QuranLoop.off;
  QuranLoop get loop => _loop;

  /// Replays of the surah still to come for [QuranLoop.surah1]..[surah3].
  int _surahLoopsLeft = 0;
  int get surahLoopsLeft => _surahLoopsLeft;

  static const _prefsBox = 'quran_audio_prefs';

  final List<Ayah> _bookmarks = [];
  List<Ayah> get bookmarks => _bookmarks;

  List<int> get juzList => List.generate(30, (index) => index + 1);

  void toggleBookmark(Ayah ayah) {
    final index = _bookmarks.indexWhere(
      (b) => b.number == ayah.number && b.surahNumber == ayah.surahNumber,
    );
    if (index >= 0) {
      _bookmarks.removeAt(index);
    } else {
      _bookmarks.add(ayah);
    }
    notifyListeners();
  }

  bool isBookmarked(Ayah ayah) {
    return _bookmarks.any(
      (b) => b.number == ayah.number && b.surahNumber == ayah.surahNumber,
    );
  }

  // Audio Getters
  AudioPlayer get audioPlayer => audioHandler.player;
  bool get isPlaying => audioHandler.player.playing;
  Duration get position => audioHandler.player.position;
  Duration get duration => audioHandler.player.duration ?? Duration.zero;

  Future<void> loadSurahs() async {
    _isLoading = true;
    notifyListeners();
    try {
      _quranList = await localDataSource.getAllAyahs();
      _quranList.sort((a, b) => a.globalNumber.compareTo(b.globalNumber));
      _buildQuranIndexes();
      _surahs = await localDataSource.getSurahs();
      _surahs.sort((a, b) => a.number.compareTo(b.number));
      unawaited(
        VerseWidgetService.instance.update(ayahs: _quranList, surahs: _surahs),
      );
      if (_surahs.isNotEmpty && _currentSurah == null) {
        await loadSurahDetail(_surahs.first);
      }
    } catch (e) {
      debugPrint('Error loading surahs: $e');
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadSurahDetail(Surah surah) async {
    // A new surah gets the full count of surah replays again.
    _surahLoopsLeft = _loop.surahReplays;
    _currentSurah = surah;
    _isLoading = true;
    notifyListeners();
    try {
      _ayahs =
          _ayahsBySurah[surah.number] ??
          await localDataSource.getAyahs(surah.number);
      if (_ayahs.isNotEmpty) {
        _currentAyah = _ayahs.first;

        _hifz = null;
        _hifzMap = null;
        await _enforceReciterAccess();
        // Nạp toàn bộ playlist vào native ngay khi load xong dữ liệu
        await _setSurahPlaylist();
      }
    } catch (e) {
      debugPrint('Error loading ayahs: $e');
    }
    _isLoading = false;
    notifyListeners();
  }

  /// Set when opening a surah switched back from a reciter whose ad unlock
  /// ran out; the surah page shows it once ([takeExpiredReciter]).
  Reciter? _expiredReciter;

  Reciter? takeExpiredReciter() {
    final r = _expiredReciter;
    _expiredReciter = null;
    return r;
  }

  /// Checked when a surah opens, never mid-recitation: a reciter whose
  /// unlock ended keeps reciting the surah it was playing.
  Future<void> _enforceReciterAccess() async {
    final downloads = QuranAudioDownloads.instance;
    final current = downloads.reciter;
    final allowed = ReciterAccess.instance.allowedOr(current);
    if (allowed.id == current.id) return;
    if (audioHandler.player.playing) return;
    _expiredReciter = current;
    await downloads.setReciter(allowed);
  }

  MediaItem _mediaItemFor(Ayah ayah) => MediaItem(
    id: _audioUriForAyah(ayah).toString(),
    album: _currentSurah?.englishName ?? 'Quran',
    title: ayah.text,
    artist: QuranAudioDownloads.instance.reciterName,
  );

  Future<void> _setSurahPlaylist() =>
      audioHandler.setPlaylist(_ayahs.map(_mediaItemFor).toList());

  // Memorisation session: a playlist of repeated ayahs. [_hifzMap] maps each
  // playlist position to its ayah index in [_ayahs].
  HifzSettings? _hifz;
  List<int>? _hifzMap;
  int _hifzPosition = 0;

  HifzSettings? get hifz => _hifz;

  /// Repetition and round of the ayah playing now, while memorising.
  ({int repetition, int round})? get hifzProgress =>
      _hifz?.progressAt(_hifzPosition);

  Future<void> startHifz(HifzSettings settings) async {
    if (_ayahs.isEmpty) return;
    final map = settings.playlist().where((i) => i < _ayahs.length).toList();
    if (map.isEmpty) return;
    _hifz = settings;
    _hifzMap = map;
    unawaited(_applyLoop());
    _hifzPosition = 0;
    _currentAyah = _ayahs[map.first];
    _hasActiveAudioSession = true;
    notifyListeners();
    await audioHandler.setPlaylist([
      for (final i in map) _mediaItemFor(_ayahs[i]),
    ]);
    await audioHandler.playAtIndex(0);
    await audioHandler.setSpeed(_playbackSpeed);
  }

  Future<void> stopHifz() async {
    if (_hifz == null) return;
    _hifz = null;
    _hifzMap = null;
    await _applyLoop();
    await audioHandler.pause();
    await _setSurahPlaylist();
    notifyListeners();
  }

  Future<void> playAyah(Ayah ayah) async {
    if (_hifz != null) await stopHifz();
    final index = _ayahs.indexWhere(
      (a) => a.number == ayah.number && a.surahNumber == ayah.surahNumber,
    );

    if (index >= 0) {
      _currentAyah = ayah;
      _hasActiveAudioSession = true;
      notifyListeners();
      try {
        // Phát từ vị trí index trong playlist đã nạp sẵn
        await audioHandler.playAtIndex(index);
        await audioHandler.setSpeed(_playbackSpeed);
        gamificationProvider?.recordAction();
      } catch (e) {
        debugPrint('Error playing audio: $e');
      }
    }
  }

  /// Switches the reciter and reloads the playlist where it was: the same
  /// ayah, playing again if it was playing.
  Future<void> setReciter(Reciter reciter) async {
    final downloads = QuranAudioDownloads.instance;
    if (reciter.id == downloads.reciter.id) return;
    final wasPlaying = audioHandler.player.playing;
    final index = audioHandler.player.currentIndex ?? 0;
    await downloads.setReciter(reciter);
    if (_isDisposed || _ayahs.isEmpty) return;
    if (_hifz != null && _hifzMap != null) {
      await audioHandler.setPlaylist([
        for (final i in _hifzMap!) _mediaItemFor(_ayahs[i]),
      ]);
    } else {
      await _setSurahPlaylist();
    }
    if (wasPlaying) {
      await audioHandler.playAtIndex(index);
      await audioHandler.setSpeed(_playbackSpeed);
    }
    notifyListeners();
  }

  /// The saved file when the ayah was downloaded, else the stream URL.
  Uri _audioUriForAyah(Ayah ayah) =>
      QuranAudioDownloads.instance.uriFor(ayah.globalNumber);

  /// Global ayah numbers of [surahNumber], for downloading its audio.
  List<int> globalAyahsOf(int surahNumber) => [
    for (final ayah in _ayahsBySurah[surahNumber] ?? const <Ayah>[])
      ayah.globalNumber,
  ];

  /// Surah number to its global ayah numbers, for "download all".
  Map<int, List<int>> get globalAyahsBySurah => {
    for (final entry in _ayahsBySurah.entries)
      entry.key: [for (final ayah in entry.value) ayah.globalNumber],
  };

  /// Downloads the audio of [surahNumber]. When it is the surah open now
  /// and nothing plays, its playlist switches to the saved files so it
  /// plays offline right away.
  Future<bool> downloadSurahAudio(int surahNumber) async {
    final ok = await QuranAudioDownloads.instance.downloadSurah(
      surahNumber,
      globalAyahsOf(surahNumber),
    );
    if (ok &&
        !_isDisposed &&
        _currentSurah?.number == surahNumber &&
        _hifz == null &&
        !audioHandler.player.playing) {
      await _setSurahPlaylist();
    }
    return ok;
  }

  void _buildQuranIndexes() {
    _ayahsBySurah
      ..clear()
      ..addEntries(_groupAyahs((ayah) => ayah.surahNumber).entries);
    _ayahsByJuz
      ..clear()
      ..addEntries(_groupAyahs((ayah) => ayah.juz).entries);
    _ayahsByPage
      ..clear()
      ..addEntries(
        _groupAyahs((ayah) => ayah.page).entries
            .where((entry) => entry.key != null)
            .map((entry) => MapEntry(entry.key!, entry.value)),
      );
  }

  Map<T, List<Ayah>> _groupAyahs<T>(T Function(Ayah ayah) keyOf) {
    final groups = <T, List<Ayah>>{};
    for (final ayah in _quranList) {
      groups.putIfAbsent(keyOf(ayah), () => <Ayah>[]).add(ayah);
    }
    return groups;
  }

  void togglePlay() {
    if (audioHandler.player.playing) {
      audioHandler.pause();
    } else {
      _hasActiveAudioSession = true;
      if (_currentAyah != null) {
        audioHandler.play();
      } else if (_ayahs.isNotEmpty) {
        playAyah(_ayahs.first);
      }
    }
    notifyListeners();
  }

  Future<void> stopAudio() async {
    try {
      await audioHandler.stop();
    } catch (e) {
      debugPrint('Error stopping Quran audio: $e');
    }
    _hasActiveAudioSession = false;
    if (!_isDisposed) notifyListeners();
  }

  Future<void> playNext() async {
    if (audioHandler.player.hasNext) {
      await audioHandler.skipToNext();
    } else {
      // Chuyển sang Surah tiếp theo
      final currentSurahIndex = _surahs.indexWhere(
        (s) => s.number == _currentSurah!.number,
      );
      if (currentSurahIndex < _surahs.length - 1) {
        await loadSurahDetail(_surahs[currentSurahIndex + 1]);
        if (_ayahs.isNotEmpty) {
          await playAyah(_ayahs.first);
        }
      }
    }
  }

  Future<void> playPrevious() async {
    if (audioHandler.player.hasPrevious) {
      await audioHandler.skipToPrevious();
    }
  }

  void seek(Duration position) {
    audioHandler.seek(position);
  }

  void setSpeed(double speed) {
    _playbackSpeed = speed;
    audioHandler.setSpeed(speed);
    notifyListeners();
    Hive.openBox(_prefsBox).then((box) => box.put('speed', speed)).catchError((
      Object e,
    ) {
      debugPrint('Could not save Quran audio speed: $e');
      return null;
    });
  }

  /// Sets how playback repeats: the current ayah, the whole surah a number
  /// of extra times, or forever. Memorisation sessions keep their own
  /// repetition and ignore it until they end.
  Future<void> setLoop(QuranLoop loop) async {
    _loop = loop;
    _surahLoopsLeft = loop.surahReplays;
    notifyListeners();
    await _applyLoop();
  }

  Future<void> _applyLoop() => audioHandler.setRepeatMode(
    _loop == QuranLoop.ayah && _hifz == null
        ? AudioServiceRepeatMode.one
        : AudioServiceRepeatMode.none,
  );

  /// The last ayah of the surah finished: start it over while the loop
  /// asks for more.
  void _onPlaylistCompleted() {
    if (_isDisposed || _hifz != null || _ayahs.isEmpty) return;
    final again = switch (_loop) {
      QuranLoop.infinite => true,
      QuranLoop.surah1 ||
      QuranLoop.surah2 ||
      QuranLoop.surah3 => _surahLoopsLeft > 0,
      _ => false,
    };
    if (!again) return;
    if (_loop != QuranLoop.infinite) _surahLoopsLeft--;
    unawaited(playAyah(_ayahs.first));
  }

  /// Jumps [offset] (negative to go back) within the ayah playing.
  void seekBy(Duration offset) {
    final duration = audioHandler.player.duration;
    var target = audioHandler.player.position + offset;
    if (target < Duration.zero) target = Duration.zero;
    if (duration != null && target > duration) target = duration;
    audioHandler.seek(target);
  }

  Future<void> _loadSpeed() async {
    try {
      final box = await Hive.openBox(_prefsBox);
      final v = box.get('speed');
      if (v is double && v > 0 && !_isDisposed) {
        _playbackSpeed = v;
        await audioHandler.setSpeed(v);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Could not read Quran audio speed: $e');
    }
  }

  void _notifyPlaybackSoon() {
    if (_isDisposed) return;
    if (_playbackNotifyThrottle?.isActive ?? false) return;
    _playbackNotifyThrottle = Timer(const Duration(milliseconds: 300), () {
      if (!_isDisposed) notifyListeners();
    });
  }

  @override
  void dispose() {
    _isDisposed = true;
    _playbackNotifyThrottle?.cancel();
    for (final subscription in _audioSubscriptions) {
      subscription.cancel();
    }
    _audioSubscriptions.clear();
    super.dispose();
  }
}

/// How Quran playback repeats (the audio settings sheet).
enum QuranLoop {
  off,
  ayah,
  surah1,
  surah2,
  surah3,
  infinite;

  /// Extra times the whole surah plays after the first.
  int get surahReplays => switch (this) {
    QuranLoop.surah1 => 1,
    QuranLoop.surah2 => 2,
    QuranLoop.surah3 => 3,
    _ => 0,
  };
}
