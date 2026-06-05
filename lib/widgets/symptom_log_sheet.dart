import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/symptom_entry.dart';
import '../providers/cycle_provider.dart';
import '../services/cycle_service.dart';
import '../theme/app_theme.dart';

void showSymptomLogSheet(
  BuildContext context, {
  DateTime? date,
  SymptomEntry? existing,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => ChangeNotifierProvider.value(
      value: context.read<CycleProvider>(),
      child: SymptomLogSheet(date: date ?? DateTime.now(), existing: existing),
    ),
  );
}

class SymptomLogSheet extends StatefulWidget {
  final DateTime date;
  final SymptomEntry? existing;

  const SymptomLogSheet({super.key, required this.date, this.existing});

  @override
  State<SymptomLogSheet> createState() => _SymptomLogSheetState();
}

class _SymptomLogSheetState extends State<SymptomLogSheet> {
  late Set<int> _selected;
  late double _energy;
  late double _pain;
  late TextEditingController _notesCtrl;

  static const List<Symptom> _humeur = [
    Symptom.heureuse,
    Symptom.triste,
    Symptom.irritable,
    Symptom.anxieuse,
    Symptom.calme,
    Symptom.sensible,
  ];
  static const List<Symptom> _autres = [
    Symptom.acne,
    Symptom.insomnies,
    Symptom.appetitAccru,
    Symptom.libidoHaute,
    Symptom.libidoBasse,
    Symptom.seinsSensibles,
    Symptom.ballonnements,
    Symptom.nausees,
    Symptom.crampes,
    Symptom.mauxDeTete,
    Symptom.douleursDos,
  ];

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _selected = e != null ? Set<int>.from(e.symptomIndices) : {};
    _energy = e != null ? e.energyLevel.toDouble() : 3;
    _pain = e != null ? e.painLevel.toDouble() : 0;
    _notesCtrl = TextEditingController(text: e?.notes ?? '');
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  void _toggle(int index) {
    setState(() {
      if (_selected.contains(index)) {
        _selected.remove(index);
      } else {
        _selected.add(index);
      }
    });
  }

  Future<void> _save() async {
    final provider = context.read<CycleProvider>();
    final entry = SymptomEntry(
      date: widget.date,
      symptomIndices: _selected.toList(),
      energyLevel: _energy.round(),
      painLevel: _pain.round(),
      notes: _notesCtrl.text.trim(),
    );
    await provider.saveSymptoms(entry);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CycleProvider>();
    final phase = provider.currentPhase;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.darkSurface : Colors.white;

    return DraggableScrollableSheet(
      initialChildSize: 0.92,
      maxChildSize: 0.97,
      minChildSize: 0.5,
      builder: (_, scrollController) => Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          children: [
            _handle(),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                children: [
                  _header(phase),
                  const SizedBox(height: 24),
                  _sectionTitle('Humeur'),
                  const SizedBox(height: 10),
                  _chipGroup(_humeur, AppColors.secondary),
                  const SizedBox(height: 20),
                  _sectionTitle('Énergie'),
                  const SizedBox(height: 4),
                  _energySlider(),
                  const SizedBox(height: 20),
                  _sectionTitle('Niveau de douleur'),
                  const SizedBox(height: 4),
                  _painSlider(),
                  const SizedBox(height: 20),
                  _sectionTitle('Autres symptômes'),
                  const SizedBox(height: 10),
                  _chipGroup(_autres, AppColors.alert),
                  const SizedBox(height: 20),
                  _sectionTitle('Notes (optionnel)'),
                  const SizedBox(height: 8),
                  _notesField(isDark),
                  const SizedBox(height: 28),
                  _saveButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _handle() => Container(
    margin: const EdgeInsets.symmetric(vertical: 12),
    width: 40,
    height: 4,
    decoration: BoxDecoration(
      color: AppColors.neutral.withValues(alpha: 0.4),
      borderRadius: BorderRadius.circular(2),
    ),
  );

  Widget _header(CyclePhase phase) {
    final colors = _phaseColors(phase);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.edit_note_rounded, color: Colors.white, size: 22),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('EEEE d MMMM', 'fr_FR').format(widget.date),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              Text(
                CycleService.phaseName(phase),
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(
    title,
    style: const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      color: AppColors.neutral,
      letterSpacing: 0.5,
    ),
  );

  Widget _chipGroup(List<Symptom> symptoms, Color activeColor) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: symptoms.map((s) {
        final idx = Symptom.values.indexOf(s);
        final selected = _selected.contains(idx);
        return GestureDetector(
          onTap: () => _toggle(idx),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: selected
                  ? activeColor.withValues(alpha: 0.15)
                  : AppColors.neutralLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selected ? activeColor : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(s.emoji, style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 6),
                Text(
                  s.label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: selected ? activeColor : AppColors.neutral,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _energySlider() {
    final icons = ['🪫', '😴', '😐', '😊', '⚡'];
    final level = _energy.round().clamp(1, 5);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(icons[level - 1], style: const TextStyle(fontSize: 24)),
            Text(
              _energyLabel(level),
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.success,
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppColors.success,
            thumbColor: AppColors.success,
            inactiveTrackColor: AppColors.success.withValues(alpha: 0.2),
          ),
          child: Slider(
            value: _energy,
            min: 1,
            max: 5,
            divisions: 4,
            onChanged: (v) => setState(() => _energy = v),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Épuisée',
              style: TextStyle(fontSize: 11, color: AppColors.neutral),
            ),
            Text(
              'Pleine d\'énergie',
              style: TextStyle(fontSize: 11, color: AppColors.neutral),
            ),
          ],
        ),
      ],
    );
  }

  Widget _painSlider() {
    final level = _pain.round().clamp(0, 5);
    final painColor = Color.lerp(
      AppColors.success,
      AppColors.primary,
      level / 5,
    )!;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(_painEmoji(level), style: const TextStyle(fontSize: 24)),
            Text(
              _painLabel(level),
              style: TextStyle(fontWeight: FontWeight.w600, color: painColor),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: painColor,
            thumbColor: painColor,
            inactiveTrackColor: painColor.withValues(alpha: 0.2),
          ),
          child: Slider(
            value: _pain,
            min: 0,
            max: 5,
            divisions: 5,
            onChanged: (v) => setState(() => _pain = v),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Aucune',
              style: TextStyle(fontSize: 11, color: AppColors.neutral),
            ),
            Text(
              'Intense',
              style: TextStyle(fontSize: 11, color: AppColors.neutral),
            ),
          ],
        ),
      ],
    );
  }

  Widget _notesField(bool isDark) => TextField(
    controller: _notesCtrl,
    maxLines: 3,
    decoration: InputDecoration(
      hintText: 'Comment tu te sens aujourd\'hui ?',
      hintStyle: const TextStyle(color: AppColors.neutral, fontSize: 14),
      filled: true,
      fillColor: isDark ? AppColors.darkSurface2 : AppColors.neutralLight,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.all(14),
    ),
  );

  Widget _saveButton() => SizedBox(
    width: double.infinity,
    child: ElevatedButton.icon(
      onPressed: _save,
      icon: const Icon(Icons.check_rounded, size: 20),
      label: const Text('Enregistrer'),
    ),
  );

  String _energyLabel(int level) {
    switch (level) {
      case 1:
        return 'Épuisée';
      case 2:
        return 'Fatiguée';
      case 3:
        return 'Normale';
      case 4:
        return 'Bien';
      default:
        return 'Pleine d\'énergie';
    }
  }

  String _painEmoji(int level) {
    switch (level) {
      case 0:
        return '😊';
      case 1:
        return '🙂';
      case 2:
        return '😐';
      case 3:
        return '😣';
      case 4:
        return '😖';
      default:
        return '😭';
    }
  }

  String _painLabel(int level) {
    switch (level) {
      case 0:
        return 'Aucune douleur';
      case 1:
        return 'Légère';
      case 2:
        return 'Modérée';
      case 3:
        return 'Importante';
      case 4:
        return 'Sévère';
      default:
        return 'Insupportable';
    }
  }

  List<Color> _phaseColors(CyclePhase phase) {
    switch (phase) {
      case CyclePhase.menstrual:
        return [const Color(0xFFE8527A), const Color(0xFFB52060)];
      case CyclePhase.follicular:
        return [const Color(0xFF26B593), const Color(0xFF0A8A6A)];
      case CyclePhase.ovulation:
        return [const Color(0xFF9575CD), const Color(0xFF5E35B1)];
      case CyclePhase.luteal:
        return [const Color(0xFFFFB74D), const Color(0xFFE65100)];
    }
  }
}
