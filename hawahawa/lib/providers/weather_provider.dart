import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hawahawa/models/weather_model.dart';
import 'package:hawahawa/services/weather_engine.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class WeatherNotifier extends StateNotifier<WeatherReport?> {
  final WeatherEngine _engine = MockWeatherEngine();

  WeatherNotifier() : super(null) {
    _engine.initialize();
  }

  Future<void> fetchWeather(
    double latitude,
    double longitude,
    String locationName,
  ) async {
    try {
      final current = await _engine.fetchCurrentWeather(latitude, longitude);
      final hourly = await _engine.getHourlyForecast(latitude, longitude);
      final daily = await _engine.getDailyForecast(latitude, longitude);

      final currentData = current.isNotEmpty
          ? WeatherData(
              timestamp: DateTime.now().toIso8601String(),
              values: current,
            )
          : null;

      final hourlyData = hourly
          .map(
            (h) => WeatherData(
              timestamp: h['timestamp'] ?? DateTime.now().toIso8601String(),
              values: h,
            ),
          )
          .toList();

      final dailyData = daily
          .map(
            (d) => WeatherData(
              timestamp: d['timestamp'] ?? DateTime.now().toIso8601String(),
              values: d,
            ),
          )
          .toList();

      state = WeatherReport(
        locationName: locationName,
        current: currentData,
        hourly: hourlyData,
        daily: dailyData,
        timezoneOffset: 0,
      );

      await _cacheWeatherReport(state!);
    } catch (e) {
      debugPrint('Weather fetch error: $e');
      final cached = await _loadCachedWeatherReport();
      state = cached;
    }
  }

  Future<void> _cacheWeatherReport(WeatherReport report) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final weatherJson = jsonEncode({
        'locationName': report.locationName,
        'timezoneOffset': report.timezoneOffset,
        'current': report.current != null
            ? {
                'timestamp': report.current!.timestamp,
                'values': report.current!.values,
              }
            : null,
        'hourly': report.hourly
            .map((w) => {'timestamp': w.timestamp, 'values': w.values})
            .toList(),
        'daily': report.daily
            .map((w) => {'timestamp': w.timestamp, 'values': w.values})
            .toList(),
        'cachedAt': DateTime.now().toIso8601String(),
      });
      await prefs.setString('cached_weather', weatherJson);
    } catch (e) {
      debugPrint('Cache error: $e');
    }
  }

  Future<WeatherReport?> _loadCachedWeatherReport() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final weatherJson = prefs.getString('cached_weather');

      if (weatherJson == null) return null;

      final decoded = jsonDecode(weatherJson);

      final current = decoded['current'] != null
          ? WeatherData(
              timestamp: decoded['current']['timestamp'],
              values: Map<String, dynamic>.from(decoded['current']['values']),
            )
          : null;

      final hourly = (decoded['hourly'] as List? ?? [])
          .map(
            (w) => WeatherData(
              timestamp: w['timestamp'],
              values: Map<String, dynamic>.from(w['values']),
            ),
          )
          .toList();

      final daily = (decoded['daily'] as List? ?? [])
          .map(
            (w) => WeatherData(
              timestamp: w['timestamp'],
              values: Map<String, dynamic>.from(w['values']),
            ),
          )
          .toList();

      return WeatherReport(
        locationName: decoded['locationName'],
        current: current,
        hourly: hourly,
        daily: daily,
        timezoneOffset: (decoded['timezoneOffset'] as num?)?.toDouble() ?? 0,
      );
    } catch (e) {
      debugPrint('Cache load error: $e');
      return null;
    }
  }

  void clearWeather() {
    state = null;
  }
}

final weatherProvider = StateNotifierProvider<WeatherNotifier, WeatherReport?>((
  ref,
) {
  return WeatherNotifier();
});
