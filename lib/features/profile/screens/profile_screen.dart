import 'package:flutter/material.dart';

import '../../../core/navigation/app_page_route.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/services/biometric_service.dart';
import '../../../core/services/favorites_service.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/mock/destinations.dart';
import '../../../widgets/batik_background.dart';
import '../../../widgets/glass_container.dart';
import '../../../widgets/premium_states.dart';
import '../../../widgets/section_header.dart';
import '../../explore/screens/destination_detail_screen.dart';
import '../../settings/screens/settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _user;
  bool _canUseBio = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final user = await AuthService.instance.currentUser();
    final canUseBio = await BiometricService.instance.canUseBiometric();
    if (!mounted) return;
    setState(() {
      _user = user;
      _canUseBio = canUseBio;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final favorites = FavoritesService.instance.getFavorites();
    final favoriteDestinations = mockDestinations.where((e) => favorites.contains(e.id)).toList();
    return Scaffold(
      body: BatikBackground(
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: _load,
            child: ListView(
              padding: AppSpacing.screenPadding,
              children: [
                GlassContainer(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    children: [
                      const CircleAvatar(radius: 42, child: Icon(Icons.person_rounded, size: 36)),
                      const SizedBox(height: AppSpacing.sm),
                      Text(_user?['name'] ?? 'Guest User', style: theme.textTheme.titleLarge),
                      const SizedBox(height: AppSpacing.xs),
                      Text(_user?['email'] ?? '-', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.7))),
                      const SizedBox(height: AppSpacing.md),
                      ListTile(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        tileColor: theme.colorScheme.surface.withOpacity(0.48),
                        leading: const Icon(Icons.fingerprint_rounded),
                        title: const Text('Biometric Login'),
                        subtitle: Text(_canUseBio ? 'Perangkat mendukung autentikasi biometrik' : 'Biometrik belum tersedia'),
                        trailing: Icon(_canUseBio ? Icons.check_circle_rounded : Icons.cancel_rounded),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                SectionHeader(
                  title: 'Account',
                  trailing: IconButton(
                    onPressed: () => Navigator.of(context).push(AppPageRoute(page: const SettingsScreen())),
                    icon: const Icon(Icons.tune_rounded),
                    tooltip: 'Settings',
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                GlassContainer(
                  child: ListTile(
                    leading: const Icon(Icons.palette_outlined),
                    title: const Text('Appearance Settings'),
                    subtitle: const Text('Theme mode and UI preferences'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(AppPageRoute(page: const SettingsScreen())),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                const SectionHeader(title: 'Favorit Saya'),
                const SizedBox(height: AppSpacing.sm),
                if (favoriteDestinations.isEmpty)
                  const PremiumEmptyState(
                    title: 'Belum ada favorit',
                    message: 'Tambahkan destinasi dari halaman Explore untuk melihatnya di sini.',
                    icon: Icons.favorite_border_rounded,
                  )
                else
                  ...favoriteDestinations.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: GlassContainer(
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(item.imageUrl, width: 56, height: 56, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(width: 56, height: 56, color: Colors.black12)),
                          ),
                          title: Text(item.name),
                          subtitle: Text(item.category),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(AppPageRoute(page: DestinationDetailScreen(destination: item))),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
