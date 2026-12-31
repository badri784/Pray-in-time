import 'dart:developer';

import 'package:adhan/adhan.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../alarm.dart';
import 'prayer_time_state.dart';

class PrayerTimeCubit extends Cubit<PrayerTimeState> {
  PrayerTimeCubit() : super(PrayerTimeInitial());

  static const String errLocationDisabled = 'location_disabled';
  static const String errLocationDenied = 'location_denied';
  static const String errLocationPermanentlyDenied =
      'location_permanently_denied';
  static const String errLoadCity = 'load_city_error';
  static const String errLoadPrayerTimes = 'load_prayer_times_error';

  Future<bool> getLoactionPermisons() async {
    final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      debugPrint('Location services are disabled.');
      emit(PrayerTimeError(errLocationDisabled));
      return false;
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        emit(PrayerTimeError(errLocationDenied));
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      emit(PrayerTimeError(errLocationPermanentlyDenied));
      return false;
    }
    return true;
  }

  Future<void> getMyCoordinates() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final double? getSavedLat = prefs.getDouble('saved_lat');
      final double? getSavedLng = prefs.getDouble('saved_lng');
      if (getSavedLng == null || getSavedLat == null) {
        await getPrayerTimes();
      } else {
        final Coordinates myCoordinates = Coordinates(getSavedLat, getSavedLng);
        final CalculationParameters params = buildPrayerParams();
        final DateComponents date = DateComponents.from(DateTime.now());
        final PrayerTimes prayerTimes = PrayerTimes(
          myCoordinates,
          date,
          params,
        );
        emit(PrayerTimeLoaded(prayerTimes));
        schedulePrayerAlarms(myCoordinates);
      }
    } catch (massage) {
      emit(PrayerTimeError(massage.toString()));
    }
  }

  Future<Position?> _getCachedPosition() async {
    try {
      final Position? fused = await Geolocator.getLastKnownPosition();
      if (fused != null) return fused;
    } catch (_) {}
    try {
      return await Geolocator.getLastKnownPosition(
        forceAndroidLocationManager: true,
      );
    } catch (_) {
      return null;
    }
  }

  Future<Position?> _getFreshPosition() async {
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: AndroidSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: const Duration(seconds: 12),
        ),
      );
    } catch (e) {
      debugPrint('High-accuracy GPS failed/timed out: $e');
    }
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: AndroidSettings(
          accuracy: LocationAccuracy.low,
          forceLocationManager: true,
          timeLimit: const Duration(seconds: 8),
        ),
      );
    } catch (e) {
      debugPrint('LocationManager fallback failed: $e');
      return null;
    }
  }

  Future<void> _refreshPositionSilently(
    SharedPreferences prefs,
    Coordinates fallback,
  ) async {
    final Position? fresh = await _getFreshPosition();
    if (fresh == null || isClosed) return;

    final bool movedSignificantly =
        (fresh.latitude - fallback.latitude).abs() > 0.01 ||
        (fresh.longitude - fallback.longitude).abs() > 0.01;

    await prefs.setDouble('saved_lat', fresh.latitude);
    await prefs.setDouble('saved_lng', fresh.longitude);
    if (!movedSignificantly || isClosed) return;

    await prefs.remove('cityName');
    final Coordinates updated = Coordinates(fresh.latitude, fresh.longitude);
    final PrayerTimes prayerTimes = PrayerTimes(
      updated,
      DateComponents.from(DateTime.now()),
      buildPrayerParams(),
    );
    emit(PrayerTimeLoaded(prayerTimes));
    await schedulePrayerAlarms(updated, force: true);
  }

  Future<void> getPrayerTimes() async {
    emit(PrayerTimeLoading());
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final double? savedLat = prefs.getDouble('saved_lat');
      final double? savedLng = prefs.getDouble('saved_lng');
      log('saved loaction ======= $savedLat');
      log('saved loaction ======= $savedLng');

      Position? position;
      bool usedCachedOnFirstLaunch = false;
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied && savedLat == null) {
        permission = await Geolocator.requestPermission();
      }
      final bool hasPermission =
          permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always;

      if (hasPermission) {
        if (savedLat == null || savedLng == null) {
          position = await _getCachedPosition();
          if (position != null) {
            usedCachedOnFirstLaunch = true;
          } else if (serviceEnabled) {
            position = await _getFreshPosition();
          }
        } else {
          if (serviceEnabled) {
            position = await _getFreshPosition();
          }
          position ??= await _getCachedPosition();
        }
      }

      final Coordinates myCoordinates;

      if (position != null) {
        await prefs.setDouble('saved_lat', position.latitude);
        await prefs.setDouble('saved_lng', position.longitude);
        await prefs.remove('cityName');
        myCoordinates = Coordinates(position.latitude, position.longitude);
      } else if (savedLat != null && savedLng != null) {
        myCoordinates = Coordinates(savedLat, savedLng);
      } else if (permission == LocationPermission.deniedForever) {
        emit(PrayerTimeError(errLocationPermanentlyDenied));
        return;
      } else if (permission == LocationPermission.denied) {
        emit(PrayerTimeError(errLocationDenied));
        return;
      } else {
        emit(PrayerTimeError(errLocationDisabled));
        return;
      }

      final CalculationParameters params = buildPrayerParams();
      final DateComponents date = DateComponents.from(DateTime.now());
      final PrayerTimes prayerTimes = PrayerTimes(myCoordinates, date, params);

      emit(PrayerTimeLoaded(prayerTimes));

      try {
        await schedulePrayerAlarms(myCoordinates, force: true);
      } catch (alarmError) {
        emit(PrayerTimeError('⚠️ Failed to schedule alarms: $alarmError'));
      }

      if (usedCachedOnFirstLaunch && serviceEnabled && !isClosed) {
        _refreshPositionSilently(prefs, myCoordinates);
      }
    } catch (e) {
      emit(PrayerTimeError(errLoadPrayerTimes));
    }
  }
}
