import 'package:hive/hive.dart';

part 'cycle_entry.g.dart';

@HiveType(typeId: 0)
class CycleEntry extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late DateTime startDate;

  @HiveField(2)
  DateTime? endDate;

  @HiveField(3)
  late int flowLevel; // 1=léger, 2=moyen, 3=abondant

  @HiveField(4)
  late String notes;

  CycleEntry({
    required this.id,
    required this.startDate,
    this.endDate,
    this.flowLevel = 2,
    this.notes = '',
  });

  int? duration() {
    if (endDate == null) return null;
    return endDate!.difference(startDate).inDays + 1;
  }

  bool isOngoing() => endDate == null;
}
