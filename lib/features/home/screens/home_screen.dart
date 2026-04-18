import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../../core/navigation/app_page_route.dart';
import '../../../core/services/api_service.dart';
import '../../../core/services/location_service.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/mock/destinations.dart';
import '../../../data/models/destination.dart';
import '../../../widgets/animated_pressable.dart';
import '../../../widgets/batik_background.dart';
import '../../../widgets/section_header.dart';
import '../../ai/screens/ai_assistant_screen.dart';
import '../../converters/screens/currency_converter_screen.dart';
import '../../converters/screens/time_converter_screen.dart';
import '../../game/screens/quiz_screen.dart';
import '../../notifications/screens/notifications_demo_screen.dart';
import '../../sensor/screens/sensor_lab_screen.dart';
import '../widgets/destination_card.dart';
import '../widgets/fun_fact_card.dart';
import '../../explore/screens/destination_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Position? _position;
  String _locationLabel = 'Yogyakarta';
  Map<String, dynamic> _weather = const {'temperature_2m': 28, 'weather_code': 1};
  StreamSubscription? _shakeSub;
  DateTime _lastShake = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void initState() {
    super.initState();
    _load();
    _listenShake();
  }

  Future<void> _load() async {
    final position = await LocationService.instance.getCurrentPosition();
    final locationLabel = await LocationService.instance.getLocationLabel(position);
    final weather = await ApiService.instance.getJogjaWeather();
    if (!mounted) return;
    setState(() {
      _position = position;
      _locationLabel = locationLabel;
      _weather = weather;
    });
  }

  void _listenShake() {
    _shakeSub = accelerometerEventStream().listen((event) {
      final magnitude = event.x.abs() + event.y.abs() + event.z.abs();
      final now = DateTime.now();
      if (magnitude > 30 && now.difference(_lastShake).inSeconds > 2) {
        _lastShake = now;
        final randomDestination = (mockDestinations.toList()..shuffle()).first;
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Surprise Me: coba kunjungi ${randomDestination.name} hari ini!')),
        );
      }
    });
  }

  @override
  void dispose() {
    _shakeSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.horizontalPadding(context);
    final featured = mockDestinations.take(4).toList();
    final culinary = mockDestinations.where((e) => e.category == 'Kuliner').toList();

    return Scaffold(
      body: BatikBackground(
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: _load,
            child: ListView(
              padding: EdgeInsets.fromLTRB(padding, 12, padding, 32),
              children: [
                _heroHeader(context),
                const SizedBox(height: 22),
                const FunFactCard(text: 'Tugu Jogja pernah dikenal dengan nama Golong-Gilig yang melambangkan persatuan rakyat dan raja.'),
                const SizedBox(height: 22),
                const SectionHeader(title: 'Quick Actions', subtitle: 'Fitur pendukung requirement utama tugas akhir'),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _quickButton(context, Icons.currency_exchange_rounded, 'Konversi Uang', const CurrencyConverterScreen()),
                    _quickButton(context, Icons.schedule_rounded, 'Konversi Waktu', const TimeConverterScreen()),
                    _quickButton(context, Icons.auto_awesome_rounded, 'AI Assistant', const AiAssistantScreen()),
                    _quickButton(context, Icons.quiz_rounded, 'Mini Game', const QuizScreen()),
                    _quickButton(context, Icons.notifications_active_rounded, 'Notifikasi', const NotificationsDemoScreen()),
                    _quickButton(context, Icons.sensors_rounded, 'Sensor Lab', const SensorLabScreen()),
                  ],
                ),
                const SizedBox(height: 22),
                const SectionHeader(title: 'Saran Hari Ini', subtitle: 'Rekomendasi tempat berdasarkan mood wisata kamu'),
                const SizedBox(height: 12),
                SizedBox(
                  height: 262,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: featured.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, index) {
                      final item = featured[index];
                      return DestinationCard(
                        destination: item,
                        onTap: () => Navigator.of(context).push(AppPageRoute(page: DestinationDetailScreen(destination: item))),
                        onDoubleTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${item.name} ditandai sebagai destinasi menarik.')),
                          );
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 22),
                const SectionHeader(title: 'Kulineran Hari Ini', subtitle: 'Pilihan khas Jogja buat ngemil atau makan besar'),
                const SizedBox(height: 12),
                ...culinary.map((item) => _listTile(context, item)),
                const SizedBox(height: 12),
                _sensorInfoCard(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _heroHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFD9A94D), Color(0xFFC78A36), Color(0xFF8E5A37)],
        ),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1617098474202-0d0d7f58f5ff?auto=format&fit=crop&w=1600&q=80'),
          fit: BoxFit.cover,
          opacity: 0.17,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Sugeng rawuh 👋', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white)),
                    const SizedBox(height: 6),
                    Text(
                      'Sekarang kamu berada di $_locationLabel',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white.withOpacity(0.92)),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.22), borderRadius: BorderRadius.circular(18)),
                child: Row(
                  children: [
                    const Icon(Icons.wb_sunny_outlined, color: Colors.white),
                    const SizedBox(width: 8),
                    Text('${_weather['temperature_2m']}°C', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            'Hari ini mau ke mana?',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white, height: 1.05),
          ),
          const SizedBox(height: 8),
          Text(
            'Temukan destinasi, kuliner, dan fun fact budaya Jogja yang paling dekat dengan suasana kamu hari ini.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white.withOpacity(0.9)),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _heroChip(Icons.explore_rounded, 'Explore Jogja'),
              _heroChip(Icons.restaurant_rounded, 'Kuliner Hari Ini'),
              _heroChip(Icons.lightbulb_outline_rounded, 'Fun Fact'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _heroChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.16), borderRadius: BorderRadius.circular(999)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, color: Colors.white, size: 18), const SizedBox(width: 8), Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600))]),
    );
  }

  Widget _quickButton(BuildContext context, IconData icon, String label, Widget screen) {
    return AnimatedPressable(
      borderRadius: 20,
      onTap: () => Navigator.of(context).push(AppPageRoute(page: screen)),
      onLongPress: () {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Membuka $label')));
      },
      child: Container(
        width: Responsive.isTablet(context) ? 170 : 150,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.64), borderRadius: BorderRadius.circular(20)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _listTile(BuildContext context, Destination item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AnimatedPressable(
        borderRadius: 24,
        onTap: () => Navigator.of(context).push(AppPageRoute(page: DestinationDetailScreen(destination: item))),
        onDoubleTap: () {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Fun fact ${item.name}: ${item.funFact}')));
        },
        child: Card(
          child: ListTile(
            contentPadding: const EdgeInsets.all(10),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(item.imageUrl, width: 64, height: 64, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(width: 64, height: 64, color: Colors.black12)),
            ),
            title: Text(item.name),
            subtitle: Text(item.funFact, maxLines: 2, overflow: TextOverflow.ellipsis),
            trailing: const Icon(Icons.chevron_right_rounded),
          ),
        ),
      ),
    );
  }

  Widget _sensorInfoCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.65),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sensor Experience', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text('• Shake ponsel untuk rekomendasi destinasi acak\n• Gunakan gyroscope/accelerometer untuk pengembangan explore mode dan deteksi gerak wisatawan'),
        ],
      ),
    );
  }
}
