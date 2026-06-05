import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/symptom_entry.dart';
import '../providers/cycle_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/symptom_log_sheet.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CycleProvider>(
      builder: (context, provider, _) {
        final allSymptoms = provider.getAllSymptoms();
        return Scaffold(
          appBar: AppBar(
            title: const Text('Journal'),
            backgroundColor: AppColors.primary,
            bottom: TabBar(
              controller: _tabController,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              indicatorColor: Colors.white,
              tabs: const [
                Tab(text: 'Historique'),
                Tab(text: 'Tendances'),
                Tab(text: 'Carte'),
              ],
            ),
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              _HistoriqueTab(entries: allSymptoms, provider: provider),
              _TendancesTab(entries: allSymptoms, provider: provider),
              _CarteTab(entries: allSymptoms, provider: provider),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => showSymptomLogSheet(context),
            child: const Icon(Icons.add_rounded),
          ),
        );
      },
    );
  }
}

// ─── Onglet 1 : Historique ────────────────────────────────────────────────────

class _HistoriqueTab extends StatelessWidget {
  final List<SymptomEntry> entries;
  final CycleProvider provider;

  const _HistoriqueTab({required this.entries, required this.provider});

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return _EmptyState(
        icon: Icons.book_outlined,
        message: 'Aucune entrée pour l\'instant',
        sub: 'Appuie sur + pour logger ton premier jour.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: entries.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, i) => _EntryCard(
        entry: entries[i],
        provider: provider,
        onTap: () => showSymptomLogSheet(
          context,
          date: entries[i].date,
          existing: entries[i],
        ),
      ),
    );
  }
}

class _EntryCard extends StatelessWidget {
  final SymptomEntry entry;
  final CycleProvider provider;
  final VoidCallback onTap;

  const _EntryCard({
    required this.entry,
    required this.provider,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cycleDay = provider.cycleDayForDate(entry.date);
    final symptoms = entry.symptoms;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    DateFormat('d MMM', 'fr_FR').format(entry.date),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Jour $cycleDay',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.neutral,
                  ),
                ),
                const Spacer(),
                _painBadge(entry.painLevel),
                const SizedBox(width: 6),
                _energyBadge(entry.energyLevel),
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.neutral,
                  size: 18,
                ),
              ],
            ),
            if (symptoms.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: symptoms.take(6).map((s) => _miniChip(s)).toList(),
              ),
            ],
            if (entry.notes.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                entry.notes,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: AppColors.neutral),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _miniChip(Symptom s) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: AppColors.neutralLight,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      '${s.emoji} ${s.label}',
      style: const TextStyle(fontSize: 11, color: AppColors.neutral),
    ),
  );

  Widget _painBadge(int level) => _levelBadge(
    '🌀 $level',
    Color.lerp(AppColors.success, AppColors.primary, level / 5)!,
  );

  Widget _energyBadge(int level) => _levelBadge('⚡ $level', AppColors.success);

  Widget _levelBadge(String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      text,
      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color),
    ),
  );
}

// ─── Onglet 2 : Tendances ─────────────────────────────────────────────────────

class _TendancesTab extends StatelessWidget {
  final List<SymptomEntry> entries;
  final CycleProvider provider;

  const _TendancesTab({required this.entries, required this.provider});

  @override
  Widget build(BuildContext context) {
    if (entries.length < 14) {
      return _EmptyState(
        icon: Icons.insights_rounded,
        message: 'Pas encore assez de données',
        sub:
            'Continue à logger chaque jour.\nLes tendances apparaîtront après 14 entrées.',
      );
    }

    final painByDay = _avgByDay(
      entries,
      provider,
      (e) => e.painLevel.toDouble(),
    );
    final energyByDay = _avgByDay(
      entries,
      provider,
      (e) => e.energyLevel.toDouble(),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _chartTitle(
            context,
            'Douleur moyenne par jour du cycle',
            AppColors.primary,
          ),
          const SizedBox(height: 8),
          _BarChartCard(dataByDay: painByDay, color: AppColors.primary),
          const SizedBox(height: 20),
          _chartTitle(
            context,
            'Énergie moyenne par jour du cycle',
            AppColors.success,
          ),
          const SizedBox(height: 8),
          _BarChartCard(dataByDay: energyByDay, color: AppColors.success),
        ],
      ),
    );
  }

  Widget _chartTitle(BuildContext context, String title, Color color) => Text(
    title,
    style: Theme.of(context).textTheme.titleSmall?.copyWith(color: color),
  );

  Map<int, double> _avgByDay(
    List<SymptomEntry> entries,
    CycleProvider provider,
    double Function(SymptomEntry) getValue,
  ) {
    final sums = <int, double>{};
    final counts = <int, int>{};
    for (final e in entries) {
      final day = provider.cycleDayForDate(e.date);
      sums[day] = (sums[day] ?? 0) + getValue(e);
      counts[day] = (counts[day] ?? 0) + 1;
    }
    return {for (final day in sums.keys) day: sums[day]! / counts[day]!};
  }
}

class _BarChartCard extends StatelessWidget {
  final Map<int, double> dataByDay;
  final Color color;

  const _BarChartCard({required this.dataByDay, required this.color});

  @override
  Widget build(BuildContext context) {
    final groups =
        dataByDay.entries
            .where((e) => e.key >= 1 && e.key <= 28)
            .map(
              (e) => BarChartGroupData(
                x: e.key,
                barRods: [
                  BarChartRodData(
                    toY: e.value,
                    color: color,
                    width: 6,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(4),
                    ),
                  ),
                ],
              ),
            )
            .toList()
          ..sort((a, b) => a.x.compareTo(b.x));

    return SizedBox(
      height: 180,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 16, 16, 8),
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.start,
              maxY: 5.5,
              minY: 0,
              barGroups: groups,
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 24,
                    interval: 1,
                    getTitlesWidget: (v, _) => Text(
                      '${v.toInt()}',
                      style: const TextStyle(
                        fontSize: 9,
                        color: AppColors.neutral,
                      ),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 7,
                    getTitlesWidget: (v, _) => Text(
                      'J${v.toInt()}',
                      style: const TextStyle(
                        fontSize: 9,
                        color: AppColors.neutral,
                      ),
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
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: 1,
                getDrawingHorizontalLine: (v) => FlLine(
                  color: AppColors.neutral.withValues(alpha: 0.1),
                  strokeWidth: 1,
                ),
              ),
              borderData: FlBorderData(show: false),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Onglet 3 : Carte (Heatmap) ──────────────────────────────────────────────

class _CarteTab extends StatelessWidget {
  final List<SymptomEntry> entries;
  final CycleProvider provider;

  const _CarteTab({required this.entries, required this.provider});

  static const Map<Symptom, String> _insights = {
    Symptom.crampes:
        'Les crampes sont souvent liées aux prostaglandines. Essaie la bouillotte ou le gingembre.',
    Symptom.fatiguee:
        'La fatigue en phase menstruelle est normale. Privilégie le repos et le fer.',
    Symptom.irritable:
        'L\'irritabilité peut être liée à la chute d\'oestrogènes. La respiration profonde aide.',
    Symptom.mauxDeTete:
        'Les maux de tête hormonaux diminuent avec l\'hydratation et le magnésium.',
    Symptom.ballonnements:
        'Les ballonnements sont courants en phase lutéale. Réduis le sel et le sucre.',
    Symptom.insomnies:
        'La progestérone faible perturbe le sommeil. Essaie la tisane de valériane.',
    Symptom.acne:
        'L\'acné hormonale est liée aux androgènes. L\'alimentation anti-inflammatoire aide.',
    Symptom.anxieuse:
        'L\'anxiété prémenstruelle est réelle. Le sport libère des endorphines qui aident.',
    Symptom.epuisee:
        'L\'épuisement peut signifier une carence en fer. Pense à faire une prise de sang.',
    Symptom.nausees:
        'Les nausées en phase menstruelle peuvent être soulagées par le gingembre frais.',
  };

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return _EmptyState(
        icon: Icons.grid_view_rounded,
        message: 'Aucune donnée disponible',
        sub: 'La carte des symptômes s\'affichera après quelques entrées.',
      );
    }

    final top6 = _top6Symptoms(entries);
    final heatmap = _buildHeatmap(entries, top6);
    final topSymptom = top6.isNotEmpty ? top6.first : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (topSymptom != null) _insightCard(context, topSymptom),
          const SizedBox(height: 20),
          Text(
            'Fréquence par jour du cycle',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: 12),
          _HeatmapWidget(symptoms: top6, heatmap: heatmap),
          const SizedBox(height: 12),
          _legend(),
        ],
      ),
    );
  }

  Widget _insightCard(BuildContext context, Symptom s) {
    final insight =
        _insights[s] ??
        '${s.label} est ton symptôme le plus fréquent. Observe les patterns sur plusieurs cycles.';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFD4537E), Color(0xFF9E2060)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(s.emoji, style: const TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Insight : ${s.label}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  insight,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _legend() => Row(
    children: [
      const Text(
        'Rare',
        style: TextStyle(fontSize: 11, color: AppColors.neutral),
      ),
      const SizedBox(width: 8),
      ...List.generate(
        4,
        (i) => Container(
          width: 16,
          height: 16,
          margin: const EdgeInsets.only(right: 4),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: (i + 1) * 0.22),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      ),
      const Text(
        'Fréquent',
        style: TextStyle(fontSize: 11, color: AppColors.neutral),
      ),
    ],
  );

  List<Symptom> _top6Symptoms(List<SymptomEntry> entries) {
    final counts = <int, int>{};
    for (final e in entries) {
      for (final idx in e.symptomIndices) {
        counts[idx] = (counts[idx] ?? 0) + 1;
      }
    }
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.take(6).map((e) => Symptom.values[e.key]).toList();
  }

  Map<Symptom, Map<int, int>> _buildHeatmap(
    List<SymptomEntry> entries,
    List<Symptom> symptoms,
  ) {
    final result = <Symptom, Map<int, int>>{for (final s in symptoms) s: {}};
    for (final e in entries) {
      final day = provider.cycleDayForDate(e.date);
      if (day < 1 || day > 28) continue;
      for (final idx in e.symptomIndices) {
        final s = Symptom.values[idx];
        if (result.containsKey(s)) {
          result[s]![day] = (result[s]![day] ?? 0) + 1;
        }
      }
    }
    return result;
  }
}

class _HeatmapWidget extends StatelessWidget {
  final List<Symptom> symptoms;
  final Map<Symptom, Map<int, int>> heatmap;

  const _HeatmapWidget({required this.symptoms, required this.heatmap});

  @override
  Widget build(BuildContext context) {
    if (symptoms.isEmpty) return const SizedBox.shrink();

    const rowHeight = 32.0;
    const cellWidth = 18.0;
    const labelWidth = 110.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Day header
        Row(
          children: [
            const SizedBox(width: labelWidth),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(28, (i) {
                    final day = i + 1;
                    return SizedBox(
                      width: cellWidth,
                      child: Text(
                        day % 7 == 1 ? '$day' : '',
                        style: const TextStyle(
                          fontSize: 9,
                          color: AppColors.neutral,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        // Symptom rows
        ...symptoms.map((s) {
          final dayMap = heatmap[s] ?? {};
          final maxVal = dayMap.values.fold(0, (m, v) => v > m ? v : m);
          return SizedBox(
            height: rowHeight,
            child: Row(
              children: [
                SizedBox(
                  width: labelWidth,
                  child: Text(
                    '${s.emoji} ${s.label}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.neutral,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(28, (i) {
                        final day = i + 1;
                        final count = dayMap[day] ?? 0;
                        final intensity = maxVal > 0 ? count / maxVal : 0.0;
                        return Container(
                          width: cellWidth - 2,
                          height: rowHeight - 4,
                          margin: const EdgeInsets.all(1),
                          decoration: BoxDecoration(
                            color: count == 0
                                ? AppColors.neutralLight
                                : AppColors.primary.withValues(
                                    alpha: 0.2 + intensity * 0.7,
                                  ),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

// ─── Widget utilitaire ───────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  final String sub;

  const _EmptyState({
    required this.icon,
    required this.message,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64,
              color: AppColors.neutral.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppColors.neutral),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              sub,
              style: const TextStyle(fontSize: 13, color: AppColors.neutral),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
