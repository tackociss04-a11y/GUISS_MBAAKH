import '../models/cycle_entry.dart';

enum CyclePhase { menstrual, follicular, ovulation, luteal }

class CycleService {
  static const int defaultCycleLength = 28;

  static DateTime? predictNextPeriod(List<CycleEntry> cycles) {
    if (cycles.isEmpty) return null;
    final avg = calculateAvgCycle(cycles);
    final sorted = List<CycleEntry>.from(cycles)
      ..sort((a, b) => b.startDate.compareTo(a.startDate));
    return sorted.first.startDate.add(Duration(days: avg));
  }

  static int calculateAvgCycle(List<CycleEntry> cycles) {
    final sorted = List<CycleEntry>.from(cycles)
      ..sort((a, b) => a.startDate.compareTo(b.startDate));
    if (sorted.length < 2) return defaultCycleLength;
    final recent = sorted.length > 3 ? sorted.sublist(sorted.length - 4) : sorted;
    int total = 0;
    int count = 0;
    for (int i = 1; i < recent.length; i++) {
      total += recent[i].startDate.difference(recent[i - 1].startDate).inDays;
      count++;
    }
    return count > 0 ? (total / count).round() : defaultCycleLength;
  }

  static CyclePhase getCurrentPhase(List<CycleEntry> cycles, int avgCycleLength) {
    final day = getCycleDay(cycles, avgCycleLength);
    final avgPeriod = _avgPeriodLength(cycles);
    if (day <= avgPeriod) return CyclePhase.menstrual;
    if (day <= 13) return CyclePhase.follicular;
    if (day <= 16) return CyclePhase.ovulation;
    return CyclePhase.luteal;
  }

  static int getCycleDay(List<CycleEntry> cycles, int avgCycleLength) {
    if (cycles.isEmpty) return 1;
    final sorted = List<CycleEntry>.from(cycles)
      ..sort((a, b) => b.startDate.compareTo(a.startDate));
    final lastStart = sorted.first.startDate;
    final today = DateTime.now();
    final diff = today.difference(lastStart).inDays + 1;
    return diff.clamp(1, avgCycleLength);
  }

  static int _avgPeriodLength(List<CycleEntry> cycles) {
    final withEnd = cycles.where((c) => c.endDate != null).toList();
    if (withEnd.isEmpty) return 5;
    final total = withEnd.fold<int>(0, (sum, c) => sum + (c.duration() ?? 5));
    return (total / withEnd.length).round();
  }

  static String phaseName(CyclePhase phase) {
    switch (phase) {
      case CyclePhase.menstrual:
        return 'Phase menstruelle';
      case CyclePhase.follicular:
        return 'Phase folliculaire';
      case CyclePhase.ovulation:
        return 'Ovulation';
      case CyclePhase.luteal:
        return 'Phase lutéale';
    }
  }

  static String phaseDescription(CyclePhase phase) {
    switch (phase) {
      case CyclePhase.menstrual:
        return 'Ton corps se renouvelle. Prends soin de toi, repose-toi et hydrate-toi bien.';
      case CyclePhase.follicular:
        return 'Ton énergie remonte ! C\'est le bon moment pour démarrer de nouveaux projets.';
      case CyclePhase.ovulation:
        return 'Tu es au maximum de ton énergie et de ta créativité. Profite-en !';
      case CyclePhase.luteal:
        return 'Ton corps se prépare. Écoute-le et favorise le calme et la douceur.';
    }
  }

  static int phaseNumber(CyclePhase phase) {
    switch (phase) {
      case CyclePhase.menstrual:
        return 1;
      case CyclePhase.follicular:
        return 2;
      case CyclePhase.ovulation:
        return 3;
      case CyclePhase.luteal:
        return 4;
    }
  }
}
