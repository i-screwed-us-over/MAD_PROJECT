class AppSettings {
  final int tempUnit;
  final int windSpeedUnit;
  final int distanceUnit;
  final int timeFormat;
  final int backgroundMode;
  final int autoHideUIDelay;
  final int apiRefreshFrequency;

  const AppSettings({
    this.tempUnit = 0,
    this.windSpeedUnit = 0,
    this.distanceUnit = 0,
    this.timeFormat = 0,
    this.backgroundMode = 0,
    this.autoHideUIDelay = 5,
    this.apiRefreshFrequency = 15,
  });

  AppSettings copyWith({
    int? tempUnit,
    int? windSpeedUnit,
    int? distanceUnit,
    int? timeFormat,
    int? backgroundMode,
    int? autoHideUIDelay,
    int? apiRefreshFrequency,
  }) {
    return AppSettings(
      tempUnit: tempUnit ?? this.tempUnit,
      windSpeedUnit: windSpeedUnit ?? this.windSpeedUnit,
      distanceUnit: distanceUnit ?? this.distanceUnit,
      timeFormat: timeFormat ?? this.timeFormat,
      backgroundMode: backgroundMode ?? this.backgroundMode,
      autoHideUIDelay: autoHideUIDelay ?? this.autoHideUIDelay,
      apiRefreshFrequency: apiRefreshFrequency ?? this.apiRefreshFrequency,
    );
  }
}
