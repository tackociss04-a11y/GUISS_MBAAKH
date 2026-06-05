# GUISS MBAAKH
## Application Mobile de Suivi du Cycle Menstruel

---

<div align="center">

**Formation :** Masters SI/SR — Développement Mobile
**Date de remise :** 4 juin 2026
**Email :** cisstacko@gmail.com
**Version application :** 1.0.0+1

</div>

---

## TABLE DES MATIÈRES

CHAPITRE 1 : INTRODUCTION ........................................................... 3
- 1.1 Contexte et Problématique .................................................. 3
- 1.2 Objectifs du projet .............................................................. 4
- 1.3 Présentation générale de l'application ................................. 5

CHAPITRE 2 : ÉTUDE DU CADRE DE TRAVAIL ................................ 6
- 2.1 Étude de l'existant .............................................................. 6
- 2.2 Présentation de la plateforme GUISS MBAAKH ................... 7

CHAPITRE 3 : ANALYSE ET CONCEPTION ..................................... 10
- 3.1 Analyse des besoins .......................................................... 10
  - 3.1.1 Spécification des besoins ........................................... 10
    - 3.1.1.1 Besoins fonctionnels ............................................ 10
    - 3.1.1.2 Besoins non fonctionnels ...................................... 11
  - 3.1.2 Modélisation ................................................................ 11
- 3.2 Conception du système ...................................................... 12
  - 3.2.1 Diagrammes de cas d'utilisation (Use Case) ............... 12
  - 3.2.2 Diagrammes de séquences .......................................... 14
  - 3.2.3 Diagramme de classes ................................................ 16

CHAPITRE 4 : TECHNOLOGIES, LANGAGES, IMPLÉMENTATION ET TESTS ... 18
- 4.1 Outils utilisés .................................................................... 18
- 4.2 Choix technologiques ........................................................ 20
- 4.3 Implémentation .................................................................. 25
- 4.4 Tests et validation ............................................................. 30

CONCLUSION ET PERSPECTIVES .................................................... 34

---

## CHAPITRE 1 : INTRODUCTION

### 1.1 Contexte et Problématique

La santé féminine, et plus particulièrement le suivi du cycle menstruel, est un domaine qui souffre d'un manque d'outils numériques adaptés, accessibles et respectueux de la vie privée dans le contexte ouest-africain.

Les applications existantes sur le marché présentent plusieurs lacunes majeures :

- Elles sont majoritairement disponibles **en anglais uniquement**, créant une barrière linguistique pour de nombreuses utilisatrices francophones
- Elles requièrent une **connexion Internet permanente** et synchronisent les données sur des serveurs distants
- Elles collectent des **données personnelles sensibles** sans transparence sur leur utilisation
- Elles proposent des interfaces complexes, peu adaptées aux **usages mobiles africains**
- Elles ne tiennent pas compte du **contexte socioculturel** d'Afrique de l'Ouest, notamment en matière de discrétion

Cette situation crée un vide important : des millions de femmes ne disposent pas d'un outil numérique simple, sécurisé et culturellement adapté pour suivre leur santé menstruelle.

À cela s'ajoute une problématique de **confidentialité** : dans un environnement où le téléphone peut être partagé ou visible, les données de santé intimes ne doivent pas être exposées.

### 1.2 Objectifs du projet

**GUISS MBAAKH** — expression wolof signifiant **« prendre soin de soi »** — est une application mobile développée pour répondre directement à cette problématique. Le projet poursuit plusieurs objectifs :

**Objectif principal :**
Offrir à chaque utilisatrice un outil 100 % local, en français, pour suivre son cycle menstruel de façon simple, bienveillante et confidentielle.

**Objectifs spécifiques :**

| N° | Objectif | Indicateur de réussite |
|----|---------|----------------------|
| 1 | Enregistrer et suivre le cycle menstruel | Saisie des dates de début/fin des règles |
| 2 | Prédire automatiquement les prochaines règles | Algorithme de moyenne glissante sur 4 cycles |
| 3 | Comprendre les 4 phases du cycle | Affichage de la phase active avec description |
| 4 | Recevoir des conseils personnalisés | 40+ conseils filtrés par phase (nutrition, sport, douleur) |
| 5 | Visualiser les statistiques historiques | Graphiques des 6 derniers cycles |
| 6 | Protéger les données par code PIN | Verrouillage à 4 chiffres avec animation shake |
| 7 | Recevoir des rappels discrets | Notifications locales paramétrables avec mode discret |
| 8 | Fonctionner sans connexion Internet | Architecture 100 % locale (Hive, notifications locales) |

### 1.3 Présentation générale de l'application

GUISS MBAAKH est une application mobile **Flutter** destinée aux femmes souhaitant suivre leur santé menstruelle de manière autonome et confidentielle.

**Identité du projet :**

| Caractéristique | Valeur |
|----------------|--------|
| Nom | GUISS MBAAKH |
| Package | `guiss_mbaakh` |
| Version | 1.0.0+1 |
| Plateforme | Android (iOS compatible) |
| Langue | Français (fr_FR) |
| Données | 100 % locales (aucun serveur) |
| Connexion | Non requise |

**Navigation principale :**

L'application est organisée en 4 onglets accessibles en permanence depuis la barre de navigation inférieure :

| Onglet | Fonction |
|--------|---------|
| Accueil | Phase du cycle en cours, actions d'enregistrement |
| Calendrier | Visualisation historique et prédictions futures |
| Conseils | Recommandations personnalisées selon la phase |
| Paramètres | Configuration complète (cycle, notifications, sécurité) |

---

## CHAPITRE 2 : ÉTUDE DU CADRE DE TRAVAIL

### 2.1 Étude de l'existant

Avant de concevoir GUISS MBAAKH, une analyse comparative des solutions existantes a été réalisée afin d'identifier les forces, faiblesses et opportunités du marché.

#### 2.1.1 Applications existantes analysées

**Clue (BioWink GmbH)**
- Points forts : interface moderne, données scientifiques
- Faiblesses : anglais uniquement, données cloud obligatoires, abonnement premium pour certaines fonctionnalités

**Flo Health**
- Points forts : popularité, prédictions IA
- Faiblesses : collecte massive de données, connexion obligatoire, interface complexe, controversy sur la confidentialité des données

**Period Tracker (GP International)**
- Points forts : simple d'utilisation
- Faiblesses : publicités intrusives, données partagées avec des tiers, pas de version française complète

**Maya (Plackal Tech)**
- Points forts : disponible en plusieurs langues
- Faiblesses : synchronisation cloud obligatoire, fonctionnalités avancées payantes

#### 2.1.2 Tableau comparatif

| Critère | Clue | Flo | Period Tracker | **GUISS MBAAKH** |
|---------|------|-----|---------------|-----------------|
| Langue française | Partielle | Oui | Non | **Oui (100 %)** |
| Données locales | Non | Non | Non | **Oui** |
| Sans connexion | Non | Non | Partiel | **Oui** |
| Gratuit et sans pub | Non | Non | Non | **Oui** |
| Code PIN | Non | Non | Non | **Oui** |
| Mode discret | Non | Non | Non | **Oui** |
| Adapté Afrique Ouest | Non | Non | Non | **Oui** |
| Conseils par phase | Payant | Payant | Non | **Oui (gratuit)** |

#### 2.1.3 Conclusion de l'étude

L'analyse confirme un **vide réel** sur le marché pour les femmes africaines francophones. Aucune application existante ne combine :
- Langue française complète
- Données 100 % locales
- Mode discret intégré
- Conseils gratuits adaptés culturellement
- Fonctionnement hors connexion

GUISS MBAAKH est positionnée pour combler ces lacunes.

### 2.2 Présentation de la plateforme GUISS MBAAKH

#### 2.2.1 Charte visuelle par phase du cycle

L'une des caractéristiques les plus distinctives de GUISS MBAAKH est son **système de couleurs adaptatif** : la palette de l'interface change automatiquement selon la phase du cycle détectée, offrant une expérience immersive et intuitive.

| Phase | Couleur dominante | Gradient | Signification |
|-------|------------------|---------|---------------|
| Menstruelle | Rose | `#E8527A → #B52060` | Corps qui se renouvelle |
| Folliculaire | Vert | `#26B593 → #0A8A6A` | Énergie montante |
| Ovulation | Violet | `#9575CD → #5E35B1` | Pic de fertilité et créativité |
| Lutéale | Ambre | `#FFB74D → #E65100` | Préparation et intériorité |

#### 2.2.2 Écran d'accueil — Phase menstruelle

![Écran d'accueil](assets/screenshots/screen_accueil.png)

L'accueil présente :
- Une **carte hero** avec gradient rose et jauge circulaire indiquant le jour dans le cycle
- Le nom et la description bienveillante de la phase active
- Trois tuiles d'information rapide : prochaine date de règles, jours restants, durée moyenne du cycle
- Le bouton d'action principal **« Règles commencées »**

#### 2.2.3 Écran Calendrier

![Écran calendrier](assets/screenshots/screen_calendrier.png)

Le calendrier mensuel interactif affiche les jours du cycle avec un code couleur (rose pour les règles, violet pour l'ovulation). L'utilisatrice navigue entre les mois et clique sur une date pour voir son statut.

#### 2.2.4 Écran Conseils

![Écran conseils](assets/screenshots/screen_conseils_liste.png)

Plus de 40 conseils filtrés automatiquement selon la phase active, organisés en 3 catégories : Nutrition, Sport et Gestion de la douleur.

#### 2.2.5 Écran Paramètres

![Écran paramètres](assets/screenshots/screen_parametres.png)

Configuration complète : durée du cycle (slider), notifications (délai, heure, mode discret), thème sombre et protection PIN.

---

## CHAPITRE 3 : ANALYSE ET CONCEPTION DES DIFFÉRENTS SERVICES DE GUISS MBAAKH

### 3.1 Analyse des besoins

#### 3.1.1 Spécification des besoins

##### 3.1.1.1 Besoins fonctionnels

Les besoins fonctionnels décrivent les fonctionnalités que le système doit impérativement proposer :

**Module Cycle (enregistrement et suivi) :**
- BF01 : L'utilisatrice doit pouvoir déclarer le début de ses règles (avec date personnalisable)
- BF02 : L'utilisatrice doit pouvoir déclarer la fin de ses règles
- BF03 : L'utilisatrice doit pouvoir modifier la date de début d'un cycle en cours
- BF04 : L'utilisatrice doit pouvoir annuler une entrée de cycle en cours
- BF05 : Le système doit calculer automatiquement la durée moyenne du cycle (moyenne glissante sur les 4 derniers)
- BF06 : Le système doit prédire automatiquement la date des prochaines règles
- BF07 : Le système doit déterminer la phase du cycle en cours (menstruelle, folliculaire, ovulation, lutéale)
- BF08 : Le système doit calculer le jour courant dans le cycle

**Module Calendrier :**
- BF09 : Afficher un calendrier mensuel interactif
- BF10 : Marquer les jours de règles en rose
- BF11 : Marquer les jours d'ovulation en violet
- BF12 : Afficher le statut d'un jour au clic

**Module Conseils :**
- BF13 : Afficher des conseils filtrés selon la phase active
- BF14 : Organiser les conseils par catégorie (Nutrition, Sport, Douleur)
- BF15 : Permettre l'expansion d'un conseil pour voir son contenu détaillé

**Module Statistiques :**
- BF16 : Afficher le nombre de cycles enregistrés
- BF17 : Afficher la durée moyenne du cycle et des règles
- BF18 : Afficher un graphique en barres des 6 derniers cycles

**Module Paramètres :**
- BF19 : Permettre de configurer la durée du cycle et des règles via sliders
- BF20 : Permettre d'activer/désactiver les notifications et de les configurer (délai, heure)
- BF21 : Permettre d'activer un mode discret pour les notifications
- BF22 : Permettre de basculer entre thème clair et sombre
- BF23 : Permettre d'activer et de définir un code PIN à 4 chiffres
- BF24 : Envoyer une notification de test

**Module Sécurité :**
- BF25 : Verrouiller l'accès à l'application par code PIN au démarrage
- BF26 : Afficher une animation shake en cas de PIN incorrect
- BF27 : Activer un mode discret sur les notifications (contenu neutre)

##### 3.1.1.2 Besoins non fonctionnels

Les besoins non fonctionnels définissent les contraintes de qualité du système :

| Code | Catégorie | Description |
|------|-----------|-------------|
| BNF01 | **Confidentialité** | Toutes les données doivent rester sur l'appareil (aucun serveur distant) |
| BNF02 | **Disponibilité** | L'application doit fonctionner sans connexion Internet |
| BNF03 | **Performance** | L'application doit démarrer en moins de 2 secondes |
| BNF04 | **Réactivité** | Chaque action utilisateur doit produire une réponse visuelle immédiate |
| BNF05 | **Compatibilité** | Android API 21 minimum (Android 5.0+), iOS compatible |
| BNF06 | **Maintenabilité** | Architecture en couches, séparation stricte des responsabilités |
| BNF07 | **Accessibilité** | Interface en français, icônes intuitives, textes lisibles |
| BNF08 | **Sécurité** | Code PIN chiffré (flutter_secure_storage), données locales uniquement |
| BNF09 | **Évolutivité** | Architecture préparée pour l'ajout de modules (Coach IA, biométrie) |
| BNF10 | **Légèreté** | APK compact, aucune dépendance à des services cloud |

#### 3.1.2 Modélisation

La modélisation de l'application suit le standard **UML (Unified Modeling Language)**. Trois types de diagrammes ont été produits :

1. **Diagrammes de cas d'utilisation** — pour identifier les acteurs et leurs interactions
2. **Diagrammes de séquences** — pour décrire les flux d'actions dans le temps
3. **Diagramme de classes** — pour représenter la structure des données et leurs relations

**Acteurs identifiés :**

| Acteur | Rôle |
|--------|------|
| **Utilisatrice** | Acteur principal — interagit avec toutes les fonctionnalités |
| **Système (CycleProvider)** | Gère l'état global et orchestre les services |
| **StorageService (Hive)** | Persiste et récupère les données localement |
| **NotificationService** | Planifie et envoie les notifications locales |

### 3.2 Conception du système

#### 3.2.1 Diagrammes de cas d'utilisation (Use Case)

**Cas d'utilisation principal — Module Cycle :**

```
                    ┌─────────────────────────────────────────┐
                    │         Système GUISS MBAAKH             │
                    │                                          │
                    │  ┌──────────────────────────────────┐   │
                    │  │    <<include>>                   │   │
    ┌───────────┐   │  │  Déclarer début des règles       │   │
    │           │───┼──▶  Choisir une date                │   │
    │           │   │  └──────────────────────────────────┘   │
    │           │   │                                          │
    │           │   │  ┌──────────────────────────────────┐   │
    │Utilisatrice│──┼──▶  Déclarer fin des règles          │   │
    │           │   │  └──────────────────────────────────┘   │
    │           │   │                                          │
    │           │   │  ┌──────────────────────────────────┐   │
    │           │───┼──▶  Consulter phase du cycle         │   │
    │           │   │  │    <<extend>>                    │   │
    └───────────┘   │  │  Voir conseils de la phase        │   │
                    │  └──────────────────────────────────┘   │
                    │                                          │
                    │  ┌──────────────────────────────────┐   │
                    │  │  Configurer notifications         │   │
                    │  │    <<include>>                   │   │
                    │  │  Activer mode discret             │   │
                    │  └──────────────────────────────────┘   │
                    │                                          │
                    │  ┌──────────────────────────────────┐   │
                    │  │  Sécuriser l'accès (PIN)          │   │
                    │  └──────────────────────────────────┘   │
                    └─────────────────────────────────────────┘
```

**Cas d'utilisation — Module Sécurité :**

```
    ┌───────────┐
    │           │     ┌─────────────────────────────────────┐
    │           │     │  [PIN activé]                       │
    │Utilisatrice│────▶  Saisir code PIN (4 chiffres)        │
    │           │     │    → Succès : accès accordé          │
    │           │     │    → Échec  : animation shake        │
    └───────────┘     │             + message erreur         │
                      └─────────────────────────────────────┘
```

**Cas d'utilisation — Module Notifications :**

```
    ┌───────────┐
    │           │     ┌─────────────────────────────────────┐
    │           │────▶│  Activer les notifications           │
    │           │     │  Définir jours avant les règles      │
    │Utilisatrice│────▶│  Choisir l'heure de notification    │
    │           │     │  Activer mode discret                │
    │           │     │  Tester la notification              │
    └───────────┘     └─────────────────────────────────────┘
```

#### 3.2.2 Diagrammes de séquences

**Séquence 1 : Déclarer le début des règles**

```
Utilisatrice    HomeScreen    CycleProvider    StorageService    NotifService
     │               │               │                │               │
     │──Appuyer sur──▶               │                │               │
     │  "Règles       │               │                │               │
     │  commencées"   │               │                │               │
     │               │──Ouvrir──────▶│                │               │
     │               │  DatePicker   │                │               │
     │◀──────────────│               │                │               │
     │──Confirmer────▶               │                │               │
     │   la date      │──startPeriod(date)────────────▶               │
     │               │               │──saveCycle()──▶│               │
     │               │               │◀──────────────-│               │
     │               │               │──load()────────▶               │
     │               │               │◀── cycles ─────│               │
     │               │               │──_schedule()───────────────────▶
     │               │               │◀───────────────────────────────│
     │               │               │──notifyListeners()             │
     │               │◀──rebuild─────│                │               │
     │◀──UI mise─────│               │                │               │
     │  à jour        │               │                │               │
```

**Séquence 2 : Déverrouillage par PIN**

```
Utilisatrice    PinGate    PinLockScreen    CycleProvider    MainShell
     │             │              │                │              │
     │──Ouvrir─────▶              │                │              │
     │  l'app       │──watch()────▶                │              │
     │             │              │◀───settings────│              │
     │             │──[PIN actif]─▶                │              │
     │             │              │──Afficher──────▶              │
     │             │              │  clavier PIN   │              │
     │◀────────────│──────────────│                │              │
     │──Saisir─────────────────────▶              │              │
     │  PIN         │              │──Vérifier      │              │
     │             │              │  le code       │              │
     │             │              │──[Correct]─────▶              │
     │             │◀─onUnlocked()│                │              │
     │             │──setState────▶                │              │
     │             │  _unlocked=true               │              │
     │             │──────────────────────────────────────────────▶
     │◀────────────│──────────────│────────────────│──MainShell───│
```

**Séquence 3 : Planification d'une notification**

```
CycleProvider    CycleService    NotificationService    Système OS
     │                │                  │                  │
     │──predictNextPeriod()              │                  │
     │──────────────▶│                  │                  │
     │◀─nextDate─────│                  │                  │
     │                │                  │                  │
     │──schedule(nextDate, settings)─────▶                  │
     │                │                  │──cancelAll()─────▶
     │                │                  │◀─────────────────│
     │                │                  │──Calculer TZDate  │
     │                │                  │──zonedSchedule()─▶
     │                │                  │◀─────────────────│
     │◀──────────────────────────────────│                  │
     │                │                  │                  │
     │           [Au moment prévu]        │                  │
     │                │                  │◀──Déclencher──────│
     │                │                  │  notification     │
```

#### 3.2.3 Diagramme de classes

```
┌──────────────────────────┐
│       CycleEntry          │
│  (@HiveType typeId: 0)    │
├──────────────────────────┤
│ + id: String              │
│ + startDate: DateTime     │
│ + endDate: DateTime?      │
│ + flowLevel: int          │
│ + notes: String           │
├──────────────────────────┤
│ + duration(): int?        │
│ + isOngoing(): bool       │
└──────────────────────────┘
            │
            │ 1..*
            │
┌───────────▼──────────────┐      ┌──────────────────────────┐
│      CycleProvider        │◀─────│      UserSettings         │
│   (ChangeNotifier)        │ 1    │  (@HiveType typeId: 2)    │
├──────────────────────────┤      ├──────────────────────────┤
│ - _cycles: List<Cycle>   │      │ + avgCycleLength: int     │
│ - _settings: UserSettings │      │ + avgPeriodLength: int    │
├──────────────────────────┤      │ + notifEnabled: bool      │
│ + currentPhase: CyclePhase│     │ + notifDaysBefore: int    │
│ + cycleDay: int           │      │ + pinEnabled: bool        │
│ + nextPeriodDate: DateTime│      │ + pin: String?            │
│ + isPeriodOngoing: bool   │      │ + darkMode: bool          │
├──────────────────────────┤      │ + discretMode: bool       │
│ + startPeriod()           │      │ + notifHour: int          │
│ + endPeriod()             │      │ + notifMinute: int        │
│ + cancelOngoingPeriod()   │      ├──────────────────────────┤
│ + saveSettings()          │      │ + themeMode: ThemeMode    │
└──────────┬───────────────┘      └──────────────────────────┘
           │ uses
     ┌─────┼─────────────┐
     │     │             │
     ▼     ▼             ▼
┌─────────────┐  ┌──────────────┐  ┌───────────────────────┐
│CycleService │  │StorageService│  │  NotificationService  │
│ (static)    │  │  (static)    │  │      (static)         │
├─────────────┤  ├──────────────┤  ├───────────────────────┤
│+calculateAvg│  │+saveCycle()  │  │+init()                │
│ Cycle()     │  │+getAllCycles()│  │+schedule()            │
│+getCurrentP │  │+deleteCycle()│  │+sendTest()            │
│ hase()      │  │+saveSettings()│  │+cancelAll()           │
│+getCycleDay()│  │+getSettings() │  └───────────────────────┘
│+predictNext │  └──────────────┘
│ Period()    │
└─────────────┘
```

**Énumération `CyclePhase` :**
```dart
enum CyclePhase { menstrual, follicular, ovulation, luteal }
```

---

## CHAPITRE 4 : ÉTUDE DES TECHNOLOGIES, LANGAGES, IMPLÉMENTATION ET TESTS

### 4.1 Outils utilisés

#### 4.1.1 Android Studio

![Android Studio](assets/screenshots/screen_ide.png)

Android Studio est l'IDE officiel pour le développement Android, basé sur IntelliJ IDEA. Il a été utilisé comme environnement principal de développement pour ce projet grâce à :
- Le **plugin Flutter** et **Dart** intégrés
- Le gestionnaire d'émulateurs **AVD Manager** (Android Virtual Device)
- Le **débogueur Flutter** avec hot reload
- Le **profiler** de performances
- La **console de logs** (logcat) pour le diagnostic

**Version utilisée :** Android Studio Ladybug (2024.2.x)

#### 4.1.2 GitHub

GitHub a été utilisé comme plateforme de versionnement et de sauvegarde du code source :
- Suivi des modifications par commits
- Sauvegarde distante du projet
- Historique complet du développement

#### 4.1.3 pub.dev (Gestionnaire de paquets Dart/Flutter)

`pub.dev` est le dépôt officiel des packages Flutter/Dart, équivalent à npm pour JavaScript ou pip pour Python. Toutes les dépendances du projet y ont été récupérées via `pubspec.yaml`.

#### 4.1.4 ChatGPT / Intelligence Artificielle

Des outils d'IA générative ont été utilisés en support pour :
- La rédaction des conseils de santé (40+ entrées)
- La validation des formules de calcul des phases du cycle
- L'aide à la résolution de problèmes techniques ponctuels

#### 4.1.5 ADB (Android Debug Bridge)

`adb` est un outil en ligne de commande inclus dans le SDK Android permettant de :
- Installer l'APK sur l'émulateur
- Consulter les logs de l'application
- Vérifier l'espace disque de l'émulateur (`adb shell df -h`)
- Diagnostiquer les erreurs d'installation

#### 4.1.6 Visual Studio Code

VS Code a été utilisé en complément pour l'édition rapide de fichiers JSON (données des conseils) et la rédaction de la documentation.

### 4.2 Choix technologiques

#### 4.2.1 Flutter

Flutter est le framework principal du projet. Développé par Google, il permet de créer des applications mobiles natives pour Android et iOS à partir d'un seul code source.

**Raisons du choix :**

| Critère | Justification |
|---------|--------------|
| **Cross-platform** | Un seul code compile en natif Android et iOS |
| **Performance native** | Rendu via le moteur Skia/Impeller, sans pont JavaScript |
| **Hot Reload** | Rechargement instantané de l'UI pendant le développement |
| **Material Design 3** | Composants UI modernes et accessibles prêts à l'emploi |
| **Écosystème riche** | +30 000 packages disponibles sur pub.dev |

#### 4.2.2 Dart

Dart est le langage de programmation de Flutter. C'est un langage fortement typé, null-safe depuis la version 2.12, compilé AOT (Ahead-Of-Time).

**Caractéristiques utilisées dans le projet :**
- **Null safety** : prévention des erreurs `null` à la compilation
- **`async`/`await`** : gestion propre des opérations asynchrones (Hive, notifications)
- **Extension methods** : enrichissement des types existants
- **Classes abstraites et interfaces** : structuration du code

#### 4.2.3 Hive (Base de données locale)

Hive est une base de données NoSQL légère, orientée clé-valeur, spécialement conçue pour Flutter. Elle stocke les données en binaire sur le stockage interne de l'appareil.

**Pourquoi Hive plutôt que SQLite :**

| Critère | Hive | SQLite |
|---------|------|--------|
| Performance | Très rapide (binaire) | Correcte (SQL) |
| Complexité | Simple (objets Dart) | Requêtes SQL requises |
| Chiffrement | Intégré (HiveAES) | Plugin supplémentaire |
| Flutter natif | Oui | Non (plugin tiers) |
| Serveur | Non requis | Non requis |

```dart
// Déclaration d'un modèle Hive
@HiveType(typeId: 0)
class CycleEntry extends HiveObject {
  @HiveField(0) late String   id;
  @HiveField(1) late DateTime startDate;
  @HiveField(2) DateTime?     endDate;
  @HiveField(3) late int      flowLevel;
  @HiveField(4) late String   notes;
}
```

#### 4.2.4 Provider (Gestion d'état)

Provider est la solution officielle recommandée par l'équipe Flutter pour la gestion de l'état réactif. Il est basé sur le pattern `ChangeNotifier`.

**Flux de données unidirectionnel :**
```
Action UI → CycleProvider.method() → StorageService → load() → notifyListeners() → Rebuild UI
```

```dart
// Injection à la racine de l'application
ChangeNotifierProvider(
  create: (_) => CycleProvider()..load(),
  child: Consumer<CycleProvider>(
    builder: (context, provider, _) => MaterialApp(
      themeMode: provider.settings.themeMode,
      ...
    ),
  ),
)
```

#### 4.2.5 flutter_local_notifications

Ce package gère les **notifications locales planifiées** sur Android et iOS, sans nécessiter de serveur push.

**Fonctionnalités utilisées :**
- `zonedSchedule()` : notification planifiée à une date/heure précise avec fuseau horaire
- `cancelAll()` : annulation des notifications existantes avant replanification
- `show()` : notification immédiate (test)

#### 4.2.6 table_calendar

Package de calendrier interactif hautement personnalisable pour Flutter. Utilisé pour l'écran Calendrier avec des `calendarBuilders` personnalisés pour afficher les codes couleur des phases.

#### 4.2.7 fl_chart

Bibliothèque de graphiques pour Flutter. Utilisée dans l'écran Statistiques pour afficher un graphique en barres des 6 derniers cycles.

#### 4.2.8 Material Design 3

L'application utilise **Material Design 3** (`useMaterial3: true`), la dernière version du design system de Google :
- `ColorScheme.fromSeed` : génération automatique d'une palette cohérente
- Composants modernes : `NavigationBar`, `Card`, `FilledButton`, `Slider`
- Thème clair et sombre entièrement définis

#### 4.2.9 Modélisation UML

Les diagrammes UML du projet ont été réalisés avec **PowerAMC** (ou équivalent) et représentés en ASCII dans ce rapport pour une lecture universelle.

### 4.3 Implémentation

#### 4.3.1 Initialisation du projet

Le projet a été initialisé avec la commande :
```bash
flutter create --org com.flowcare --project-name guiss_mbaakh flowcare
```

L'arborescence finale du projet :
```
flowcare/
├── pubspec.yaml              # Dépendances Flutter
├── lib/
│   ├── main.dart             # Point d'entrée
│   ├── models/               # Modèles de données (Hive)
│   ├── providers/            # CycleProvider (état global)
│   ├── services/             # CycleService, StorageService, NotificationService
│   ├── screens/              # 7 écrans
│   ├── widgets/              # Composants réutilisables
│   └── theme/                # Thème Material 3
├── assets/
│   ├── data/conseils.json    # 40+ conseils structurés
│   └── images/               # Logo et splash
└── android/                  # Configuration native Android
```

#### 4.3.2 Conception de la base de données

La persistance repose sur **Hive** avec deux boîtes (équivalent de tables) :

**Boîte `cycles` — Historique des cycles :**

| Champ | Type | Description |
|-------|------|-------------|
| `id` | String | Identifiant unique (timestamp en ms) |
| `startDate` | DateTime | Date de début des règles |
| `endDate` | DateTime? | Date de fin (null = cycle en cours) |
| `flowLevel` | int | Flux (1=léger, 2=moyen, 3=abondant) |
| `notes` | String | Notes libres |

**Boîte `settings` — Paramètres utilisateur :**

| Champ | Type | Valeur par défaut |
|-------|------|------------------|
| `avgCycleLength` | int | 28 |
| `avgPeriodLength` | int | 5 |
| `notifEnabled` | bool | false |
| `notifDaysBefore` | int | 2 |
| `pinEnabled` | bool | false |
| `pin` | String? | null |
| `darkMode` | bool | false |
| `discretMode` | bool | false |

**Génération des adaptateurs :**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

#### 4.3.3 Développement des interfaces utilisateur

**7 écrans développés :**

| Écran | Fichier | Description |
|-------|---------|-------------|
| Splash | `splash_screen.dart` | Animation scale + fade (1,2 s) |
| PIN Lock | `pin_lock_screen.dart` | Clavier numérique avec shake animation |
| Accueil | `home_screen.dart` | Phase, actions, infos cycle |
| Calendrier | `calendar_screen.dart` | table_calendar personnalisé |
| Conseils | `conseils_screen.dart` | 40+ conseils ExpansionTile |
| Statistiques | `stats_screen.dart` | KPIs + graphique fl_chart |
| Paramètres | `settings_screen.dart` | Configuration complète |

**2 widgets réutilisables :**

- `PhaseCard` : carte hero avec gradient adaptatif, jauge circulaire, icône par phase
- `CycleInfoCard` : 3 tuiles (prochaine date, jours restants, durée moyenne)

#### 4.3.4 Algorithmes de calcul du cycle

**Calcul de la durée moyenne (moyenne glissante, 4 derniers cycles) :**
```dart
static int calculateAvgCycle(List<CycleEntry> cycles) {
  final sorted = List<CycleEntry>.from(cycles)
    ..sort((a, b) => a.startDate.compareTo(b.startDate));
  if (sorted.length < 2) return defaultCycleLength; // 28 j par défaut

  final recent = sorted.length > 3
      ? sorted.sublist(sorted.length - 4)
      : sorted;

  int total = 0, count = 0;
  for (int i = 1; i < recent.length; i++) {
    total += recent[i].startDate.difference(recent[i-1].startDate).inDays;
    count++;
  }
  return count > 0 ? (total / count).round() : defaultCycleLength;
}
```

**Détermination de la phase courante :**
```dart
static CyclePhase getCurrentPhase(List<CycleEntry> cycles, int avgCycleLength) {
  final day = getCycleDay(cycles, avgCycleLength);
  final avgPeriod = _avgPeriodLength(cycles);

  if (day <= avgPeriod) return CyclePhase.menstrual;  // J1 → fin règles
  if (day <= 13)        return CyclePhase.follicular; // Jours suivants → J13
  if (day <= 16)        return CyclePhase.ovulation;  // J14 → J16
  return                       CyclePhase.luteal;     // J17 → fin cycle
}
```

#### 4.3.5 Gestion des notifications locales

Les notifications sont planifiées sans serveur, directement sur l'appareil :

```dart
static Future<void> schedule({
  required DateTime? nextPeriodDate,
  required int daysBefore,
  required int hour,
  required int minute,
  required bool enabled,
  required bool discretMode,
}) async {
  await _plugin.cancelAll(); // Annule les anciennes planifications

  if (!enabled || nextPeriodDate == null) return;

  final notifDay = nextPeriodDate.subtract(Duration(days: daysBefore));
  final scheduled = tz.TZDateTime(tz.local,
      notifDay.year, notifDay.month, notifDay.day, hour, minute);

  if (scheduled.isBefore(tz.TZDateTime.now(tz.local))) return;

  final title = discretMode ? 'Rappel' : 'Tes règles arrivent bientôt';
  final body  = discretMode ? '...'
      : 'Dans $daysBefore jour${daysBefore > 1 ? 's' : ''}. Prends soin de toi.';

  await _plugin.zonedSchedule(0, title, body, scheduled, _kNotificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime);
}
```

#### 4.3.6 Gestion des rôles et des accès

L'application gère un accès unique (mono-utilisatrice) avec un contrôle PIN optionnel. Le composant `PinGate` intercepte toute navigation si le PIN est activé :

```dart
class _PinGateState extends State<PinGate> {
  bool _unlocked = false;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<CycleProvider>().settings;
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

### 4.4 Tests et validation

#### 4.4.1 Page d'accueil et connexion (Splash + PIN)

L'écran de démarrage présente une animation scale + fade de 1,2 seconde, suivie de l'écran PIN si activé, ou directement de l'accueil principal.

**Comportements validés :**
- Animation splash correctement jouée au démarrage
- Redirection vers PinLockScreen si PIN activé dans les paramètres
- Accès direct à MainShell si PIN désactivé
- Animation shake déclenchée sur code incorrect
- Déverrouillage immédiat sur code correct

#### 4.4.2 Interface principale — Écran d'accueil

![Écran d'accueil](assets/screenshots/screen_accueil.png)

**Comportements validés :**
- Affichage correct de la phase et du gradient correspondant
- Jauge circulaire proportionnelle au jour dans le cycle
- Bouton « Règles commencées » visible quand aucun cycle en cours
- Basculement vers « Règles terminées » quand cycle actif
- Mise à jour instantanée de toutes les tuiles après action

#### 4.4.3 Création et gestion des entrées de cycle

**Scénarios de test réalisés :**

| Scénario | Action | Résultat attendu | Résultat obtenu |
|---------|--------|-----------------|----------------|
| TC01 | Déclarer début des règles | Entrée créée, UI mise à jour | ✅ OK |
| TC02 | Déclarer fin des règles | `endDate` renseignée, cycle fermé | ✅ OK |
| TC03 | Modifier la date de début | `startDate` mise à jour | ✅ OK |
| TC04 | Annuler l'entrée en cours | Entrée supprimée de Hive | ✅ OK |
| TC05 | Prédiction après 1 cycle | Date calculée (début + 28 j) | ✅ OK |
| TC06 | Prédiction après 3 cycles | Moyenne glissante correcte | ✅ OK |

#### 4.4.4 Analyse statique du code

La commande `flutter analyze` a été exécutée sur l'ensemble du projet :

```bash
$ flutter analyze
Analyzing guiss_mbaakh...
No issues found! (ran in 3.2s)
```

**Résultat : 0 erreur, 0 avertissement.** Le code respecte l'intégralité des règles de lint Dart/Flutter définies dans `analysis_options.yaml`.

#### 4.4.5 Problème d'environnement rencontré et résolu

Lors du développement, un problème d'installation a été rencontré sur l'émulateur Android :

**Erreur :**
```
adb: failed to install .../app-debug.apk: Failure
[INSTALL_FAILED_INSUFFICIENT_STORAGE: Failed to override installation location]
```

**Diagnostic :** La partition `/data` de l'AVD était saturée (0 octets disponibles), constaté avec `adb shell df -h`. Il ne s'agissait pas d'un bug dans le code mais d'un manque d'espace disque sur l'émulateur.

**Résolution appliquée :**

| Étape | Commande / Action |
|-------|------------------|
| 1. Vérifier l'espace | `adb shell df -h` |
| 2. Désinstaller l'APK | `adb uninstall com.flowcare.flowcare` |
| 3. Wipe AVD | Android Studio → AVD Manager → Wipe Data |
| 4. Relancer | `flutter run` |

**Résultat :** L'application s'est installée et lancée correctement après la remise à zéro de l'AVD.

---

## CONCLUSION ET PERSPECTIVES

### Bilan du projet

**GUISS MBAAKH** est une application mobile Flutter complète, fonctionnelle et rigoureusement architecturée, répondant pleinement à la problématique identifiée en introduction.

**Récapitulatif des réalisations :**

| Dimension | Réalisation |
|-----------|------------|
| **Architecture** | Séparation stricte UI / Provider / Services / Modèles |
| **Persistance** | Hive local, binaire, sans réseau, sans configuration |
| **Fonctionnalités** | 7 écrans, 40+ conseils, graphiques, calendrier interactif |
| **UX** | Material Design 3, thème adaptatif, animations soignées, palette par phase |
| **Confidentialité** | 100 % local, PIN, mode discret — privacy by design |
| **Maintenabilité** | 19 fichiers Dart · ~3 265 lignes · zéro couplage fort |
| **Qualité du code** | `flutter analyze` sans erreur · lint strict respecté |
| **Extensibilité** | Coach IA, biométrie et i18n préparés dès v1.0 |

**Métriques du projet :**

| Indicateur | Valeur |
|-----------|--------|
| Fichiers Dart | 19 |
| Lignes de code | ~3 265 |
| Écrans | 7 |
| Widgets réutilisables | 2 |
| Services | 3 |
| Dépendances | 14 packages |
| Conseils intégrés | 40+ |

### Perspectives d'évolution

**Court terme (v1.1) :**
- Saisie du niveau de flux et des notes par cycle (modèle déjà prêt)
- Fenêtre de fertilité sur le calendrier
- Authentification biométrique (`local_auth` déjà intégré)

**Moyen terme (v2.0) :**
- **Coach IA** : chat contextuel basé sur la phase du cycle (dépendances `http` et `flutter_markdown` déjà intégrées)
- Export des données en CSV/PDF
- Graphiques d'humeur et de symptômes

**Long terme :**
- Internationalisation (wolof, arabe, anglais) — base i18n déjà posée
- Widget écran d'accueil Android
- Suivi de la température basale

L'application constitue une base solide pour évoluer vers un outil complet de santé féminine à fort impact social pour les femmes d'Afrique de l'Ouest.

---

*Rapport rédigé le 4 juin 2026*
*Application GUISS MBAAKH — v1.0.0+1*
*Masters SI/SR — Développement Mobile*
