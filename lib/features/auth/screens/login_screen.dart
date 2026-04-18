import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/navigation/app_page_route.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/services/biometric_service.dart';
import '../../../core/utils/responsive.dart';
import '../../../widgets/animated_pressable.dart';
import '../../../widgets/batik_background.dart';
import '../../../widgets/glass_container.dart';
import '../../main_nav/main_navigation_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _goHome() async {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(AppPageRoute(page: const MainNavigationScreen()));
  }

  Future<void> _login() async {
    setState(() => _loading = true);
    final success = await AuthService.instance.login(
      email: _emailController.text,
      password: _passwordController.text,
    );
    setState(() => _loading = false);
    if (!mounted) return;
    if (success) {
      await _goHome();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Email atau password salah.')));
    }
  }

  Future<void> _biometricLogin() async {
    final ok = await BiometricService.instance.authenticate();
    if (!mounted || !ok) return;
    final user = await AuthService.instance.currentUser();
    if (user != null && mounted) {
      await _goHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = Responsive.isTablet(context);
    final slide = Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    return Scaffold(
      body: BatikBackground(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFFF8EE), Color(0xFFF3E3BF), Color(0xFFE6D1BD)],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: isTablet ? 980 : 460),
                child: Padding(
                  padding: EdgeInsets.all(Responsive.horizontalPadding(context)),
                  child: SlideTransition(
                    position: slide,
                    child: FadeTransition(
                      opacity: _controller,
                      child: Flex(
                        direction: isTablet ? Axis.horizontal : Axis.vertical,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: isTablet ? 18 : 0, bottom: isTablet ? 0 : 18),
                              child: _BrandPanel(isTablet: isTablet),
                            ),
                          ),
                          Expanded(
                            child: GlassContainer(
                              borderRadius: 34,
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Masuk ke ${AppStrings.appName}', style: Theme.of(context).textTheme.headlineSmall),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Temukan tempat hari ini, kuliner pilihan, dan cerita budaya Jogja dalam satu aplikasi.',
                                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
                                  ),
                                  const SizedBox(height: 24),
                                  TextField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email', hintText: 'nama@email.com')),
                                  const SizedBox(height: 12),
                                  TextField(controller: _passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'Password', hintText: 'Masukkan password')),
                                  const SizedBox(height: 18),
                                  SizedBox(
                                    width: double.infinity,
                                    child: FilledButton(
                                      onPressed: _loading ? null : _login,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 16),
                                        child: _loading
                                            ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                                            : const Text('Login Manual'),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: OutlinedButton.icon(
                                          onPressed: _biometricLogin,
                                          icon: const Icon(Icons.fingerprint_rounded),
                                          label: const Padding(
                                            padding: EdgeInsets.symmetric(vertical: 14),
                                            child: Text('Biometrik'),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: OutlinedButton.icon(
                                          onPressed: () {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(content: Text('Google Sign-In disiapkan sebagai pengembangan tahap lanjut.')),
                                            );
                                          },
                                          icon: const Icon(Icons.account_circle_outlined),
                                          label: const Padding(
                                            padding: EdgeInsets.symmetric(vertical: 14),
                                            child: Text('Google'),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Container(
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.45),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: Colors.white.withOpacity(0.35)),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.info_outline_rounded, color: AppColors.batikBrown),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            'Login manual tetap menjadi jalur utama agar aman terhadap requirement tugas akhir.',
                                            style: Theme.of(context).textTheme.bodySmall,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Center(
                                    child: TextButton(
                                      onPressed: () => Navigator.of(context).push(AppPageRoute(page: const RegisterScreen())),
                                      child: const Text('Belum punya akun? Register'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandPanel extends StatelessWidget {
  const _BrandPanel({required this.isTablet});

  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return AnimatedPressable(
      borderRadius: 34,
      onDoubleTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sugeng rawuh! Siap eksplor Jogja hari ini?')),
        );
      },
      child: GlassContainer(
        borderRadius: 34,
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 74,
              height: 74,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.goldSoft, AppColors.gold]),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(Icons.travel_explore_rounded, color: Colors.white, size: 38),
            ),
            const SizedBox(height: 18),
            Text(AppStrings.appName, style: Theme.of(context).textTheme.headlineMedium?.copyWith(height: 1.05)),
            const SizedBox(height: 10),
            Text(
              AppStrings.appTagline,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                _Pill(label: 'Tour Guide Pintar'),
                _Pill(label: 'Fun Fact Budaya'),
                _Pill(label: 'LBS & AI'),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              height: isTablet ? 210 : 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1628583254094-5f8abcc4440d?auto=format&fit=crop&w=1200&q=80'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black.withOpacity(0.32), Colors.transparent],
                  ),
                ),
                padding: const EdgeInsets.all(18),
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Jelajahi Malioboro, Keraton, kuliner lokal, dan hidden gems dengan pengalaman yang hangat dan modern.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.48),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
    );
  }
}
