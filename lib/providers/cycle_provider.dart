import 'dart:async' show unawaited;
import 'package:flutter/foundation.dart';
import '../models/cycle_entry.dart';
import '../models/user_settings.dart';
import '../models/symptom_entry.dart';
import '../services/cycle_service.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';

class CycleProvider extends ChangeNotifier {
  List<CycleEntry> _cycles = [];
  UserSettings _settings = UserSettings();
  Map<String, SymptomEntry> _symptomsCache = {};

  List<CycleEntry> get cycles => _cycles;
  UserSettings get settings => _settings;

  void load() {
    _cycles = StorageService.getAllCycles();
    _settings = StorageService.getSettings();
    final all = StorageService.getAllSymptoms();
    _symptomsCache = {for (final e in all) e.dateKey: e};
    _scheduleNotification();
    notifyListeners();
  }

  // --- Cycle computed props ---

  int get avgCycleLength => CycleService.calculateAvgCycle(_cycles);

  CyclePhase get currentPhase =>
      CycleService.getCurrentPhase(_cycles, avgCycleLength);

  int get cycleDay => CycleService.getCycleDay(_cycles, avgCycleLength);

  DateTime? get nextPeriodDate => CycleService.predictNextPeriod(_cycles);

  int? get daysUntilNextPeriod {
    final next = nextPeriodDate;
    if (next == null) return null;
    return next.difference(DateTime.now()).inDays;
  }

  bool get isPeriodOngoing {
    if (_cycles.isEmpty) return false;
    return _cycles.first.isOngoing();
  }

  // --- Period actions ---

  Future<void> startPeriod({DateTime? date}) async {
    final start = _stripTime(date ?? DateTime.now());
    final entry = CycleEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      startDate: start,
      flowLevel: 2,
    );
    await StorageService.saveCycle(entry);
    load();
  }

  Future<void> endPeriod({DateTime? date}) async {
    if (_cycles.isEmpty) return;
    final ongoing = _cycles.firstWhere(
      (c) => c.isOngoing(),
      orElse: () => _cycles.first,
    );
    ongoing.endDate = _stripTime(date ?? DateTime.now());
    await StorageService.saveCycle(ongoing);
    load();
  }

  Future<void> updateOngoingStartDate(DateTime newDate) async {
    if (_cycles.isEmpty) return;
    final ongoing = _cycles.firstWhere(
      (c) => c.isOngoing(),
      orElse: () => _cycles.first,
    );
    ongoing.startDate = _stripTime(newDate);
    await StorageService.saveCycle(ongoing);
    load();
  }

  Future<void> cancelOngoingPeriod() async {
    if (_cycles.isEmpty) return;
    final ongoing = _cycles.firstWhere(
      (c) => c.isOngoing(),
      orElse: () => _cycles.first,
    );
    await StorageService.deleteCycle(ongoing.id);
    load();
  }

  /// Réinitialise la période en cours : remet la date de début à aujourd'hui
  /// et supprime la date de fin (rend la période en cours).
  Future<void> resetOngoingPeriodToToday({DateTime? toDate}) async {
    if (_cycles.isEmpty) return;
    final ongoing = _cycles.firstWhere(
      (c) => c.isOngoing(),
      orElse: () => _cycles.first,
    );
    final newStart = _stripTime(toDate ?? DateTime.now());
    ongoing.startDate = newStart;
    ongoing.endDate = null;
    await StorageService.saveCycle(ongoing);
    load();
  }

  // --- Settings ---

  Future<void> saveSettings(UserSettings s) async {
    await StorageService.saveSettings(s);
    _settings = s;
    _scheduleNotification();
    notifyListeners();
  }

  // --- Calendar helpers ---

  bool isPeriodDay(DateTime day) {
    final d = _stripTime(day);
    return _cycles.any((c) {
      final end = c.endDate ?? _stripTime(DateTime.now());
      return !d.isBefore(c.startDate) && !d.isAfter(end);
    });
  }

  bool isOvulationDay(DateTime day) {
    if (_cycles.isEmpty) return false;
    for (final cycle in _cycles) {
      final ovDay = cycle.startDate.add(Duration(days: avgCycleLength - 14));
      if (day.difference(ovDay).inDays.abs() <= 1) return true;
    }
    return false;
  }

  int cycleDayForDate(DateTime date) {
    final d = _stripTime(date);
    if (_cycles.isEmpty) return 1;
    final sorted = List<CycleEntry>.from(_cycles)
      ..sort((a, b) => b.startDate.compareTo(a.startDate));
    for (final cycle in sorted) {
      if (!d.isBefore(cycle.startDate)) {
        final diff = d.difference(cycle.startDate).inDays + 1;
        return diff.clamp(1, avgCycleLength);
      }
    }
    return 1;
  }

  // --- Symptoms ---

  bool get hasSymptomToday {
    final key = SymptomEntry.keyFromDate(DateTime.now());
    return _symptomsCache.containsKey(key);
  }

  SymptomEntry? getSymptomsForDay(DateTime date) {
    return _symptomsCache[SymptomEntry.keyFromDate(date)];
  }

  Future<void> saveSymptoms(SymptomEntry entry) async {
    await StorageService.saveSymptoms(entry);
    _symptomsCache[entry.dateKey] = entry;
    notifyListeners();
  }

  Future<void> deleteSymptoms(DateTime date) async {
    await StorageService.deleteSymptoms(date);
    _symptomsCache.remove(SymptomEntry.keyFromDate(date));
    notifyListeners();
  }

  List<SymptomEntry> getSymptomsInRange(DateTime from, DateTime to) {
    final f = DateTime(from.year, from.month, from.day);
    final t = DateTime(to.year, to.month, to.day);
    return _symptomsCache.values.where((e) {
      final d = DateTime(e.date.year, e.date.month, e.date.day);
      return !d.isBefore(f) && !d.isAfter(t);
    }).toList()..sort((a, b) => b.date.compareTo(a.date));
  }

  List<SymptomEntry> getAllSymptoms() {
    return _symptomsCache.values.toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  // --- Private ---

  DateTime _stripTime(DateTime d) => DateTime(d.year, d.month, d.day);

  void _scheduleNotification() {
    unawaited(
      NotificationService.schedule(
        nextPeriodDate: nextPeriodDate,
        daysBefore: _settings.notifDaysBefore,
        hour: _settings.notifHour,
        minute: _settings.notifMinute,
        enabled: _settings.notifEnabled,
        discretMode: _settings.discretMode,
      ),
    );
  }
}
