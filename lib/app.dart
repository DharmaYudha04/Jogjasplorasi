import 'package:flutter/material.dart';

import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'features/splash/screens/splash_screen.dart';

class JogjasplorasiApp extends StatefulWidget {
  const JogjasplorasiApp({super.key});

  @override
  State<JogjasplorasiApp> createState() => _JogjasplorasiAppState();
}

class _JogjasplorasiAppState extends State<JogjasplorasiApp> {
  @override
  void initState() {
    super.initState();
    ThemeProvider.instance.addListener(_handleThemeModeChanged);
  }

  @override
  void dispose() {
    ThemeProvider.instance.removeListener(_handleThemeModeChanged);
    super.dispose();
  }

  void _handleThemeModeChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeProvider.instance.mode,
      home: const SplashScreen(),
    );
  }
}
