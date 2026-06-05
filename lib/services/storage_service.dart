import 'package:hive_flutter/hive_flutter.dart';
import '../models/cycle_entry.dart';
import '../models/user_settings.dart';
import '../models/symptom_entry.dart';

class StorageService {
  static const String cyclesBox = 'cycles';
  static const String settingsBox = 'settings';
  static const String symptomsBox = 'symptoms';

  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(CycleEntryAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(UserSettingsAdapter());
    if (!Hive.isAdapterRegistered(3)) Hive.registerAdapter(SymptomEntryAdapter());
    if (!Hive.isBoxOpen(cyclesBox)) await Hive.openBox<CycleEntry>(cyclesBox);
    if (!Hive.isBoxOpen(settingsBox)) await Hive.openBox<UserSettings>(settingsBox);
    if (!Hive.isBoxOpen(symptomsBox)) await Hive.openBox<SymptomEntry>(symptomsBox);
  }

  // --- Cycles ---
  static Box<CycleEntry> get cycles => Hive.box<CycleEntry>(cyclesBox);

  static Future<void> saveCycle(CycleEntry entry) async {
    await cycles.put(entry.id, entry);
  }

  static List<CycleEntry> getAllCycles() {
    return cycles.values.toList()
      ..sort((a, b) => b.startDate.compareTo(a.startDate));
  }

  static Future<void> deleteCycle(String id) async {
    await cycles.delete(id);
  }

  // --- Settings ---
  static Box<UserSettings> get settingsStore =>
      Hive.box<UserSettings>(settingsBox);

  static UserSettings getSettings() {
    return settingsStore.get('settings') ?? UserSettings();
  }

  static Future<void> saveSettings(UserSettings s) async {
    await settingsStore.put('settings', s);
  }

  // --- Symptoms ---
  static Box<SymptomEntry> get symptoms => Hive.box<SymptomEntry>(symptomsBox);

  static Future<void> saveSymptoms(SymptomEntry entry) async {
    await symptoms.put(entry.dateKey, entry);
  }

  static SymptomEntry? getSymptomsForDay(DateTime date) {
    return symptoms.get(SymptomEntry.keyFromDate(date));
  }

  static List<SymptomEntry> getAllSymptoms() {
    return symptoms.values.toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  static List<SymptomEntry> getSymptomsInRange(DateTime from, DateTime to) {
    final f = DateTime(from.year, from.month, from.day);
    final t = DateTime(to.year, to.month, to.day);
    return symptoms.values
        .where((e) {
          final d = DateTime(e.date.year, e.date.month, e.date.day);
          return !d.isBefore(f) && !d.isAfter(t);
        })
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  static Future<void> deleteSymptoms(DateTime date) async {
    await symptoms.delete(SymptomEntry.keyFromDate(date));
  }
}