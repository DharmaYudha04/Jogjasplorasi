import 'package:flutter/material.dart';

import '../../../core/theme/theme_provider.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../widgets/batik_background.dart';
import '../../../widgets/glass_container.dart';
import '../../../widgets/premium_controls.dart';
import '../../../widgets/section_header.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  ThemeMode _mode = ThemeProvider.instance.mode;

  Future<void> _onModeChanged(ThemeMode value) async {
    setState(() => _mode = value);
    await ThemeProvider.instance.setThemeMode(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: BatikBackground(
        child: SafeArea(
          child: ListView(
            padding: AppSpacing.screenPadding,
            children: [
              const SectionHeader(
                title: 'Appearance',
                subtitle:
                    'Pilih tampilan aplikasi yang paling nyaman untuk kamu.',
              ),
              const SizedBox(height: AppSpacing.md),
              GlassContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Theme Mode',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    PremiumSegmentedControl<ThemeMode>(
                      groupValue: _mode,
                      onValueChanged: _onModeChanged,
                      children: const {
                        ThemeMode.system: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Text('System'),
                        ),
                        ThemeMode.light: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Text('Light'),
                        ),
                        ThemeMode.dark: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Text('Dark'),
                        ),
                      },
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Preference tersimpan lokal dan langsung diterapkan ke seluruh aplikasi.',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}