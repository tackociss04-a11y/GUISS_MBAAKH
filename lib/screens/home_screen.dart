import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cycle_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/phase_card.dart';
import '../widgets/cycle_info_card.dart';
import '../widgets/symptom_log_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CycleProvider>(
      builder: (context, provider, _) {
        final phase = provider.currentPhase;
        final cycleDay = provider.cycleDay;
        final avgLen = provider.avgCycleLength;
        final nextDate = provider.nextPeriodDate;
        final daysLeft = provider.daysUntilNextPeriod;

        return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PhaseCard(
                  phase: phase,
                  cycleDay: cycleDay,
                  avgLength: avgLen,
                  onStats: () => Navigator.pushNamed(context, '/stats'),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CycleInfoCard(
                        nextDate: nextDate,
                        daysLeft: daysLeft,
                        avgCycleLength: avgLen,
                      ),
                      const SizedBox(height: 20),
                      _periodButton(context, provider),
                      const SizedBox(height: 12),
                      _journalButton(context, provider),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _periodButton(BuildContext context, CycleProvider provider) {
    final isOngoing = provider.isPeriodOngoing;
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => isOngoing
                ? _showEndPeriodDialog(context, provider)
                : _showStartPeriodDialog(context, provider),
            icon: Icon(
              isOngoing
                  ? Icons.stop_circle_outlined
                  : Icons.water_drop_outlined,
              size: 20,
            ),
            label: Text(
              isOngoing ? 'Règles terminées' : 'Règles commencées',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: isOngoing
                  ? AppColors.secondary
                  : AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
        if (isOngoing) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showEditStartDateDialog(context, provider),
                  icon: const Icon(Icons.edit_calendar_outlined, size: 16),
                  label: const Text(
                    'Modifier début',
                    style: TextStyle(fontSize: 13),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showCancelDialog(context, provider),
                  icon: const Icon(Icons.delete_outline_rounded, size: 16),
                  label: const Text('Annuler', style: TextStyle(fontSize: 13)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.neutral,
                    side: const BorderSide(color: AppColors.neutral),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: () => _showResetConfirmDialog(context, provider),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Réinitialiser la période'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _journalButton(BuildContext context, CycleProvider provider) {
    final done = provider.hasSymptomToday;
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () => showSymptomLogSheet(
          context,
          existing: provider.getSymptomsForDay(DateTime.now()),
        ),
        icon: Icon(
          done ? Icons.check_circle_outline_rounded : Icons.edit_note_rounded,
          size: 20,
        ),
        label: Text(
          done ? 'Journal du jour ✓' : 'Journal du jour',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: done ? AppColors.success : AppColors.secondary,
          side: BorderSide(
            color: done ? AppColors.success : AppColors.secondary,
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  void _snackBar(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  Future<void> _showDatePickerDialog(
    BuildContext context, {
    required String title,
    required String question,
    required Color color,
    required IconData icon,
    required int firstDateOffsetDays,
    required String confirmLabel,
    required void Function(DateTime) onConfirm,
    required String snackMessage,
  }) async {
    DateTime selectedDate = DateTime.now();
    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: Text(title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(question),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: ctx,
                    initialDate: selectedDate,
                    firstDate: DateTime.now().subtract(
                      Duration(days: firstDateOffsetDays),
                    ),
                    lastDate: DateTime.now(),
                    locale: const Locale('fr', 'FR'),
                  );
                  if (picked != null) {
                    setDialogState(() => selectedDate = picked);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: color.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, color: color, size: 18),
                      const SizedBox(width: 10),
                      Text(
                        '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: color,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                onConfirm(selectedDate);
                _snackBar(context, snackMessage, color);
              },
              child: Text(confirmLabel),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showStartPeriodDialog(
    BuildContext context,
    CycleProvider provider,
  ) => _showDatePickerDialog(
    context,
    title: 'Début des règles',
    question: 'Quel jour ont commencé tes règles ?',
    color: AppColors.primary,
    icon: Icons.calendar_today_rounded,
    firstDateOffsetDays: 60,
    confirmLabel: 'Confirmer',
    onConfirm: (date) => provider.startPeriod(date: date),
    snackMessage: 'Règles enregistrées ! Prends soin de toi',
  );

  Future<void> _showEndPeriodDialog(
    BuildContext context,
    CycleProvider provider,
  ) => _showDatePickerDialog(
    context,
    title: 'Fin des règles',
    question: 'Quel jour se sont terminées tes règles ?',
    color: AppColors.secondary,
    icon: Icons.calendar_today_rounded,
    firstDateOffsetDays: 30,
    confirmLabel: 'Confirmer',
    onConfirm: (date) => provider.endPeriod(date: date),
    snackMessage: 'Fin des règles enregistrée',
  );

  Future<void> _showEditStartDateDialog(
    BuildContext context,
    CycleProvider provider,
  ) => _showDatePickerDialog(
    context,
    title: 'Modifier le début',
    question: 'Corriger la date de début de tes règles :',
    color: AppColors.primary,
    icon: Icons.edit_calendar_rounded,
    firstDateOffsetDays: 60,
    confirmLabel: 'Mettre à jour',
    onConfirm: (date) => provider.updateOngoingStartDate(date),
    snackMessage: 'Date de début mise à jour',
  );

  void _showCancelDialog(BuildContext context, CycleProvider provider) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Annuler l\'entrée ?'),
        content: const Text(
          'Cette action supprimera le cycle en cours. Les données saisies seront perdues.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Non, garder'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {
              Navigator.pop(ctx);
              provider.cancelOngoingPeriod();
              _snackBar(context, 'Entrée supprimée', AppColors.neutral);
            },
            child: const Text('Oui, supprimer'),
          ),
        ],
      ),
    );
  }

  void _showResetConfirmDialog(BuildContext context, CycleProvider provider) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Réinitialiser la période ?'),
        content: const Text(
          'Cela remettra le début des règles à aujourd\'hui et enlèvera la date de fin. Continuer ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Non'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {
              Navigator.pop(ctx);
              provider.resetOngoingPeriodToToday();
              _snackBar(context, 'Période réinitialisée', AppColors.primary);
            },
            child: const Text('Oui, réinitialiser'),
          ),
        ],
      ),
    );
  }
}
