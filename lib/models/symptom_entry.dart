import 'package:hive/hive.dart';

part 'symptom_entry.g.dart';

enum Symptom {
  // Humeur
  heureuse,
  triste,
  irritable,
  anxieuse,
  calme,
  sensible,
  // Énergie
  energique,
  fatiguee,
  epuisee,
  // Douleur
  crampes,
  mauxDeTete,
  douleursDos,
  seinsSensibles,
  ballonnements,
  nausees,
  // Autre
  acne,
  insomnies,
  appetitAccru,
  libidoHaute,
  libidoBasse,
}

extension SymptomLabel on Symptom {
  String get label {
    switch (this) {
      case Symptom.heureuse:
        return 'Heureuse';
      case Symptom.triste:
        return 'Triste';
      case Symptom.irritable:
        return 'Irritable';
      case Symptom.anxieuse:
        return 'Anxieuse';
      case Symptom.calme:
        return 'Calme';
      case Symptom.sensible:
        return 'Sensible';
      case Symptom.energique:
        return 'Énergique';
      case Symptom.fatiguee:
        return 'Fatiguée';
      case Symptom.epuisee:
        return 'Épuisée';
      case Symptom.crampes:
        return 'Crampes';
      case Symptom.mauxDeTete:
        return 'Maux de tête';
      case Symptom.douleursDos:
        return 'Douleurs dos';
      case Symptom.seinsSensibles:
        return 'Seins sensibles';
      case Symptom.ballonnements:
        return 'Ballonnements';
      case Symptom.nausees:
        return 'Nausées';
      case Symptom.acne:
        return 'Acné';
      case Symptom.insomnies:
        return 'Insomnies';
      case Symptom.appetitAccru:
        return 'Appétit accru';
      case Symptom.libidoHaute:
        return 'Libido haute';
      case Symptom.libidoBasse:
        return 'Libido basse';
    }
  }

  String get emoji {
    switch (this) {
      case Symptom.heureuse:
        return '😊';
      case Symptom.triste:
        return '😔';
      case Symptom.irritable:
        return '😤';
      case Symptom.anxieuse:
        return '😰';
      case Symptom.calme:
        return '😌';
      case Symptom.sensible:
        return '🥺';
      case Symptom.energique:
        return '⚡';
      case Symptom.fatiguee:
        return '😴';
      case Symptom.epuisee:
        return '🪫';
      case Symptom.crampes:
        return '🌀';
      case Symptom.mauxDeTete:
        return '🤕';
      case Symptom.douleursDos:
        return '🔙';
      case Symptom.seinsSensibles:
        return '💗';
      case Symptom.ballonnements:
        return '🫧';
      case Symptom.nausees:
        return '🤢';
      case Symptom.acne:
        return '🔴';
      case Symptom.insomnies:
        return '🌙';
      case Symptom.appetitAccru:
        return '🍫';
      case Symptom.libidoHaute:
        return '🔥';
      case Symptom.libidoBasse:
        return '❄️';
    }
  }

  String get category {
    final index = Symptom.values.indexOf(this);
    if (index <= 5) return 'Humeur';
    if (index <= 8) return 'Énergie';
    if (index <= 14) return 'Douleur';
    return 'Autre';
  }
}

@HiveType(typeId: 3)
class SymptomEntry extends HiveObject {
  @HiveField(0)
  late DateTime date;

  @HiveField(1)
  late List<int> symptomIndices;

  @HiveField(2)
  late int energyLevel;

  @HiveField(3)
  late int painLevel;

  @HiveField(4)
  late String notes;

  SymptomEntry({
    required this.date,
    List<int>? symptomIndices,
    this.energyLevel = 3,
    this.painLevel = 0,
    this.notes = '',
  }) : symptomIndices = symptomIndices ?? [];

  List<Symptom> get symptoms =>
      symptomIndices.map((i) => Symptom.values[i]).toList();

  String get dateKey =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  static String keyFromDate(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}
