import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'user_settings.g.dart';

@HiveType(typeId: 2)
class UserSettings extends HiveObject {
  @HiveField(0)
  int avgCycleLength;

  @HiveField(1)
  int avgPeriodLength;

  @HiveField(2)
  bool notifEnabled;

  @HiveField(3)
  int notifDaysBefore;

  @HiveField(4)
  String ringtone;

  @HiveField(5)
  bool pinEnabled;

  @HiveField(6)
  String? pin;

  @HiveField(7)
  bool darkMode;

  @HiveField(8)
  bool discretMode;

  @HiveField(9)
  int notifHour;

  @HiveField(10)
  int notifMinute;

  UserSettings({
    this.avgCycleLength = 28,
    this.avgPeriodLength = 5,
    this.notifEnabled = true,
    this.notifDaysBefore = 3,
    this.ringtone = 'default',
    this.pinEnabled = false,
    this.pin,
    this.darkMode = false,
    this.discretMode = false,
    this.notifHour = 9,
    this.notifMinute = 0,
  });

  ThemeMode get themeMode => darkMode ? ThemeMode.dark : ThemeMode.light;

  UserSettings.clone(UserSettings other)
      : avgCycleLength = other.avgCycleLength,
        avgPeriodLength = other.avgPeriodLength,
        notifEnabled = other.notifEnabled,
        notifDaysBefore = other.notifDaysBefore,
        ringtone = other.ringtone,
        pinEnabled = other.pinEnabled,
        pin = other.pin,
        darkMode = other.darkMode,
        discretMode = other.discretMode,
        notifHour = other.notifHour,
        notifMinute = other.notifMinute;
}
