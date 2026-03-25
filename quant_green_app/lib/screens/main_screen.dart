import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:quant_green_app/screens/activity.dart';
import 'package:quant_green_app/screens/add_transaction.dart';
import 'package:quant_green_app/screens/dashboard.dart';
import 'package:quant_green_app/screens/forecast.dart';
import 'package:quant_green_app/screens/profile.dart';
import 'package:quant_green_app/theme/app_theme.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 2;

  final List pages = [
    const ActivityScreen(),
    const ForecastScreen(),
    const DashboardScreen(),
    const AddTransactionScreen(),
    const ProfileScreen(),
  ];

  void onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_selectedIndex],

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withOpacity(0.04),
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: GNav(
              rippleColor: Colors.grey[300]!,
              hoverColor: Colors.grey[100]!,
              haptic: true,
              tabBorderRadius: 16,
              curve: Curves.easeOutExpo,
              gap: 4,
              duration: Duration(milliseconds: 400),
              color: Colors.grey[600]!,
              activeColor: AppTheme.primaryGreen,
              iconSize: 20,

              tabBackgroundColor: AppTheme.primaryGreen.withOpacity(0.01),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),

              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              tabs: [
                GButton(icon: FontAwesomeIcons.listUl, text: "Activity"),
                GButton(icon: FontAwesomeIcons.chartLine, text: "Forecast"),
                GButton(icon: FontAwesomeIcons.house, text: "Home"),
                GButton(icon: FontAwesomeIcons.plus, text: "Add"),
                GButton(icon: FontAwesomeIcons.user, text: "Profile"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
