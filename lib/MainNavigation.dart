import 'package:rofouf/_FavoriteState.dart';
import 'package:rofouf/homepage.dart';
import 'package:rofouf/Profile.dart';
import 'package:flutter/material.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = const [HomePage(), Favorite(), Profile()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) =>
              setState(() => _currentIndex = index),
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFF1E2B37).withValues(alpha: 0.1),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: Color(0xFF7A7A7A)),
              selectedIcon: Icon(Icons.home_rounded, color: Color(0xFF1E2B37)),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.favorite_border_rounded,
                color: Color(0xFF7A7A7A),
              ),
              selectedIcon: Icon(
                Icons.favorite_rounded,
                color: Color(0xFFC25934),
              ),
              label: 'المفضلة',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.person_outline_rounded,
                color: Color(0xFF7A7A7A),
              ),
              selectedIcon: Icon(
                Icons.person_rounded,
                color: Color(0xFF1E2B37),
              ),
              label: 'حسابي',
            ),
          ],
        ),
      ),
    );
  }
}