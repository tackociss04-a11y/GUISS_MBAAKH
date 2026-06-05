import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';

class CycleInfoCard extends StatelessWidget {
  final DateTime? nextDate;
  final int? daysLeft;
  final int avgCycleLength;

  const CycleInfoCard({
    super.key,
    required this.nextDate,
    required this.daysLeft,
    required this.avgCycleLength,
  });

  @override
  Widget build(BuildContext context) {
    final urgentColor = daysLeft != null && daysLeft! <= 3
        ? AppColors.alert
        : AppColors.secondary;

    return Row(
      children: [
        _tile(
          context,
          icon: Icons.calendar_today_rounded,
          label: 'Prochaines\nrègles',
          value: nextDate != null
              ? DateFormat('d MMM', 'fr_FR').format(nextDate!)
              : '—',
          color: AppColors.primary,
        ),
        const SizedBox(width: 12),
        _tile(
          context,
          icon: Icons.schedule_rounded,
          label: 'Jours\nrestants',
          value: daysLeft != null
              ? daysLeft! <= 0
                    ? "Auj."
                    : '$daysLeft j'
              : '—',
          color: urgentColor,
        ),
        const SizedBox(width: 12),
        _tile(
          context,
          icon: Icons.loop_rounded,
          label: 'Cycle\nmoyen',
          value: '$avgCycleLength j',
          color: AppColors.success,
        ),
      ],
    );
  }

  Widget _tile(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withValues(alpha: 0.16), width: 1),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 16,
                color: color,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                color: AppColors.neutral,
                height: 1.3,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
