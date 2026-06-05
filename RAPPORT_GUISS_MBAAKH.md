# GUISS MBAAKH
## Application Mobile de Suivi du Cycle Menstruel

---

<div align="center">

**Formation :** Masters SI/SR — Développement Mobile
**Date de remise :** 31 mai 2026
**Email :** ibrahima.gaye.upa@gmail.com
**Objet :** Masters SI/SR — Développement Mobile

</div>

---

## Table des matières

1. [Introduction et contexte](#1-introduction-et-contexte)
2. [Présentation de l'application](#2-présentation-de-lapplication)
3. [Captures d'écran de l'application](#3-captures-décran-de-lapplication)
4. [Architecture technique](#4-architecture-technique)
5. [Structure du projet](#5-structure-du-projet)
6. [Description des modules et du code](#6-description-des-modules-et-du-code)
7. [Fonctionnalités détaillées](#7-fonctionnalités-détaillées)
8. [Modèles de données](#8-modèles-de-données)
9. [Gestion de l'état](#9-gestion-de-létat)
10. [Services](#10-services)
11. [Interface utilisateur et thème](#11-interface-utilisateur-et-thème)
12. [Sécurité et confidentialité](#12-sécurité-et-confidentialité)
13. [Perspectives d'évolution](#13-perspectives-dévolution)
14. [Conclusion](#14-conclusion)

---

## 1. Introduction et contexte

### 1.1 Problématique

La santé féminine, et plus particulièrement le suivi du cycle menstruel, est un domaine qui bénéficie peu d'outils numériques adaptés, accessibles et respectueux de la vie privée dans le contexte ouest-africain. La plupart des applications existantes sur le marché sont en anglais, proposent des interfaces complexes, et nécessitent souvent une connexion Internet permanente ou collectent des données personnelles sensibles sur des serveurs distants.

Cette situation crée un vide pour les femmes souhaitant suivre leur cycle de manière simple, discrète et autonome, sans avoir à confier leurs données intimes à des tiers.

### 1.2 Objectif du projet

**GUISS MBAAKH** (expression wolof signifiant « prendre soin de soi ») est une application mobile développée pour répondre à ce manque. Elle offre à chaque utilisatrice un outil simple, bienveillant et 100 % local pour :

- Suivre et enregistrer son cycle menstruel avec précision
- Prédire automatiquement la date des prochaines règles
- Comprendre les 4 phases de son cycle et leurs implications
- Recevoir des conseils personnalisés selon sa phase active (nutrition, sport, gestion de la douleur)
- Consulter des statistiques sur ses cycles passés via des graphiques
- Protéger ses données personnelles via un code PIN à 4 chiffres
- Recevoir des rappels discrets et paramétrables avant ses règles

### 1.3 Positionnement

| Critère | GUISS MBAAKH | Concurrents classiques |
|---------|-------------|----------------------|
| Langue | Français | Anglais majoritairement |
| Données en ligne | Non (100 % local) | Oui (cloud obligatoire) |
| Connexion requise | Non | Souvent |
| Confidentialité | Maximale (PIN + stockage local) | Variable |
| Conseils personnalisés | Oui (par phase du cycle) | Rare ou payant |
| Contexte culturel | Adapté à l'Afrique de l'Ouest | Occidental |

---

## 2. Présentation de l'application

### 2.1 Identité visuelle

- **Nom :** GUISS MBAAKH
- **Identifiant package :** `guiss_mbaakh`
- **Version :** 1.0.0+1
- **Plateforme cible :** Android (iOS compatible)
- **Langue :** Français (fr_FR)

### 2.2 Charte visuelle par phase

L'une des caractéristiques visuelles distinctives de l'application est son système de couleurs adaptatif : la palette dominante change en temps réel selon la phase du cycle détectée, créant une expérience immersive et intuitive.

| Phase | Couleur | Gradient | Signification |
|-------|---------|---------|---------------|
| Menstruelle | Rose | `#E8527A → #B52060` | Corps qui se renouvelle |
| Folliculaire | Vert | `#26B593 → #0A8A6A` | Énergie montante |
| Ovulation | Violet | `#9575CD → #5E35B1` | Pic d'énergie et de créativité |
| Lutéale | Ambre | `#FFB74D → #E65100` | Préparation et douceur |

### 2.3 Navigation

L'application est organisée en **4 onglets principaux** accessibles via une barre de navigation persistante en bas d'écran :

| Onglet | Icône | Fonction principale |
|--------|-------|-------------------|
| Accueil | Maison | Phase du cycle, actions d'enregistrement |
| Calendrier | Calendrier | Visualisation historique et prédictions |
| Conseils | Cœur | Recommandations filtrées par phase |
| Paramètres | Engrenage | Configuration personnalisée |

---

## 3. Captures d'écran de l'application

### 3.1 Écran d'accueil — Phase menstruelle

![Écran d'accueil](assets/screenshots/screen_accueil.png)

L'écran d'accueil présente le cœur de l'application : une carte hero avec un gradient rose caractéristique de la phase menstruelle, une jauge circulaire indiquant le jour dans le cycle (ici Jour 1 sur 28), le nom et la description bienveillante de la phase active. En dessous, trois tuiles d'information rapide (prochaine date de règles, jours restants, cycle moyen) et le bouton d'action principal **« Règles commencées »**.

---

### 3.2 Écran Calendrier

![Écran calendrier](assets/screenshots/screen_calendrier.png)

Le calendrier mensuel interactif affiche en violet les jours passés dans le cycle avec code couleur (rose pour les règles, violet pour l'ovulation). L'utilisatrice peut naviguer de mois en mois et cliquer sur n'importe quelle date pour voir son statut (règles, ovulation ou jour neutre). Une légende claire est affichée sous le calendrier.

---

### 3.3 Écran Conseils — Vue liste

![Écran conseils liste](assets/screenshots/screen_conseils_liste.png)

L'écran Conseils affiche automatiquement les recommandations filtrées pour la phase active (ici Phase menstruelle). Chaque conseil est présenté sous forme de carte compacte avec une icône colorée, un titre et la catégorie (Gestion douleur, Nutrition, Sport). La liste est scrollable et contient plus de 40 entrées.

---

### 3.4 Écran Conseils — Détail d'un conseil

![Écran conseils détail](assets/screenshots/screen_conseils_detail.png)

Au clic sur un conseil, la carte s'étend pour afficher le contenu détaillé : explication complète du bénéfice, recette ou protocole précis, puis une liste de tips pratiques cochables. L'interface utilise des `ExpansionTile` Flutter permettant plusieurs conseils ouverts simultanément.

---

### 3.5 Écran Paramètres

![Écran paramètres](assets/screenshots/screen_parametres.png)

L'écran Paramètres offre une configuration fine organisée en sections : Cycle (durée via sliders), Notifications (activation, délai, heure, mode discret), Apparence (thème sombre) et Sécurité (PIN). La capture montre la notification de test envoyée avec succès, confirmant le bon fonctionnement du service de notifications locales.

---

### 3.6 Environnement de développement

![IDE Android Studio](assets/screenshots/screen_ide.png)

Développement réalisé sous **Android Studio** avec le plugin Flutter/Dart. La capture montre l'arborescence du projet, le code source de `main.dart` et le preview de l'application en émulateur Pixel 8 Pro. L'organisation du projet est visible dans le panneau gauche : modèles, providers, services, screens, widgets et theme clairement séparés.

---

## 4. Architecture technique

### 4.1 Choix du framework : Flutter

Flutter a été retenu pour les raisons suivantes :

- **Cross-platform** : un seul code source compile en natif pour Android et iOS
- **Performance native** : rendu via le moteur Skia/Impeller, sans pont JavaScript
- **Widgets Material 3** : composants UI prêts à l'emploi, personnalisables
- **Dart** : langage fortement typé, null-safe depuis Dart 2.12, compilé AOT
- **Écosystème pub.dev** : bibliothèques matures pour toutes les fonctionnalités requises

### 4.2 Versions et environnement

```
Flutter  : stable (SDK Dart ^3.10.3)
Dart     : 3.10.3
SDK min  : Android API 21 (Android 5.0+)
IDE      : Android Studio avec plugins Flutter & Dart
```

### 4.3 Dépendances principales

| Package | Version | Rôle |
|---------|---------|------|
| `provider` | ^6.1.2 | Gestion d'état réactive (ChangeNotifier) |
| `hive` + `hive_flutter` | ^2.2.3 / ^1.1.0 | Base de données NoSQL locale binaire |
| `hive_generator` + `build_runner` | ^2.0.1 / ^2.4.9 | Génération des adaptateurs Hive |
| `table_calendar` | ^3.1.2 | Calendrier mensuel interactif |
| `flutter_local_notifications` | ^17.2.3 | Notifications locales planifiées |
| `timezone` | ^0.9.4 | Gestion des fuseaux horaires (notifications) |
| `fl_chart` | ^0.69.0 | Graphiques statistiques (barres) |
| `intl` | ^0.20.2 | Formatage des dates en français |
| `flutter_localizations` | sdk: flutter | Localisation Material (fr_FR) |
| `local_auth` | ^2.3.0 | Authentification biométrique (prévu) |
| `flutter_secure_storage` | ^9.2.2 | Stockage chiffré du PIN |
| `http` | ^1.2.2 | Appels API (Coach IA — prévu) |
| `flutter_markdown` | ^0.7.3 | Rendu Markdown (Coach IA — prévu) |
| `lottie` | ^3.1.3 | Animations vectorielles (prévu) |

### 4.4 Pattern architectural : Provider + Service Layer

L'application suit une architecture en couches strictement séparées, favorisant la testabilité et la maintenabilité :

```
┌──────────────────────────────────────────────────┐
│               UI (Screens / Widgets)              │
│    HomeScreen · CalendarScreen · ConseilsScreen   │
│    StatsScreen · SettingsScreen · PinLockScreen   │
│    PhaseCard · CycleInfoCard                      │
└─────────────────────┬────────────────────────────┘
                      │ context.watch / context.read
┌─────────────────────▼────────────────────────────┐
│              CycleProvider                        │
│   État global · Méthodes métier · notifyListeners │
└──────────┬───────────────────────┬───────────────┘
           │                       │
┌──────────▼──────────┐ ┌──────────▼──────────────┐
│    CycleService     │ │   StorageService          │
│  Calculs purs       │ │   CRUD Hive               │
│  Phases · Prédic.   │ ├─────────────────────────┤
│  Moyenne glissante  │ │   NotificationService     │
└─────────────────────┘ │   Planification locale    │
                        └─────────────────────────-┘
```

**Principes respectés :**
- **Séparation des responsabilités** : chaque couche a un rôle unique et délimité
- **Immuabilité des calculs** : `CycleService` est un service pur sans état ni effets de bord
- **Flux unidirectionnel** : l'UI déclenche des actions → le Provider met à jour → l'UI se reconstruit

---

## 5. Structure du projet

### 5.1 Arborescence complète

```
flowcare/
├── pubspec.yaml                       # Dépendances et configuration Flutter
├── analysis_options.yaml              # Règles de lint Dart
├── lib/
│   ├── main.dart                      # Point d'entrée, routing, PinGate, MainShell
│   ├── models/
│   │   ├── cycle_entry.dart           # Modèle entrée de cycle (Hive @typeId 0)
│   │   ├── cycle_entry.g.dart         # Adaptateur Hive généré automatiquement
│   │   ├── user_settings.dart         # Modèle paramètres utilisateur (Hive @typeId 2)
│   │   └── user_settings.g.dart       # Adaptateur Hive généré automatiquement
│   ├── providers/
│   │   └── cycle_provider.dart        # ChangeNotifier — état global de l'application
│   ├── services/
│   │   ├── cycle_service.dart         # Logique pure : phases, calculs, prédictions
│   │   ├── storage_service.dart       # CRUD Hive : cycles et paramètres
│   │   └── notification_service.dart  # Planification notifications locales TZ-aware
│   ├── screens/
│   │   ├── splash_screen.dart         # Splash animé (scale + fade, 1,8 s)
│   │   ├── pin_lock_screen.dart       # Écran de verrouillage PIN avec shake
│   │   ├── home_screen.dart           # Accueil : phase, actions, info cycle
│   │   ├── calendar_screen.dart       # Calendrier interactif table_calendar
│   │   ├── conseils_screen.dart       # 40+ conseils filtrés par phase
│   │   ├── stats_screen.dart          # Statistiques et graphiques fl_chart
│   │   └── settings_screen.dart       # Configuration utilisateur complète
│   ├── widgets/
│   │   ├── phase_card.dart            # Carte hero : gradient, jauge, phase
│   │   └── cycle_info_card.dart       # 3 tuiles : prochaine date, jours, moyenne
│   └── theme/
│       └── app_theme.dart             # Material 3 — thème clair et sombre
├── assets/
│   ├── images/
│   │   ├── logo.png                   # Logo de l'application
│   │   └── splash.png                 # Image splash
│   ├── data/
│   │   └── conseils.json              # Données de conseils (format JSON)
│   └── screenshots/                   # Captures d'écran (rapport)
├── android/                           # Configuration native Android (Gradle)
├── ios/                               # Configuration native iOS (Xcode)
└── test/
    └── widget_test.dart               # Tests unitaires de base
```

**Métriques du code :**

| Indicateur | Valeur |
|-----------|--------|
| Fichiers Dart | 19 |
| Lignes de code | 3 265 |
| Écrans | 7 |
| Widgets réutilisables | 2 |
| Services | 3 |
| Provider | 1 |
| Modèles Hive | 2 |

---

## 6. Description des modules et du code

### 6.1 `main.dart` — Point d'entrée et routing

Le fichier `main.dart` orchestre trois responsabilités distinctes :

**Initialisation asynchrone :**
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();       // Initialisation Hive + enregistrement adaptateurs
  await NotificationService.init();  // Initialisation plugin + demande permission Android
  runApp(const GuissMbaakhApp());
}
```

**Configuration de l'application :**
Le widget `GuissMbaakhApp` configure le `MaterialApp` avec :
- Injection du `CycleProvider` à la racine via `ChangeNotifierProvider`
- Thème clair/sombre piloté par `provider.settings.themeMode`
- Localisation française (`fr_FR`) pour les dates et composants Material
- Routes nommées (`/stats`, `/settings`)

**Contrôle d'accès PIN (`PinGate`) :**
```dart
class _PinGateState extends State<PinGate> {
  bool _unlocked = false;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<CycleProvider>().settings;
    // Interception si PIN activé et non encore validé cette session
    if (settings.pinEnabled && settings.pin != null && !_unlocked) {
      return PinLockScreen(
        correctPin: settings.pin!,
        onUnlocked: () => setState(() => _unlocked = true),
      );
    }
    return const MainShell();
  }
}
```

**Navigation par onglets (`MainShell`) :**
Utilise un `IndexedStack` pour conserver l'état de chaque onglet en mémoire lors des transitions, évitant les reconstructions coûteuses.

---

### 6.2 `cycle_service.dart` — Logique métier pure

Ce service statique sans état contient tous les algorithmes du domaine métier. Il ne dépend d'aucun framework Flutter.

**Algorithme de durée moyenne du cycle (moyenne glissante sur 4 cycles) :**
```dart
static int calculateAvgCycle(List<CycleEntry> cycles) {
  final sorted = List<CycleEntry>.from(cycles)
    ..sort((a, b) => a.startDate.compareTo(b.startDate));
  if (sorted.length < 2) return defaultCycleLength; // 28 jours par défaut

  // Fenêtre glissante : 4 derniers cycles pour rester représentatif
  final recent = sorted.length > 3
      ? sorted.sublist(sorted.length - 4)
      : sorted;

  int total = 0, count = 0;
  for (int i = 1; i < recent.length; i++) {
    total += recent[i].startDate.difference(recent[i - 1].startDate).inDays;
    count++;
  }
  return count > 0 ? (total / count).round() : defaultCycleLength;
}
```

**Détermination de la phase courante :**
```dart
static CyclePhase getCurrentPhase(List<CycleEntry> cycles, int avgCycleLength) {
  final day = getCycleDay(cycles, avgCycleLength);
  final avgPeriod = _avgPeriodLength(cycles); // Durée moyenne des règles

  if (day <= avgPeriod) return CyclePhase.menstrual;   // Jours 1 → fin règles
  if (day <= 13)        return CyclePhase.follicular;  // Jours suivants → J13
  if (day <= 16)        return CyclePhase.ovulation;   // J14 → J16
  return                       CyclePhase.luteal;      // J17 → fin cycle
}
```

**Prédiction de la prochaine période :**
```dart
static DateTime? predictNextPeriod(List<CycleEntry> cycles) {
  if (cycles.isEmpty) return null;
  final avg = calculateAvgCycle(cycles);
  final sorted = List<CycleEntry>.from(cycles)
    ..sort((a, b) => b.startDate.compareTo(a.startDate));
  // Date de prochaine règle = dernier début + durée moyenne
  return sorted.first.startDate.add(Duration(days: avg));
}
```

---

### 6.3 `storage_service.dart` — Persistance Hive

Hive est une base de données NoSQL légère orientée clé-valeur, nativement intégrée à Flutter. Elle ne requiert aucun serveur SQL et stocke les données en binaire chiffré sur l'appareil.

```dart
class StorageService {
  static Box<CycleEntry> get cycles => Hive.box<CycleEntry>('cycles');
  static Box<UserSettings> get settingsBox => Hive.box<UserSettings>('settings');

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(CycleEntryAdapter());    // Adaptateur généré
    Hive.registerAdapter(UserSettingsAdapter());  // Adaptateur généré
    await Hive.openBox<CycleEntry>('cycles');
    await Hive.openBox<UserSettings>('settings');
  }

  // Création ou mise à jour (upsert par clé = id)
  static Future<void> saveCycle(CycleEntry entry) async =>
      cycles.put(entry.id, entry);

  // Lecture triée du plus récent au plus ancien
  static List<CycleEntry> getAllCycles() =>
      cycles.values.toList()
        ..sort((a, b) => b.startDate.compareTo(a.startDate));

  static Future<void> deleteCycle(String id) async => cycles.delete(id);
}
```

---

### 6.4 `notification_service.dart` — Notifications locales

Les notifications sont entièrement locales — aucun serveur push n'est requis. Elles utilisent `flutter_local_notifications` avec gestion des fuseaux horaires via le package `timezone`.

```dart
static Future<void> schedule({
  required DateTime? nextPeriodDate,
  required int daysBefore,
  required int hour,
  required int minute,
  required bool enabled,
  required bool discretMode,
}) async {
  await _plugin.cancelAll(); // Annule toute notification précédente planifiée

  if (!enabled || nextPeriodDate == null) return;

  // Calcul de la date d'envoi avec fuseau horaire local
  final notifDay = nextPeriodDate.subtract(Duration(days: daysBefore));
  final scheduled = tz.TZDateTime(tz.local,
      notifDay.year, notifDay.month, notifDay.day, hour, minute);

  if (scheduled.isBefore(tz.TZDateTime.now(tz.local))) return; // Date passée

  // Mode discret : contenu neutre si téléphone visible par d'autres
  final title = discretMode ? 'Rappel' : 'Tes règles arrivent bientôt 💗';
  final body  = discretMode ? '...'
      : 'Dans $daysBefore jour${daysBefore > 1 ? 's' : ''}. Prends soin de toi.';

  await _plugin.zonedSchedule(0, title, body, scheduled,
      _kNotificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime);
}
```

---

## 7. Fonctionnalités détaillées

### 7.1 Écran d'accueil

L'accueil est le cœur de l'application. Il est entièrement réactif via `Consumer<CycleProvider>` et se reconstruit automatiquement à chaque modification de données.

**Composants affichés :**
- **`PhaseCard`** : carte hero pleine largeur avec gradient coloré selon la phase, jauge circulaire de progression dans le cycle, icône distinctive, nom et description bienveillante de la phase
- **`CycleInfoCard`** : 3 tuiles d'information condensée :
  - Date des prochaines règles (formatée en français via `intl`)
  - Jours restants (passe en ambre si ≤ 3 jours)
  - Durée moyenne du cycle

**Gestion des règles :**

| État | Bouton principal | Boutons secondaires |
|------|-----------------|-------------------|
| Pas de règles en cours | « Règles commencées » (rose) | — |
| Règles en cours | « Règles terminées » (violet) | Modifier début · Annuler l'entrée |

Tous les sélecteurs de date partagent un composant commun `_showDatePickerDialog` paramétrable, éliminant la duplication de code entre les 3 dialogues.

---

### 7.2 Calendrier interactif

Utilise le package `table_calendar` avec des `calendarBuilders` personnalisés pour injecter un rendu coloré sur les jours significatifs :

```dart
calendarBuilders: CalendarBuilders(
  defaultBuilder: (ctx, day, focusedDay) {
    if (provider.isPeriodDay(day)) {
      return _dayCell(day, AppColors.primary);    // Rose = règles
    }
    if (provider.isOvulationDay(day)) {
      return _dayCell(day, AppColors.secondary);  // Violet = ovulation
    }
    return null; // Rendu par défaut
  },
),
```

**Interactivité :** un clic sur n'importe quel jour affiche un panneau en bas de l'écran avec la date sélectionnée et un badge coloré indiquant son statut (Règles / Ovulation / Jour neutre).

---

### 7.3 Conseils personnalisés

**Plus de 40 conseils** organisés en 4 phases et 3 catégories, filtrés automatiquement selon la phase active de l'utilisatrice :

| Catégorie | Exemples de conseils disponibles |
|-----------|----------------------------------|
| **Nutrition** | Aliments riches en fer, tisane gingembre & curcuma, anti-inflammatoires, hydratation, aliments à éviter, recettes complètes avec apports nutritionnels |
| **Sport** | Yoga restauratif (phase 1), pilates & natation (phase 2), HIIT & musculation (phase 3), stretching & méditation (phase 4) |
| **Gestion douleur** | Bouillotte, respiration abdominale, automassage, aromathérapie |

Chaque conseil est un `ExpansionTile` avec :
- Icône colorée par catégorie
- Titre et label de catégorie
- Contenu long avec explications scientifiques
- Liste de tips pratiques avec puces cochables

---

### 7.4 Statistiques

Trois KPIs principaux et un graphique historique :

| Indicateur | Calcul |
|-----------|--------|
| Cycles enregistrés | `cycles.length` |
| Durée moy. cycle | Moyenne glissante 4 derniers cycles |
| Durée moy. règles | Moyenne des durées (entrées avec date de fin) |

**Graphique en barres** (`fl_chart`) : durée des 6 derniers cycles, axe Y borné entre 20 et 40 jours pour une lisibilité optimale. Affiché uniquement à partir de 2 cycles enregistrés.

---

### 7.5 Paramètres

Configuration complète organisée en 4 sections :

| Section | Options disponibles |
|---------|---------------------|
| **Cycle** | Durée du cycle : slider 21–35 jours · Durée des règles : slider 2–10 jours |
| **Notifications** | Activation on/off · Jours avant (slider) · Heure d'envoi (time picker) · Mode discret · Bouton de test |
| **Apparence** | Basculement thème clair / sombre |
| **Sécurité** | Activation PIN · Définition / modification du code à 4 chiffres |

Un bouton **« Enregistrer les paramètres »** confirme la sauvegarde et replannifie immédiatement les notifications.

---

## 8. Modèles de données

### 8.1 `CycleEntry` — Entrée de cycle

```dart
@HiveType(typeId: 0)
class CycleEntry extends HiveObject {
  @HiveField(0) late String   id;          // Identifiant unique (timestamp ms)
  @HiveField(1) late DateTime startDate;   // Date de début des règles
  @HiveField(2) DateTime?     endDate;     // Date de fin (null = cycle en cours)
  @HiveField(3) late int      flowLevel;   // 1 = léger · 2 = moyen · 3 = abondant
  @HiveField(4) late String   notes;       // Notes libres de l'utilisatrice

  // Durée calculée (null si cycle non terminé)
  int? duration() =>
      endDate == null ? null
      : endDate!.difference(startDate).inDays + 1;

  bool isOngoing() => endDate == null;
}
```

### 8.2 `UserSettings` — Préférences utilisateur

```dart
@HiveType(typeId: 2)
class UserSettings extends HiveObject {
  @HiveField(0)  int     avgCycleLength;   // Durée cycle (défaut : 28 j)
  @HiveField(1)  int     avgPeriodLength;  // Durée règles (défaut : 5 j)
  @HiveField(2)  bool    notifEnabled;     // Notifications actives
  @HiveField(3)  int     notifDaysBefore;  // Alerte N jours avant
  @HiveField(4)  String  ringtone;         // Sonnerie (défaut : 'default')
  @HiveField(5)  bool    pinEnabled;       // Protection PIN activée
  @HiveField(6)  String? pin;             // Code PIN (4 chiffres)
  @HiveField(7)  bool    darkMode;         // Thème sombre
  @HiveField(8)  bool    discretMode;      // Notifications neutres
  @HiveField(9)  int     notifHour;        // Heure de notification (défaut : 9)
  @HiveField(10) int     notifMinute;      // Minute de notification (défaut : 0)

  // Getter ThemeMode pour le MaterialApp
  ThemeMode get themeMode => darkMode ? ThemeMode.dark : ThemeMode.light;
}
```

### 8.3 Génération des adaptateurs Hive

Les fichiers `.g.dart` sont générés automatiquement par `hive_generator` via `build_runner`. Ces adaptateurs assurent la sérialisation/désérialisation binaire des objets Dart.

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 9. Gestion de l'état

### 9.1 Pattern Provider (ChangeNotifier)

L'application utilise un unique `CycleProvider` injecté à la racine du widget tree, accessible depuis n'importe quel écran :

```dart
// main.dart
ChangeNotifierProvider(
  create: (_) => CycleProvider()..load(), // Chargement initial au démarrage
  child: Consumer<CycleProvider>(
    builder: (context, provider, _) {
      return MaterialApp(
        themeMode: provider.settings.themeMode, // Thème réactif
        ...
      );
    },
  ),
)
```

### 9.2 `CycleProvider` — État global et interface métier

```dart
class CycleProvider extends ChangeNotifier {
  List<CycleEntry> _cycles   = [];
  UserSettings     _settings = UserSettings();

  // Propriétés dérivées — recalculées à chaque rebuild
  int         get avgCycleLength   => CycleService.calculateAvgCycle(_cycles);
  CyclePhase  get currentPhase     => CycleService.getCurrentPhase(_cycles, avgCycleLength);
  int         get cycleDay         => CycleService.getCycleDay(_cycles, avgCycleLength);
  DateTime?   get nextPeriodDate   => CycleService.predictNextPeriod(_cycles);
  int?        get daysUntilNextPeriod => nextPeriodDate
      ?.difference(DateTime.now()).inDays;
  bool        get isPeriodOngoing  => _cycles.isNotEmpty && _cycles.first.isOngoing();

  // Actions — chaque action persiste → recharge → notifie
  Future<void> startPeriod({DateTime? date})          async { ... }
  Future<void> endPeriod({DateTime? date})            async { ... }
  Future<void> updateOngoingStartDate(DateTime d)     async { ... }
  Future<void> cancelOngoingPeriod()                  async { ... }
  Future<void> saveSettings(UserSettings s)           async { ... }
}
```

### 9.3 Flux de données unidirectionnel

```
Action utilisateur (UI)
        ↓
CycleProvider.method()
        ↓
StorageService.save() / delete()
        ↓
CycleProvider.load()  ──→  notifyListeners()
        ↓
Rebuild des Consumer<CycleProvider> (UI)
```

Ce flux garantit que l'interface reflète toujours fidèlement l'état persisté.

---

## 10. Services

### 10.1 Responsabilités séparées

| Service | Responsabilité unique | Dépendances |
|---------|----------------------|-------------|
| `CycleService` | Calculs purs : phases, moyennes, prédictions | Aucune (Dart pur) |
| `StorageService` | CRUD Hive : lire, écrire, supprimer, lister | Hive |
| `NotificationService` | Planifier, annuler, tester les notifications | flutter_local_notifications, timezone |

### 10.2 Flux complet de planification des notifications

```
Événement déclencheur :
  saveSettings()  OU  load() au démarrage
            ↓
CycleProvider._scheduleNotification()
            ↓
NotificationService.schedule(
  nextPeriodDate : CycleService.predictNextPeriod(),
  daysBefore     : settings.notifDaysBefore,
  hour           : settings.notifHour,
  minute         : settings.notifMinute,
  enabled        : settings.notifEnabled,
  discretMode    : settings.discretMode
)
            ↓
_plugin.cancelAll()          ← Annule l'ancienne planification
            ↓
tz.TZDateTime (date + heure locale)
            ↓
_plugin.zonedSchedule(...)   ← Planifie la nouvelle notification
```

---

## 11. Interface utilisateur et thème

### 11.1 Material Design 3

L'application utilise **Material Design 3** (`useMaterial3: true`) avec `ColorScheme.fromSeed`, assurant une cohérence visuelle automatique sur toute l'interface, y compris les composants générés (boutons, cartes, navigation).

### 11.2 Thème clair / sombre

Deux thèmes complets sont définis dans `app_theme.dart`. Le basculement est instantané sans redémarrage grâce à la réactivité du `Consumer<CycleProvider>` sur `settings.themeMode`.

```dart
// Thème clair
static ThemeData light() => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    brightness: Brightness.light,
  ),
  ...
);

// Thème sombre
static ThemeData dark() => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    brightness: Brightness.dark,
  ),
  ...
);
```

### 11.3 Palette de couleurs

```dart
class AppColors {
  static const primary   = Color(0xFFD4537E);  // Rose — actions, règles
  static const secondary = Color(0xFF7E57C2);  // Violet — ovulation, calendrier
  static const success   = Color(0xFF26B593);  // Vert — phase folliculaire
  static const alert     = Color(0xFFFFA000);  // Ambre — alerte, phase lutéale
  static const neutral   = Color(0xFF9E9E9E);  // Gris — jours neutres, labels
  static const surface   = Color(0xFFFFF8FA);  // Fond clair (rose très pâle)
  static const darkSurface = Color(0xFF1C1B1F); // Fond sombre
}
```

### 11.4 Animations

| Animation | Écran | Technique | Durée |
|-----------|-------|-----------|-------|
| Scale + Fade | Splash screen | `AnimationController` + `CurvedAnimation` (easeOutBack) | 1 200 ms |
| Shake horizontal | PIN incorrect | `AnimationController` (elasticIn) | 400 ms |
| Expansion carte | Conseils | `ExpansionTile` Flutter natif | ~300 ms |
| Transition thème | Paramètres | Rebuild `MaterialApp` | Instantané |

### 11.5 Composants réutilisables

**`PhaseCard`** — Widget hero de l'accueil :
- Gradient dynamique selon la phase (4 variantes de couleurs)
- `CircularProgressIndicator` personnalisé pour la progression dans le cycle
- Icône distinctive par phase (goutte, fleur, soleil, lune)
- Texte de phase et description bienveillante

**`CycleInfoCard`** — 3 tuiles d'information :
- Date prochaine période (formatée `d MMM` en français)
- Jours restants (coloré en ambre si ≤ 3 jours, « Auj. » si délai dépassé)
- Durée moyenne du cycle

---

## 12. Sécurité et confidentialité

### 12.1 Données 100 % locales

Aucune donnée de l'utilisatrice ne quitte son appareil. Toutes les informations (cycles, paramètres, PIN) sont stockées exclusivement via Hive sur le stockage interne du téléphone. L'application ne nécessite aucune connexion Internet pour fonctionner.

### 12.2 Verrouillage par code PIN

Le `PinGate` intercepte l'accès à l'application dès le démarrage si le PIN est activé :

```dart
if (settings.pinEnabled && settings.pin != null && !_unlocked) {
  return PinLockScreen(
    correctPin: settings.pin!,
    onUnlocked: () => setState(() => _unlocked = true),
  );
}
```

**Fonctionnalités du PIN lock :**
- Clavier numérique dédié 3×4
- Indicateurs visuels animés (cercles remplis/vides)
- Animation de shake en cas de code incorrect
- Message d'erreur discret après échec
- Réinitialisation automatique des champs après erreur

### 12.3 Mode discret

Quand activé, les notifications ne révèlent aucun contenu sensible :

| Mode | Titre | Corps |
|------|-------|-------|
| Normal | « Tes règles arrivent bientôt 💗 » | « Dans 3 jours. Prends soin de toi. » |
| Discret | « Rappel » | « ... » |

Cette fonctionnalité protège la vie privée de l'utilisatrice si son téléphone est visible par d'autres personnes (entourage, collègues, partenaire).

---

## 13. Perspectives d'évolution

### 13.1 Coach IA (prévu — dépendances déjà intégrées)

Les packages `http` et `flutter_markdown` sont déjà déclarés dans `pubspec.yaml`, anticipant l'intégration d'un module de coaching intelligent basé sur l'API Claude (Anthropic). Ce module permettrait :

- Un chat contextuel personnalisé selon la phase du cycle
- Des réponses adaptées aux symptômes saisis par l'utilisatrice
- Des conseils générés dynamiquement et non statiques
- Un journal de santé analysé par IA

### 13.2 Authentification biométrique

Le package `local_auth` (^2.3.0) est déjà intégré comme dépendance. Il suffirait de brancher l'appel `localAuth.authenticate()` dans le `PinGate` comme alternative au PIN numérique (empreinte digitale ou reconnaissance faciale).

### 13.3 Tableau des améliorations fonctionnelles prioritaires

| Amélioration | Priorité | Effort estimé |
|-------------|---------|--------------|
| Saisie du niveau de flux et des notes par cycle | Haute | Faible (modèle déjà prêt) |
| Fenêtre de fertilité sur le calendrier | Haute | Faible |
| Historique modifiable des cycles | Haute | Moyen |
| Authentification biométrique | Haute | Faible (dépendance déjà là) |
| Export données (CSV / PDF) | Moyenne | Moyen |
| Graphiques d'humeur et de symptômes | Moyenne | Moyen |
| ThemeMode système (auto clair/sombre) | Basse | Très faible |
| Widget écran d'accueil Android | Basse | Élevé |
| Suivi température basale | Basse | Moyen |

### 13.4 Internationalisation

La base d'internationalisation est posée (`flutter_localizations`, locale `fr_FR`). L'ajout de nouvelles langues (arabe, wolof, anglais) ne nécessiterait qu'une extension des fichiers ARB sans modifier le code métier.

---

## 14. Conclusion

**GUISS MBAAKH** est une application mobile complète, fonctionnelle et rigoureusement architecturée, développée avec Flutter en suivant les bonnes pratiques du développement mobile moderne.

**Points forts du projet :**

| Dimension | Réalisation |
|-----------|------------|
| **Architecture** | Séparation stricte UI / Provider / Services / Modèles |
| **Persistance** | Hive local, binaire, sans réseau, sans configuration |
| **UX** | Material Design 3, thème adaptatif, animations soignées, palette par phase |
| **Confidentialité** | 100 % local, PIN, mode discret — privacy by design |
| **Maintenabilité** | 19 fichiers Dart · 3 265 lignes · zéro couplage fort |
| **Extensibilité** | Coach IA, biométrie et i18n préparés dès v1.0 |

L'application répond pleinement à sa problématique initiale : offrir aux femmes d'Afrique de l'Ouest un outil de suivi du cycle menstruel en français, simple, bienveillant, confidentiel et utilisable sans connexion Internet. Elle constitue une base solide pour évoluer vers une application de santé féminine à fort impact social.

---

*Rapport rédigé le 31 mai 2026*
*Application GUISS MBAAKH — v1.0.0+1*
*Masters SI/SR — Développement Mobile*