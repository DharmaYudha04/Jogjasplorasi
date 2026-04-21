import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../../core/navigation/app_page_route.dart';
import '../../../core/services/api_service.dart';
import '../../../core/services/location_service.dart';
import '../../../core/theme/app_design_system.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/mock/destinations.dart';
import '../../../data/models/destination.dart';
import '../../../shared/components/glass_container.dart';
import '../../../shared/components/premium_button.dart';
import '../../../widgets/animated_pressable.dart';
import '../../ai/screens/ai_assistant_screen.dart';
import '../../converters/screens/currency_converter_screen.dart';
import '../../converters/screens/time_converter_screen.dart';
import '../../explore/screens/destination_detail_screen.dart';
import '../../game/screens/quiz_screen.dart';
import '../../notifications/screens/notifications_demo_screen.dart';
import '../../sensor/screens/sensor_lab_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
    final padding = Responsive.horizontalPadding(context) + 2;
    final spotlight = mockDestinations.first;
    final featured = mockDestinations.take(5).toList();
    final categories = ['Semua', ...{for (final item in mockDestinations) item.category}];
    final actions = _quickActions;

    return Scaffold(
      backgroundColor: _palette(context).background,
      body: DecoratedBox(
        decoration: BoxDecoration(gradient: _palette(context).backgroundGradient),
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: _load,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(padding, 24, padding, 132),
                  sliver: SliverList.list(
                    children: [
                      _buildTopArea(context),
                      const SizedBox(height: 18),
                      _buildHeroCluster(context, spotlight),
                      const SizedBox(height: 30),
                      _buildCategoryScroll(context, categories),
                      const SizedBox(height: 40),
                      _buildSectionHeader(context, 'Rekomendasi untukmu'),
                      const SizedBox(height: 16),
                      _buildDestinationRail(context, featured),
                      const SizedBox(height: 42),
                      _buildSectionHeader(context, 'Quick access'),
                      const SizedBox(height: 16),
                      _buildQuickActions(context, actions),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<_QuickAction> get _quickActions => const [
        _QuickAction(icon: CupertinoIcons.money_dollar_circle, label: 'Uang', screen: CurrencyConverterScreen()),
        _QuickAction(icon: CupertinoIcons.time, label: 'Waktu', screen: TimeConverterScreen()),
        _QuickAction(icon: CupertinoIcons.sparkles, label: 'AI', screen: AiAssistantScreen()),
        _QuickAction(icon: CupertinoIcons.game_controller, label: 'Kuis', screen: QuizScreen()),
        _QuickAction(icon: CupertinoIcons.bell, label: 'Notif', screen: NotificationsDemoScreen()),
        _QuickAction(icon: CupertinoIcons.waveform_path_ecg, label: 'Sensor', screen: SensorLabScreen()),
      ];

  _HomePalette _palette(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark
        ? const _HomePalette(
            background: Color(0xFF0F1115),
            surface: Color(0xFF1A1D24),
            accent: Color(0xFF6C8CFF),
            text: Color(0xFFEAEAF0),
            subtext: Color(0xFFA6ACBA),
            backgroundGradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF171B24), Color(0xFF12151B), Color(0xFF0F1115)],
              stops: [0, 0.22, 1],
            ),
          )
        : const _HomePalette(
            background: Color(0xFFF5F7FB),
            surface: Color(0xFFFFFFFF),
            accent: Color(0xFF0A84FF),
            text: Color(0xFF1C1F26),
            subtext: Color(0xFF6F7683),
            backgroundGradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF9FBFF), Color(0xFFF3F6FB), Color(0xFFF5F7FB)],
              stops: [0, 0.28, 1],
            ),
          );
  }

  Widget _buildTopArea(BuildContext context) {
    final palette = _palette(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sugeng rawuh',
          style: _sf(
            Theme.of(context).textTheme.bodyMedium,
            color: palette.subtext,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Discover Jogja softly.',
          style: _sf(
            Theme.of(context).textTheme.displayMedium,
            color: palette.text,
            fontSize: 34,
            height: 0.98,
            letterSpacing: -1.0,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: 300,
          child: Text(
            'Rencana perjalanan, kuliner, dan tempat ikonik Jogja dalam satu tampilan yang ringan dan tenang.',
            style: _sf(
              Theme.of(context).textTheme.bodyMedium,
              color: palette.subtext,
              fontSize: 13.5,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroCluster(BuildContext context, Destination spotlight) {
    final palette = _palette(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 18),
          child: _buildHeroCard(context, spotlight),
        ),
        Positioned(
          left: 14,
          right: 14,
          top: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _MetaPill(icon: CupertinoIcons.location_solid, label: _locationLabel, palette: palette),
              _MetaPill(icon: _weatherIcon(), label: _temperatureLabel(), palette: palette),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeroCard(BuildContext context, Destination destination) {
    final palette = _palette(context);
    return AnimatedPressable(
      borderRadius: 30,
      onTap: () => _openScreen(context, DestinationDetailScreen(destination: destination)),
      child: SizedBox(
        height: Responsive.isTablet(context) ? 336 : 292,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                destination.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: palette.surface),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.03),
                      Colors.black.withValues(alpha: 0.10),
                      Colors.black.withValues(alpha: 0.36),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 16,
                right: 16,
                child: _WeatherPill(icon: _weatherIcon(), label: _temperatureLabel()),
              ),
              Positioned(
                left: 22,
                right: 22,
                bottom: 22,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      destination.name,
                      style: _sf(
                        Theme.of(context).textTheme.displaySmall,
                        color: Colors.white,
                        fontSize: 32,
                        height: 1.0,
                        letterSpacing: -0.9,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 270),
                      child: Text(
                        destination.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: _sf(
                          Theme.of(context).textTheme.bodyMedium,
                          color: Colors.white.withValues(alpha: 0.82),
                          fontSize: 13.5,
                          height: 1.42,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: 150,
                      child: PremiumPrimaryButton(
                        label: 'Open Detail',
                        expanded: false,
                        onPressed: () => _openScreen(context, DestinationDetailScreen(destination: destination)),
                      ),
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

  Widget _buildCategoryScroll(BuildContext context, List<String> categories) {
    final palette = _palette(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, index) {
          final selected = index == 0;
          return AnimatedContainer(
            duration: AppDurations.fast,
            curve: AppCurves.smooth,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
            decoration: BoxDecoration(
              color: selected ? palette.accent : palette.surface.withValues(alpha: isDark ? 0.78 : 0.94),
              borderRadius: BorderRadius.circular(AppRadius.pill),
              border: Border.all(
                color: selected ? palette.accent : palette.text.withValues(alpha: isDark ? 0.08 : 0.045),
                width: 0.8,
              ),
            ),
            child: Text(
              categories[index],
              style: _sf(
                Theme.of(context).textTheme.bodySmall,
                color: selected ? Colors.white : palette.subtext,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final palette = _palette(context);
    return Text(
      title,
      style: _sf(
        Theme.of(context).textTheme.headlineSmall,
        color: palette.text,
        fontSize: 20,
        letterSpacing: -0.25,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildDestinationRail(BuildContext context, List<Destination> items) {
    final palette = _palette(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: 234,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (_, index) {
          final item = items[index];
          return AnimatedPressable(
            borderRadius: 24,
            onTap: () => _openScreen(context, DestinationDetailScreen(destination: item)),
            child: Container(
              width: Responsive.isTablet(context) ? 240 : 214,
              decoration: BoxDecoration(
                color: palette.surface.withValues(alpha: isDark ? 0.92 : 0.98),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: palette.text.withValues(alpha: isDark ? 0.08 : 0.04)),
                boxShadow: isDark ? const [] : AppShadows.cardSoft,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                    child: Image.network(
                      item.imageUrl,
                      height: 136,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(height: 136, color: palette.background),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                    child: Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _sf(
                        Theme.of(context).textTheme.titleLarge,
                        color: palette.text,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 6, 14, 0),
                    child: Text(
                      item.locationLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _sf(
                        Theme.of(context).textTheme.bodySmall,
                        color: palette.subtext,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
                    child: Text(
                      item.category,
                      style: _sf(
                        Theme.of(context).textTheme.bodySmall,
                        color: palette.accent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, List<_QuickAction> actions) {
    final palette = _palette(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: 98,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: actions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 22),
        itemBuilder: (_, index) {
          final action = actions[index];
          return AnimatedPressable(
            borderRadius: AppRadius.pill,
            onTap: () => _openScreen(context, action.screen),
            child: SizedBox(
              width: 72,
              child: Column(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: palette.surface.withValues(alpha: isDark ? 0.82 : 0.98),
                      shape: BoxShape.circle,
                      border: Border.all(color: palette.text.withValues(alpha: isDark ? 0.08 : 0.04)),
                      boxShadow: isDark ? const [] : AppShadows.cardSoft,
                    ),
                    child: Icon(action.icon, color: palette.accent, size: 21),
                  ),
                  const SizedBox(height: 9),
                  Text(
                    action.label,
                    textAlign: TextAlign.center,
                    style: _sf(
                      Theme.of(context).textTheme.bodySmall,
                      color: palette.subtext,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openScreen(BuildContext context, Widget screen) {
    Navigator.of(context).push(AppPageRoute(page: screen));
  }

  String _temperatureLabel() {
    final raw = _weather['temperature_2m'];
    if (raw is num) return '${raw.round()}°C';
    return '28°C';
  }

  IconData _weatherIcon() {
    final code = _weather['weather_code'];
    if (code is! num) return CupertinoIcons.cloud_sun_fill;
    final value = code.toInt();
    if (value == 0) return CupertinoIcons.sun_max_fill;
    if (value <= 3) return CupertinoIcons.cloud_sun_fill;
    if (value <= 48) return CupertinoIcons.cloud_fog_fill;
    if (value <= 82) return CupertinoIcons.cloud_rain_fill;
    return CupertinoIcons.cloud_bolt_rain_fill;
  }

  TextStyle _sf(
    TextStyle? base, {
    double? fontSize,
    double? height,
    double? letterSpacing,
    FontWeight? fontWeight,
    Color? color,
  }) {
    return (base ?? const TextStyle()).copyWith(
      fontFamily: AppTextStyles.platformFontFamily,
      fontFamilyFallback: AppTextStyles.fontFamilyFallback,
      fontSize: fontSize,
      height: height,
      letterSpacing: letterSpacing,
      fontWeight: fontWeight,
      color: color,
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({
    required this.icon,
    required this.label,
    required this.palette,
  });

  final IconData icon;
  final String label;
  final _HomePalette palette;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GlassContainer(
      useBackdrop: false,
      blurX: 0,
      blurY: 0,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      borderRadius: AppRadius.pill,
      fillColor: palette.surface.withValues(alpha: isDark ? 0.82 : 0.90),
      border: Border.all(color: palette.text.withValues(alpha: isDark ? 0.08 : 0.04)),
      shadows: isDark ? const [] : AppShadows.cardSoft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: palette.accent),
          const SizedBox(width: 7),
          Text(
            label,
            style: TextStyle(
              fontFamily: AppTextStyles.platformFontFamily,
              fontFamilyFallback: AppTextStyles.fontFamilyFallback,
              color: palette.text,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _WeatherPill extends StatelessWidget {
  const _WeatherPill({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      blurX: 12,
      blurY: 12,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      borderRadius: AppRadius.pill,
      fillColor: Colors.white.withValues(alpha: 0.14),
      border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      shadows: const [],
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontFamily: AppTextStyles.platformFontFamily,
              fontFamilyFallback: AppTextStyles.fontFamilyFallback,
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _HomePalette {
  const _HomePalette({
    required this.background,
    required this.surface,
    required this.accent,
    required this.text,
    required this.subtext,
    required this.backgroundGradient,
  });

  final Color background;
  final Color surface;
  final Color accent;
  final Color text;
  final Color subtext;
  final Gradient backgroundGradient;
}

class _QuickAction {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.screen,
  });

  final IconData icon;
  final String label;
  final Widget screen;
}
