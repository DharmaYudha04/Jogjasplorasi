import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/navigation/app_page_route.dart';
import '../../core/services/auth_service.dart';
import '../auth/screens/login_screen.dart';
import '../explore/screens/explore_screen.dart';
import '../feedback/screens/feedback_screen.dart';
import '../home/screens/home_screen.dart';
import '../profile/screens/profile_screen.dart';
import '../../shared/components/floating_bottom_nav.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _index = 0;

  final _screens = const [
    HomeScreen(),
    ExploreScreen(),
    ProfileScreen(),
    FeedbackScreen(),
    SizedBox.shrink(),
  ];

  Future<void> _logout() async {
    await AuthService.instance.logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      AppPageRoute(page: const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: KeyedSubtree(
          key: ValueKey(_index),
          child: IndexedStack(index: _index, children: _screens),
        ),
      ),
      bottomNavigationBar: FloatingBottomNav(
        currentIndex: _index,
        onTap: (value) async {
          if (value == 4) {
            final ok =
                    await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Logout'),
                        content: const Text('Apakah Anda yakin ingin keluar?'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
                          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Keluar')),
                        ],
                      ),
                    ) ??
                false;
            if (ok) await _logout();
            return;
          }
          setState(() => _index = value);
        },
        items: const [
          FloatingBottomNavItem(icon: CupertinoIcons.house, activeIcon: CupertinoIcons.house_fill, label: 'Home'),
          FloatingBottomNavItem(icon: CupertinoIcons.compass, activeIcon: CupertinoIcons.compass_fill, label: 'Explore'),
          FloatingBottomNavItem(icon: CupertinoIcons.person, activeIcon: CupertinoIcons.person_fill, label: 'Profile'),
          FloatingBottomNavItem(icon: CupertinoIcons.chat_bubble, activeIcon: CupertinoIcons.chat_bubble_fill, label: 'Saran'),
          FloatingBottomNavItem(icon: CupertinoIcons.square_arrow_right, activeIcon: CupertinoIcons.square_arrow_right_fill, label: 'Logout'),
        ],
      ),
    );
  }
}
