import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/cycle_entry.dart';
import '../providers/cycle_provider.dart';
import '../theme/app_theme.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return Consumer<CycleProvider>(
      builder: (context, provider, _) {
        final topPadding = MediaQuery.of(context).padding.top;
        return Scaffold(
          body: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(24, topPadding + 16, 24, 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF9575CD), Color(0xFF5E35B1)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                    bottomRight: Radius.circular(32),
                  ),
                ),
                child: const Text(
                  'Calendrier',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: TableCalendar(
                          firstDay: DateTime.now().subtract(
                            const Duration(days: 365),
                          ),
                          lastDay: DateTime.now().add(
                            const Duration(days: 365),
                          ),
                          focusedDay: _focusedDay,
                          selectedDayPredicate: (day) =>
                              isSameDay(_selectedDay, day),
                          onDaySelected: (selected, focused) {
                            setState(() {
                              _selectedDay = selected;
                              _focusedDay = focused;
                            });
                          },
                          onPageChanged: (focused) {
                            setState(() => _focusedDay = focused);
                          },
                          calendarStyle: CalendarStyle(
                            todayDecoration: BoxDecoration(
                              color: AppColors.secondary.withValues(
                                alpha: 0.35,
                              ),
                              shape: BoxShape.circle,
                            ),
                            selectedDecoration: const BoxDecoration(
                              color: AppColors.secondary,
                              shape: BoxShape.circle,
                            ),
                            defaultTextStyle: const TextStyle(fontSize: 14),
                            weekendTextStyle: const TextStyle(
                              fontSize: 14,
                              color: AppColors.primary,
                            ),
                          ),
                          calendarBuilders: CalendarBuilders(
                            defaultBuilder: (ctx, day, focusedDay) {
                              if (provider.isPeriodDay(day)) {
                                return _dayCell(day, AppColors.primary);
                              }
                              if (_isUpcomingPeriodDay(provider, day)) {
                                return _dayCell(day, const Color(0xFFE53935));
                              }
                              if (provider.isOvulationDay(day)) {
                                return _dayCell(day, AppColors.secondary);
                              }
                              return null;
                            },
                          ),
                          headerStyle: const HeaderStyle(
                            formatButtonVisible: false,
                            titleCentered: true,
                            titleTextStyle: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.secondary,
                            ),
                            leftChevronIcon: Icon(
                              Icons.chevron_left_rounded,
                              color: AppColors.secondary,
                            ),
                            rightChevronIcon: Icon(
                              Icons.chevron_right_rounded,
                              color: AppColors.secondary,
                            ),
                          ),
                          locale: 'fr_FR',
                        ),
                      ),
                      const SizedBox(height: 8),
                      _legend(),
                      const Divider(height: 1),
                      if (_selectedDay != null)
                        _selectedDayInfo(context, provider),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _dayCell(DateTime day, Color color) {
    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Center(
        child: Text(
          '${day.day}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _legend() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 24,
        runSpacing: 8,
        children: [
          _legendItem(AppColors.primary, 'Règles'),
          _legendItem(const Color(0xFFE53935), 'Règles à venir'),
          _legendItem(AppColors.secondary, 'Ovulation'),
          _legendItem(AppColors.neutral, 'Neutre'),
        ],
      ),
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppColors.neutral),
        ),
      ],
    );
  }

  Widget _selectedDayInfo(BuildContext context, CycleProvider provider) {
    final isPeriod = provider.isPeriodDay(_selectedDay!);
    final isUpcomingPeriod = _isUpcomingPeriodDay(provider, _selectedDay!);
    final isOv = provider.isOvulationDay(_selectedDay!);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.today_rounded,
              color: AppColors.secondary,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_selectedDay!.day}/${_selectedDay!.month}/${_selectedDay!.year}',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    if (isPeriod) _badge('Règles', AppColors.primary),
                    if (!isPeriod && isUpcomingPeriod)
                      _badge('Règles à venir', const Color(0xFFE53935)),
                    if (isOv) ...[
                      if (isPeriod) const SizedBox(width: 8),
                      _badge('Ovulation', AppColors.secondary),
                    ],
                    if (!isPeriod && !isUpcomingPeriod && !isOv)
                      _badge('Jour neutre', AppColors.neutral),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _badge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  bool _isUpcomingPeriodDay(CycleProvider provider, DateTime day) {
    final nextPeriodDate = provider.nextPeriodDate;
    if (nextPeriodDate == null) return false;

    final start = DateTime(
      nextPeriodDate.year,
      nextPeriodDate.month,
      nextPeriodDate.day,
    );
    final periodLength = _averagePeriodLength(provider.cycles);
    final end = start.add(Duration(days: periodLength - 1));
    final currentDay = DateTime(day.year, day.month, day.day);

    return !currentDay.isBefore(start) && !currentDay.isAfter(end);
  }

  int _averagePeriodLength(List<CycleEntry> cycles) {
    final withEnd = cycles.where((c) => c.endDate != null).toList();
    if (withEnd.isEmpty) return 5;
    final total = withEnd.fold<int>(0, (sum, c) => sum + (c.duration() ?? 5));
    return (total / withEnd.length).round();
  }
}
