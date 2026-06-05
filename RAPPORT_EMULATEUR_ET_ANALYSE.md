# Rapport — Diagnostic et résolution : INSTALL_FAILED_INSUFFICIENT_STORAGE

**Auteur :** (votre nom)
**Projet :** Flowcare
**Date :** 4 juin 2026

**Résumé**
- Lors de l'exécution `flutter run`, l'application se construit correctement mais l'installation échoue avec l'erreur `INSTALL_FAILED_INSUFFICIENT_STORAGE` sur l'émulateur Android.
- L'analyse statique Dart/Flutter (`flutter analyze`) n'a retourné aucune erreur.

**Environnement**
- Système : Linux
- Projet Flutter : dossier racine (contenant `lib/main.dart`)
- Fichiers utiles :
  - [android/app/build.gradle.kts](android/app/build.gradle.kts) (contient `applicationId`)
  - [lib/main.dart](lib/main.dart)
  - [lib/screens/home_screen.dart](lib/screens/home_screen.dart)

**Problème observé (logs)**
- Erreur affichée :

  adb: failed to install .../app-debug.apk: Failure
  [INSTALL_FAILED_INSUFFICIENT_STORAGE: Failed to override installation location]

- Résultat de diagnostic : `adb shell df -h` montre la partition `/data` pleine (0 octets disponibles).

**Étapes pour reproduire**
1. Ouvrir le projet
2. Lancer `flutter run`
3. La compilation aboutit mais l'installation sur l'AVD échoue avec l'erreur ci-dessus

**Actions réalisées**
- `flutter analyze` — pas d'erreurs (OK)
- `flutter run` — construit l'APK mais échec d'installation
- `adb uninstall com.flowcare.flowcare` — tentative de désinstallation pour libérer de l'espace
- `adb shell df -h` — vérification des partitions (montré pleine pour `/data`)

**Diagnostic**
- La cause n'est pas un bug de code mais un manque d'espace disque sur l'émulateur Android.
- Solutions applicables : remettre à zéro l'AVD (wipe data), augmenter la taille de stockage interne du AVD, supprimer fichiers utilisateur sur l'AVD, ou exécuter sur un autre appareil.

**Commandes utiles**
- Vérifier espace et packages :
```bash
adb shell df -h
adb shell pm list packages | grep flowcare || true
```
- Désinstaller l'app (si installée) :
```bash
adb uninstall com.flowcare.flowcare || adb shell pm uninstall --user 0 com.flowcare.flowcare || true
```
- Supprimer fichiers média utilisateur (libère de l'espace sur `/sdcard`) :
```bash
adb shell rm -rf /sdcard/Download/* /sdcard/DCIM/* /sdcard/Movies/* || true
```
- Wipe AVD (GUI — Android Studio): Tools → AVD Manager → Actions → Wipe Data
- Wipe AVD (CLI) :
```bash
$ANDROID_SDK_ROOT/emulator/emulator -avd <AVD_NAME> -wipe-data
```
- Installer Android Emulator si `emulator` introuvable :
```bash
sdkmanager "emulator" "platform-tools"
```

**Résultat actuel**
- Application non installée sur l'AVD à cause du stockage insuffisant.
- L'analyse du code n'a pas révélé d'erreurs bloquantes.

**Recommandations (court terme)**
1. Dans Android Studio : ouvrir AVD Manager → Wipe Data → Cold Boot Now, puis relancer `flutter run`.
2. Si important de conserver l'AVD, éditer l'AVD (Advanced Settings) et augmenter `Internal Storage` ou `SD Card`.
3. Si vous préférez la CLI, exécuter les commandes de suppression de fichiers puis `flutter run`.

**Recommandations (long terme)**
- Surveiller la taille de l'AVD et augmenter la capacité par défaut lors de la création.
- Documenter les commandes de diagnostic dans le README du projet pour faciliter le dépannage futur.

**Annexes**
- Screenshot: image fournie par l'utilisateur (vue Android Studio — console montrant l'erreur).
- Logs complets : exécuter `flutter run -v` pour obtenir plus de détails si besoin.

---

Si vous voulez que je transforme ce rapport en PDF, que je l'ajoute au dépôt sous un autre nom, ou que je rédige une version en français plus formelle pour votre professeur, dites‑moi quelle option vous préférez.
