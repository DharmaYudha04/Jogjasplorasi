import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'core/services/auth_service.dart';
import 'core/services/favorites_service.dart';
import 'core/services/notification_service.dart';
import 'core/theme/theme_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await AuthService.instance.init();
  await FavoritesService.instance.init();
  await NotificationService.instance.init();
  await ThemeProvider.instance.init();
  runApp(const JogjasplorasiApp());
}
