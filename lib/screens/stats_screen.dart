import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cycle_entry.dart';
import '../providers/cycle_provider.dart';
import '../theme/app_theme.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CycleProvider>(
      builder: (context, provider, _) {
        final cycles = provider.cycles;
        final avgCycle = provider.avgCycleLength;
        return Scaffold(
          body: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(
                  24,
                  MediaQuery.of(context).padding.top + 16,
                  24,
                  20,
                ),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFE8527A), Color(0xFFB52060)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                    bottomRight: Radius.circular(32),
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Statistiques',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Suivi synthétique de ton cycle et de ses tendances.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _summaryCards(context, cycles, avgCycle),
                      const SizedBox(height: 20),
                      if (cycles.length >= 2) ...[
                        _sectionTitle(context, 'Durée des cycles (jours)'),
                        const SizedBox(height: 8),
                        _cycleBarChart(
                          cycles.take(6).toList().reversed.toList(),
                        ),
                        const SizedBox(height: 20),
                      ],
                      if (cycles.isEmpty) _emptyState(context),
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

  Widget _summaryCards(
    BuildContext context,
    List<CycleEntry> cycles,
    int avgCycle,
  ) {
    int avgPeriod = 5;
    if (cycles.isNotEmpty) {
      final withEnd = cycles.where((c) => c.endDate != null).toList();
      if (withEnd.isNotEmpty) {
        avgPeriod =
            (withEnd.fold<int>(0, (s, c) => s + (c.duration() ?? 5)) /
                    withEnd.length)
                .round();
      }
    }

    return Row(
      children: [
        _statCard(
          context,
          'Cycles\nenregistrés',
          '${cycles.length}',
          Icons.repeat,
          AppColors.secondary,
        ),
        const SizedBox(width: 12),
        _statCard(
          context,
          'Durée moy.\ncycle',
          '$avgCycle j',
          Icons.loop,
          AppColors.primary,
        ),
        const SizedBox(width: 12),
        _statCard(
          context,
          'Durée moy.\nrègles',
          '$avgPeriod j',
          Icons.water_drop,
          AppColors.alert,
        ),
      ],
    );
  }

  Widget _statCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: AppColors.neutral),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(color: AppColors.primary),
    );
  }

  Widget _cycleBarChart(List<CycleEntry> cycles) {
    return SizedBox(
      height: 200,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: 40,
              minY: 20,
              barGroups: List.generate(cycles.length, (i) {
                final c = cycles[i];
                final next = i + 1 < cycles.length ? cycles[i + 1] : null;
                double dur = 28;
                if (next != null) {
                  dur = cycles[i + 1].startDate
                      .difference(c.startDate)
                      .inDays
                      .toDouble();
                }
                return BarChartGroupData(
                  x: i,
                  barRods: [
                    BarChartRodData(
                      toY: dur.clamp(20, 40),
                      color: AppColors.primary,
                      width: 20,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                );
              }),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 30,
                    getTitlesWidget: (v, m) => Text(
                      '${v.toInt()}',
                      style: const TextStyle(fontSize: 10),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (v, m) => Text(
                      'C${v.toInt() + 1}',
                      style: const TextStyle(fontSize: 10),
                    ),
                  ),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
              ),
              gridData: const FlGridData(show: true),
              borderData: FlBorderData(show: false),
            ),
          ),
        ),
      ),
    );
  }

  Widget _emptyState(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 40),
          const Icon(Icons.bar_chart, size: 64, color: AppColors.neutral),
          const SizedBox(height: 16),
          Text(
            'Pas encore de données',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: AppColors.neutral),
          ),
          const SizedBox(height: 8),
          const Text(
            'Enregistre tes cycles pour voir les statistiques.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.neutral),
          ),
        ],
      ),
    );
  }
}
