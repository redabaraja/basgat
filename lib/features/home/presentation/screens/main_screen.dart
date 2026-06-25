import 'package:basgat/features/consultation/presentation/screens/consultations_screen.dart';
import 'package:basgat/features/home/presentation/screens/courses.dart';
import 'package:basgat/features/profile/presentation/screens/profile_screen.dart';
import '../../../../features/home/presentation/screens/favorites_screen.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ConsultationsScreen(),
    const Courses(), // Placeholder
    const FavoritesScreen(), // Was ProgressDashboardScreen()
    const ProfileScreen(), // Placeholder
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppTheme.primaryColor,
          unselectedItemColor: AppTheme.textSecondary,
          selectedLabelStyle: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
          unselectedLabelStyle: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.normal,
            fontSize: 12,
          ),
          elevation: 0,
          items: [
            _buildNavItem(0, 'bar1.png', AppStrings.home),
            _buildNavItem(1, 'bar2.png', AppStrings.consultations),
            _buildNavItem(2, 'bar3.png', AppStrings.courses),
            _buildNavItem(3, 'bar4.png', 'المفضلة'),
            _buildNavItem(4, 'bar5.png', AppStrings.profile),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(
    int index,
    String assetName,
    String label,
  ) {
    return BottomNavigationBarItem(
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top Line Indicator
          Container(
            width: 24, // Width of the line
            height: 4,
            decoration: BoxDecoration(
              color: Colors.transparent, // Always transparent in 'icon' slot?
              // Wait, 'activeIcon' is used for selected state.
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 6), // Spacing
          Image.asset(
            'assets/images/$assetName',
            width: 24,
            height: 24,
            color: AppTheme.textSecondary,
          ),
        ],
      ),
      activeIcon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top Line Indicator (Green)
          Container(
            width: 24,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 6), // Spacing
          Image.asset(
            'assets/images/$assetName',
            width: 24,
            height: 24,
            color: AppTheme.primaryColor,
          ),
        ],
      ),
      label: label,
    );
  }
}
