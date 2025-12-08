import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hawahawa/constants/colors.dart';
import 'package:hawahawa/providers/settings_provider.dart';
import 'package:hawahawa/providers/location_provider.dart';
import 'package:hawahawa/widgets/scene_panel.dart';
import 'package:hawahawa/screens/map_picker_screen.dart';
import 'package:hawahawa/screens/search_location_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return Scaffold(
      backgroundColor: kDarkPrimary,
      appBar: AppBar(
        title: const Text('SETTINGS'),
        backgroundColor: kDarkPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScenePanel(
            minWidth: double.infinity,
            minHeight: 120,
            showBorder: true,
            borderWidth: 1,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Temperature Unit',
                    style: TextStyle(
                      color: kDarkText,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildOptionButton(
                          context,
                          'Celsius (°C)',
                          settings.tempUnit == 0,
                          () => ref
                              .read(settingsProvider.notifier)
                              .setTempUnit(0),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildOptionButton(
                          context,
                          'Fahrenheit (°F)',
                          settings.tempUnit == 1,
                          () => ref
                              .read(settingsProvider.notifier)
                              .setTempUnit(1),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ScenePanel(
            minWidth: double.infinity,
            minHeight: 120,
            showBorder: true,
            borderWidth: 1,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Wind Speed Unit',
                    style: TextStyle(
                      color: kDarkText,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildOptionButton(
                          context,
                          'm/s',
                          settings.windSpeedUnit == 0,
                          () => ref
                              .read(settingsProvider.notifier)
                              .setWindSpeedUnit(0),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildOptionButton(
                          context,
                          'km/h',
                          settings.windSpeedUnit == 1,
                          () => ref
                              .read(settingsProvider.notifier)
                              .setWindSpeedUnit(1),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildOptionButton(
                          context,
                          'mph',
                          settings.windSpeedUnit == 2,
                          () => ref
                              .read(settingsProvider.notifier)
                              .setWindSpeedUnit(2),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ScenePanel(
            minWidth: double.infinity,
            minHeight: 120,
            showBorder: true,
            borderWidth: 1,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Distance Unit',
                    style: TextStyle(
                      color: kDarkText,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildOptionButton(
                          context,
                          'Kilometers',
                          settings.distanceUnit == 0,
                          () => ref
                              .read(settingsProvider.notifier)
                              .setDistanceUnit(0),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildOptionButton(
                          context,
                          'Miles',
                          settings.distanceUnit == 1,
                          () => ref
                              .read(settingsProvider.notifier)
                              .setDistanceUnit(1),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ScenePanel(
            minWidth: double.infinity,
            minHeight: 120,
            showBorder: true,
            borderWidth: 1,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Time Format',
                    style: TextStyle(
                      color: kDarkText,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildOptionButton(
                          context,
                          '24 Hour',
                          settings.timeFormat == 0,
                          () => ref
                              .read(settingsProvider.notifier)
                              .setTimeFormat(0),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildOptionButton(
                          context,
                          '12 Hour (AM/PM)',
                          settings.timeFormat == 1,
                          () => ref
                              .read(settingsProvider.notifier)
                              .setTimeFormat(1),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ScenePanel(
            minWidth: double.infinity,
            minHeight: 120,
            showBorder: true,
            borderWidth: 1,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Background Mode',
                    style: TextStyle(
                      color: kDarkText,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildOptionButton(
                    context,
                    'Realtime Weather',
                    settings.backgroundMode == 0,
                    () => ref
                        .read(settingsProvider.notifier)
                        .setBackgroundMode(0),
                  ),
                  const SizedBox(height: 8),
                  _buildOptionButton(
                    context,
                    'Custom Gradient',
                    settings.backgroundMode == 1,
                    () => ref
                        .read(settingsProvider.notifier)
                        .setBackgroundMode(1),
                  ),
                  const SizedBox(height: 8),
                  _buildOptionButton(
                    context,
                    'Static Gradient',
                    settings.backgroundMode == 2,
                    () => ref
                        .read(settingsProvider.notifier)
                        .setBackgroundMode(2),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'LOCATION MANAGEMENT',
            style: TextStyle(
              color: kDarkAccent,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ScenePanel(
            minWidth: double.infinity,
            minHeight: 140,
            showBorder: true,
            borderWidth: 1,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ElevatedButton.icon(
                    onPressed: () async {
                      final location = await ref
                          .read(locationProvider.notifier)
                          .requestGpsLocation();
                      if (location != null && context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Location updated: ${location.displayName}',
                            ),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.location_on),
                    label: const Text('Use GPS Location'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kDarkAccent,
                      foregroundColor: kDarkText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () async {
                      final location = await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const MapPickerScreen(),
                        ),
                      );
                      if (location != null && context.mounted) {
                        ref
                            .read(locationProvider.notifier)
                            .setLocation(location);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Location updated: ${location.displayName}',
                            ),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.map),
                    label: const Text('Select from Map'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kDarkAccent,
                      foregroundColor: kDarkText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () async {
                      final location = await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const SearchLocationScreen(),
                        ),
                      );
                      if (location != null && context.mounted) {
                        ref
                            .read(locationProvider.notifier)
                            .setLocation(location);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Location updated: ${location.displayName}',
                            ),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.search),
                    label: const Text('Search Location'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kDarkAccent,
                      foregroundColor: kDarkText,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Reset Button
          ScenePanel(
            minWidth: double.infinity,
            minHeight: 80,
            showBorder: true,
            borderWidth: 1,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton.icon(
                onPressed: () async {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                      backgroundColor: kDarkSecondary,
                      title: const Text('Reset App?'),
                      content: const Text(
                        'This will clear your location and reset all settings to defaults.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () async {
                            await ref
                                .read(locationProvider.notifier)
                                .resetDebugData();
                            if (context.mounted) {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('App reset successfully'),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            'Reset',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Reset Location & Settings'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent.withValues(alpha: 0.3),
                  foregroundColor: Colors.red,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionButton(
    BuildContext context,
    String label,
    bool selected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: selected
              ? kDarkAccent.withValues(alpha: 0.3)
              : kDarkSecondary.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? kDarkAccent : kDarkAccent.withValues(alpha: 0.2),
            width: selected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: selected ? kDarkText : kDarkText.withValues(alpha: 0.7),
              fontSize: 14,
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
