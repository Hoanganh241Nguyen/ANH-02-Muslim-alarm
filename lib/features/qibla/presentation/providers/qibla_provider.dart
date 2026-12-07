import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:adhan/adhan.dart';

/// Compass and location for the Qibla screen. The sensors only run while the
/// Qibla tab is on screen and the app is in the foreground.
class QiblaProvider extends ChangeNotifier with WidgetsBindingObserver {
  double? _direction;
  double? get direction => _direction;

  double? _qiblaDirection;
  double? get qiblaDirection => _qiblaDirection;

  double? _distanceToMecca;
  double? get distanceToMecca => _distanceToMecca;

  Position? _currentPosition;
  Position? get currentPosition => _currentPosition;

  StreamSubscription<CompassEvent>? _compassSubscription;
  StreamSubscription<Position>? _positionSubscription;
  bool _isPermissionGranted = false;
  bool get isPermissionGranted => _isPermissionGranted;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  QiblaProvider() {
    WidgetsBinding.instance.addObserver(this);
    init();
  }

  bool _tabVisible = false;
  bool _appVisible = true;
  bool get _shouldListen => _isPermissionGranted && _tabVisible && _appVisible;

  Future<void> init() async {
    await _checkPermissions();
    if (_isPermissionGranted) {
      _syncListening();
      // Initial location fetch
      await _updateLocation();
    }
  }

  /// Called by the main screen when the Qibla tab is shown or hidden.
  void setTabVisible(bool visible) {
    if (_tabVisible == visible) return;
    _tabVisible = visible;
    _syncListening();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final visible = state == AppLifecycleState.resumed;
    if (_appVisible == visible) return;
    _appVisible = visible;
    _syncListening();
  }

  void _syncListening() {
    if (_shouldListen) {
      if (_compassSubscription == null) _startListening();
    } else {
      _stopListening();
    }
  }

  void _stopListening() {
    _compassSubscription?.cancel();
    _compassSubscription = null;
    _positionSubscription?.cancel();
    _positionSubscription = null;
  }

  Future<void> _checkPermissions() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _errorMessage = 'Location services are disabled.';
      notifyListeners();
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _errorMessage = 'Location permissions are denied';
        notifyListeners();
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _errorMessage = 'Location permissions are permanently denied.';
      notifyListeners();
      return;
    }

    _errorMessage = '';
    _isPermissionGranted = true;
    notifyListeners();
  }

  void _startListening() {
    _stopListening();
    _compassSubscription = FlutterCompass.events?.listen((event) {
      double? heading = event.heading;
      if (heading == null) return;

      if (_direction == null) {
        _direction = heading;
      } else {
        // Hệ số 0.5: Tăng tốc độ phản hồi mà vẫn giữ được sự ổn định
        double diff = heading - _direction!;
        if (diff > 180) diff -= 360;
        if (diff < -180) diff += 360;
        _direction = _direction! + (diff * 0.5);
      }
      notifyListeners();
    });

    // Qibla direction only needs city-level accuracy; high accuracy makes
    // Google prompt for "Location Accuracy" again on every request.
    _positionSubscription =
        Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.low,
            distanceFilter: 100,
          ),
        ).listen(
          (Position position) {
            _currentPosition = position;
            _calculateQiblaData(position);
          },
          onError: (Object e) {
            _errorMessage = 'Failed to get location: $e';
            notifyListeners();
          },
        );
  }

  Future<void> _updateLocation() async {
    try {
      _currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
        timeLimit: const Duration(seconds: 15),
      );
      if (_currentPosition != null) {
        _calculateQiblaData(_currentPosition!);
      }
    } catch (e) {
      _errorMessage = 'Failed to get location: $e';
      notifyListeners();
    }
  }

  void _calculateQiblaData(Position position) {
    final coordinates = Coordinates(position.latitude, position.longitude);
    _qiblaDirection = Qibla(coordinates).direction;

    _distanceToMecca =
        Geolocator.distanceBetween(
          position.latitude,
          position.longitude,
          21.422487, // Precision Kaaba Latitude
          39.826206, // Precision Kaaba Longitude
        ) /
        1000;

    notifyListeners();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopListening();
    super.dispose();
  }
}
