import 'package:flutter/material.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/services/biometric_service.dart';
import '../../../core/services/favorites_service.dart';
import '../../../data/mock/destinations.dart';
import '../../../widgets/batik_background.dart';
import '../../explore/screens/destination_detail_screen.dart';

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
    final favorites = FavoritesService.instance.getFavorites();
    final favoriteDestinations = mockDestinations.where((e) => favorites.contains(e.id)).toList();
    return Scaffold(
      body: BatikBackground(
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: _load,
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.65), borderRadius: BorderRadius.circular(28)),
                  child: Column(
                    children: [
                      const CircleAvatar(radius: 42, child: Icon(Icons.person_rounded, size: 36)),
                      const SizedBox(height: 12),
                      Text(_user?['name'] ?? 'Guest User', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(_user?['email'] ?? '-', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54)),
                      const SizedBox(height: 16),
                      ListTile(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        tileColor: Colors.white.withOpacity(0.55),
                        leading: const Icon(Icons.fingerprint_rounded),
                        title: const Text('Biometric Login'),
                        subtitle: Text(_canUseBio ? 'Perangkat mendukung autentikasi biometrik' : 'Biometrik belum tersedia'),
                        trailing: Icon(_canUseBio ? Icons.check_circle_rounded : Icons.cancel_rounded),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Text('Favorit Saya', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                if (favoriteDestinations.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.65), borderRadius: BorderRadius.circular(24)),
                    child: const Text('Belum ada destinasi favorit. Tambahkan dari halaman Explore.'),
                  )
                else
                  ...favoriteDestinations.map(
                    (item) => Card(
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(item.imageUrl, width: 56, height: 56, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(width: 56, height: 56, color: Colors.black12)),
                        ),
                        title: Text(item.name),
                        subtitle: Text(item.category),
                        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DestinationDetailScreen(destination: item))),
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
