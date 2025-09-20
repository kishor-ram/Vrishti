import 'package:digiofficer/Navbar/navcontent/camerapage.dart';
import 'package:digiofficer/Navbar/navcontent/profilepage.dart';
import 'package:digiofficer/Navbar/navcontent/querypage.dart';
import 'package:digiofficer/Navbar/navcontent/home.dart';
import 'package:flutter/material.dart';
import 'package:water_drop_nav_bar/water_drop_nav_bar.dart';

class KrishiColors {
  static const Color primaryGreen = Color(0xFF4CAF50);
  static const Color darkGreen = Color(0xFF2E7D32);
  static const Color lightGreen = Color(0xFF81C784);
  static const Color accentOrange = Color(0xFFFF8C00);
  static const Color earthBrown = Color(0xFF8D6E63);
  static const Color skyBlue = Color(0xFF87CEEB);
  static const Color whiteSmoke = Color(0xFFF5F5F5);
  static const Color darkText = Color(0xFF2E2E2E);
  static const Color lightText = Color(0xFF757575);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE57373);
}

class NavigationWrapper extends StatefulWidget {
  const NavigationWrapper({super.key});

  @override
  State<NavigationWrapper> createState() => _NavigationWrapperState();
}

class _NavigationWrapperState extends State<NavigationWrapper> {
  int selectedIndex = 0;
  late PageController pageController;

  final List<Widget> pages = [
    HomePage(),
    AIQueryPage(),
    DiseaseDetectionPage(),
    FarmerProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: selectedIndex);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: pages,
      ),
      bottomNavigationBar: WaterDropNavBar(
        bottomPadding: 25,
        backgroundColor: Colors.white,
        waterDropColor: KrishiColors.primaryGreen,
        inactiveIconColor: KrishiColors.lightText,
        iconSize: 30,
        onItemSelected: _onItemTapped,
        selectedIndex: selectedIndex,
        barItems: [
          BarItem(
            filledIcon: Icons.home,
            outlinedIcon: Icons.home_outlined,
          ),
          BarItem(
            filledIcon: Icons.psychology,
            outlinedIcon: Icons.psychology_outlined,
          ),
          BarItem(
            filledIcon: Icons.camera_alt,
            outlinedIcon: Icons.camera_alt_outlined,
          ),
          BarItem(
            filledIcon: Icons.person,
            outlinedIcon: Icons.person_outlined,
          ),
        ],
      ),
    );
  }
}
