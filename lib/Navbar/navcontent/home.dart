import 'package:digiofficer/Navbar/navcontent/camerapage.dart';
import 'package:digiofficer/Navbar/navcontent/querypage.dart';
import 'package:digiofficer/Auth/login.dart';
import 'package:digiofficer/features/expert_connect.dart';
import 'package:digiofficer/features/govt_scheme/govtschemes.dart';
import 'package:digiofficer/features/marketprices.dart';
import 'package:digiofficer/features/weatherpage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late AnimationController _staggerController;
  late List<Animation<double>> _itemAnimations;
  late List<Animation<Offset>> _slideAnimations;

  final String userName = "Kishor";

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _staggerController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _itemAnimations = List.generate(6, (index) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(
            index * 0.1,
            0.6 + (index * 0.1),
            curve: Curves.easeOutBack,
          ),
        ),
      );
    });

    _slideAnimations = List.generate(6, (index) {
      return Tween<Offset>(
        begin: const Offset(0, 0.3),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(
            index * 0.1,
            0.6 + (index * 0.1),
            curve: Curves.easeOutBack,
          ),
        ),
      );
    });

    _staggerController.forward();
  }

  @override
  void dispose() {
    _staggerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;
    final padding = isTablet ? 24.0 : 16.0;

    return Scaffold(
      backgroundColor: KrishiColors.whiteSmoke,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCleanHeader(isTablet),
              const SizedBox(height: 24),
                  AnimatedBuilder(
                animation: _itemAnimations[0],
                builder: (context, child) {
                  return SlideTransition(
                    position: _slideAnimations[0],
                    child: FadeTransition(
                      opacity: _itemAnimations[0],
                      child: _buildWeatherWidget(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              
              AnimatedBuilder(
                animation: _itemAnimations[1],
                builder: (context, child) {
                  return SlideTransition(
                    position: _slideAnimations[1],
                    child: FadeTransition(
                      opacity: _itemAnimations[1],
                      child: _buildQuickActions(isTablet),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              AnimatedBuilder(
                animation: _itemAnimations[2],
                builder: (context, child) {
                  return SlideTransition(
                    position: _slideAnimations[2],
                    child: FadeTransition(
                      opacity: _itemAnimations[2],
                      child: _buildFeaturesSection(isTablet),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              AnimatedBuilder(
                animation: _itemAnimations[3],
                builder: (context, child) {
                  return SlideTransition(
                    position: _slideAnimations[3],
                    child: FadeTransition(
                      opacity: _itemAnimations[3],
                      child: _buildRecentActivity(),
                    ),
                  );
                },
              ),
              
              const SizedBox(height: 100), 
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCleanHeader(bool isTablet) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back,',
                  style: TextStyle(
                    fontSize: isTablet ? 18 : 16,
                    color: KrishiColors.lightText,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  userName,
                  style: TextStyle(
                    fontSize: isTablet ? 28 : 24,
                    color: KrishiColors.darkText,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your Digital Krishi Officer is ready 🌾',
                  style: TextStyle(
                    fontSize: isTablet ? 16 : 14,
                    color: KrishiColors.lightText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
                    Container(
            margin: const EdgeInsets.only(left: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              onPressed: () {
                _showNotifications(context);
              },
              icon: Stack(
                children: [
                  Icon(
                    Icons.notifications_outlined,
                    color: KrishiColors.darkText,
                    size: isTablet ? 28 : 24,
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: KrishiColors.accentOrange,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(bool isTablet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: isTablet ? 20 : 18,
            fontWeight: FontWeight.bold,
            color: KrishiColors.darkText,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                'Voice Query',
                Icons.mic_rounded,
                KrishiColors.accentOrange,
                'Ask in Malayalam',
                () {
                  Get.to(() => const AIQueryPage());
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionCard(
                'Scan Disease',
                Icons.camera_alt_rounded,
                KrishiColors.skyBlue,
                'Photo Analysis',
                () {
                  Get.to(() => const DiseaseDetectionPage());
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(String title, IconData icon, Color color, String subtitle, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: KrishiColors.darkText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: KrishiColors.lightText,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturesSection(bool isTablet) {
    final features = [
  FeatureItem(
    'AI Advisory',
    Icons.psychology_rounded,
    'Get instant farming advice',
    KrishiColors.primaryGreen,
    () => Get.to(() => const AIQueryPage()), 
  ),
  FeatureItem(
    'Disease Detection',
    Icons.bug_report_rounded,
    'Upload crop photos',
    KrishiColors.error,
    () => Get.to(() => const DiseaseDetectionPage()),
  ),
  FeatureItem(
    'Weather Forecast',
    Icons.wb_sunny_rounded,
    'Real-time updates',
    KrishiColors.skyBlue,
    () => Get.to(() => const WeatherForecastPage()),
  ),
  FeatureItem(
    'Market Prices',
    Icons.trending_up_rounded,
    'Live market rates',
    KrishiColors.accentOrange,
    () =>Get.to(() => const MarketPricesPage(),),
  ),
  FeatureItem(
    'Govt Schemes',
    Icons.account_balance_rounded,
    'Agricultural subsidies',
    KrishiColors.earthBrown,
    () => Get.to(() => const GovtSchemesPage()),
  ),
  FeatureItem(
    'Expert Connect',
    Icons.support_agent_rounded,
    'Connect with officers',
    KrishiColors.darkGreen,
    () => Get.to(() => const ExpertConnectPage()),
  ),
];


    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Smart Features',
          style: TextStyle(
            fontSize: isTablet ? 20 : 18,
            fontWeight: FontWeight.bold,
            color: KrishiColors.darkText,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isTablet ? 3 : 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.0,
          ),
          itemCount: features.length,
          itemBuilder: (context, index) {
            return _buildFeatureCard(features[index]);
          },
        ),
      ],
    );
  }

 Widget _buildFeatureCard(FeatureItem feature) {
  return GestureDetector(
    onTap: feature.onTap,
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: feature.color.withOpacity(0.1), width: 1),
        boxShadow: [
          BoxShadow(
            color: feature.color.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: feature.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(feature.icon, color: feature.color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            feature.title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: KrishiColors.darkText,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            feature.subtitle,
            style: const TextStyle(
              fontSize: 10,
              color: KrishiColors.lightText,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ),
  );
}

  Widget _buildRecentActivity() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Activity',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: KrishiColors.darkText,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // View all activities
                },
                child: const Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 12,
                    color: KrishiColors.primaryGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildActivityItem('Disease detected in tomato crop', '2 hours ago', Icons.bug_report_rounded, KrishiColors.error),
          _buildActivityItem('Weather alert for heavy rain', '5 hours ago', Icons.wb_cloudy_rounded, KrishiColors.skyBlue),
          _buildActivityItem('New subsidy scheme available', '1 day ago', Icons.account_balance_rounded, KrishiColors.accentOrange),
        ],
      ),
    );
  }

  Widget _buildActivityItem(String title, String time, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: KrishiColors.darkText,
                  ),
                ),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 12,
                    color: KrishiColors.lightText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherWidget() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [KrishiColors.skyBlue.withOpacity(0.8), KrishiColors.skyBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.wb_sunny_rounded, color: Colors.white, size: 36),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '28°C - Sunny',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Perfect weather for farming activities',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Details',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showNotifications(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: KrishiColors.darkText,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'No new notifications',
              style: TextStyle(
                color: KrishiColors.lightText,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class FeatureItem {
  final String title;
  final IconData icon;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  FeatureItem(this.title, this.icon, this.subtitle, this.color, this.onTap);
}


