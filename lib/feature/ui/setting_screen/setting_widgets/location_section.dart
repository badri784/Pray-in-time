import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';
import 'package:geocoding/geocoding.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/logic/prayer_time_cubit.dart';
import '../../../../core/logic/prayer_time_state.dart';
import '../../../../core/theming/app_palette.dart';
import 'ambr_container.dart';
import 'settings_listtile.dart';

class LocationSection extends StatefulWidget {
  const LocationSection({super.key});

  @override
  State<LocationSection> createState() => _LocationSectionState();
}

class _LocationSectionState extends State<LocationSection> {
  late Future<String?> _cityFuture;

  @override
  void initState() {
    super.initState();
    _cityFuture = _loadSavedCity();
  }

  Future<void> saveCityName(String cityName) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('cityName', cityName);
    } catch (e) {
      debugPrint('Failed to save city name: $e');
    }
  }

  Future<String> getCityName() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final double? lat = prefs.getDouble('saved_lat');
      final double? lng = prefs.getDouble('saved_lng');
      if (lat == null || lng == null) {
        return '';
      }
      final Geocoding geocoding = Geocoding();
      final List<Placemark> placemarks = await geocoding
          .placemarkFromCoordinates(lat, lng)
          .timeout(const Duration(seconds: 5));
      if (placemarks.isNotEmpty) {
        final Placemark place = placemarks.first;
        final String area = place.administrativeArea ?? '';
        final String country = place.country ?? '';
        if (area.isNotEmpty && country.isNotEmpty) {
          return '$area, $country';
        } else if (area.isNotEmpty) {
          return area;
        } else if (country.isNotEmpty) {
          return country;
        }
      }
    } catch (e) {
      return '';
    }
    return '';
  }

  Future<String?> _loadSavedCity() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? cityname = prefs.getString('cityName');
    log('City Name In location setting: $cityname');
    if (cityname == null ||
        cityname.trim().isEmpty ||
        cityname == 'Unknown Location') {
      final String fetched = await getCityName();
      if (fetched.isNotEmpty) {
        await saveCityName(fetched);
        return fetched;
      }
      return null;
    }
    return cityname;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.locationSection,
          style: context.adaptiveFont(
            color: p.textMuted,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        const Gap(8),
        Material(
          color: p.card,
          shape: p.cardShape(radius: 12.r),
          clipBehavior: Clip.antiAlias,
          child: BlocListener<PrayerTimeCubit, PrayerTimeState>(
            listenWhen: (previous, current) => current is PrayerTimeLoaded,
            listener: (context, state) {
              setState(() {
                _cityFuture = _loadSavedCity();
              });
            },
            child: FutureBuilder<String?>(
              future: _cityFuture,
              builder: (context, snapshot) {
                final String city =
                    snapshot.connectionState == ConnectionState.waiting
                    ? l10n.loading
                    : (snapshot.data ?? l10n.cityNotFound);
                return ListTileSetting(
                  text: l10n.currentLocation,
                  subtitle: l10n.autoDetectSubtitle(city),
                  leading: const AmberContainer(icon: Icons.location_on),
                  trailing: Icon(Icons.done_sharp, color: p.accent),
                  textStyle: context.adaptiveFont(
                    color: p.textPrimary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  subtitleStyle: context.adaptiveFont(
                    color: p.textMuted,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
