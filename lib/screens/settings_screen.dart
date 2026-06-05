import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user_settings.dart';
import '../providers/cycle_provider.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final UserSettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = UserSettings.clone(context.read<CycleProvider>().settings);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _section('Cycle', [
            _sliderTile(
              'Durée du cycle',
              '${_settings.avgCycleLength} jours',
              Icons.loop,
              _settings.avgCycleLength.toDouble(),
              21,
              35,
              (v) => setState(() => _settings.avgCycleLength = v.round()),
            ),
            _sliderTile(
              'Durée des règles',
              '${_settings.avgPeriodLength} jours',
              Icons.water_drop,
              _settings.avgPeriodLength.toDouble(),
              2,
              10,
              (v) => setState(() => _settings.avgPeriodLength = v.round()),
            ),
          ]),
          _section('Notifications', [
            _switchTile(
              'Activer les notifications',
              Icons.notifications,
              _settings.notifEnabled,
              (v) => setState(() => _settings.notifEnabled = v),
            ),
            if (_settings.notifEnabled) ...[
              _sliderTile(
                'Alerter combien de jours avant',
                '${_settings.notifDaysBefore} j avant',
                Icons.timer,
                _settings.notifDaysBefore.toDouble(),
                1,
                7,
                (v) => setState(() => _settings.notifDaysBefore = v.round()),
              ),
              ListTile(
                leading: const Icon(Icons.access_time, color: AppColors.primary),
                title: const Text('Heure des notifications'),
                trailing: Text(
                  '${_settings.notifHour.toString().padLeft(2, '0')}:${_settings.notifMinute.toString().padLeft(2, '0')}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: AppColors.primary),
                ),
                onTap: _pickTime,
              ),
              _switchTile(
                'Mode discret (sans texte)',
                Icons.visibility_off,
                _settings.discretMode,
                (v) => setState(() => _settings.discretMode = v),
              ),
            ],
          ]),
          _section('Apparence', [
            _switchTile(
              'Mode sombre',
              Icons.dark_mode,
              _settings.darkMode,
              (v) => setState(() => _settings.darkMode = v),
            ),
          ]),
          _section('Sécurité', [
            _switchTile(
              'Protection par code PIN',
              Icons.lock,
              _settings.pinEnabled,
              (v) => setState(() => _settings.pinEnabled = v),
            ),
            if (_settings.pinEnabled)
              ListTile(
                leading: const Icon(Icons.pin, color: AppColors.primary),
                title: const Text('Changer le code PIN'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _changePIN(context),
              ),
          ]),
          const SizedBox(height: 24),
          if (_settings.notifEnabled)
            OutlinedButton.icon(
              onPressed: () async {
                await NotificationService.sendTest(discretMode: _settings.discretMode);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Notification de test envoyée !'),
                      backgroundColor: AppColors.secondary,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.all(16),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.notifications_active_outlined),
              label: const Text('Tester la notification'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.secondary,
                side: const BorderSide(color: AppColors.secondary),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.save),
            label: const Text('Enregistrer les paramètres'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(title,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary)),
        ),
        Card(child: Column(children: children)),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _switchTile(
      String title, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      secondary: Icon(icon, color: AppColors.primary),
      title: Text(title),
      value: value,
      activeThumbColor: AppColors.primary,
      onChanged: onChanged,
    );
  }

  Widget _sliderTile(String title, String valueLabel, IconData icon,
      double value, double min, double max, ValueChanged<double> onChanged) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(valueLabel,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: AppColors.primary)),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: (max - min).round(),
            activeColor: AppColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime:
          TimeOfDay(hour: _settings.notifHour, minute: _settings.notifMinute),
    );
    if (picked != null) {
      setState(() {
        _settings.notifHour = picked.hour;
        _settings.notifMinute = picked.minute;
      });
    }
  }

  Future<void> _changePIN(BuildContext context) async {
    String pin = '';
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nouveau code PIN'),
        content: TextField(
          keyboardType: TextInputType.number,
          maxLength: 4,
          obscureText: true,
          decoration: const InputDecoration(hintText: '4 chiffres'),
          onChanged: (v) => pin = v,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
          ElevatedButton(
            onPressed: () {
              if (pin.length == 4) {
                setState(() => _settings.pin = pin);
                Navigator.pop(ctx);
              }
            },
            child: const Text('Confirmer'),
          ),
        ],
      ),
    );
  }

  void _save() {
    context.read<CycleProvider>().saveSettings(_settings);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Paramètres enregistrés'),
        backgroundColor: AppColors.success,
      ),
    );
  }
}
