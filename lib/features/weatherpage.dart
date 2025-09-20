import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';

class WeatherForecastPage extends StatefulWidget {
  const WeatherForecastPage({super.key});

  @override
  _WeatherForecastPageState createState() => _WeatherForecastPageState();
}

class _WeatherForecastPageState extends State<WeatherForecastPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late AnimationController _refreshController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _refreshAnimation;

  String selectedLanguage = 'English';
  String selectedLocation = 'Kottayam, Kerala';
  String selectedForecastType = 'Today';
  bool isLoading = false;

  final Color primaryGreen = Color(0xFF4CAF50);
  final Color darkGreen = Color(0xFF2E7D32);
  final Color lightGreen = Color(0xFF81C784);
  final Color accentOrange = Color(0xFFFF8C00);
  final Color earthBrown = Color(0xFF8D6E63);
  final Color skyBlue = Color(0xFF87CEEB);
  final Color whiteSmoke = Color(0xFFF5F5F5);

  WeatherData? currentWeather;
  List<DailyForecast> weeklyForecast = [];
  List<HourlyForecast> hourlyForecast = [];
  List<AgricultureAlert> agriAlerts = [];

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadWeatherData();
  }

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );
    _refreshController = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(begin: Offset(0, 0.3), end: Offset.zero)
        .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutBack),
    );
    _refreshAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _refreshController, curve: Curves.linear),
    );

    _fadeController.forward();
    Future.delayed(Duration(milliseconds: 300), () => _slideController.forward());
    Future.delayed(Duration(milliseconds: 600), () => _scaleController.forward());
  }

  void _loadWeatherData() {
    setState(() {
      isLoading = true;
    });

    // Sample current weather data
    currentWeather = WeatherData(
      temperature: 28,
      condition: 'Partly Cloudy',
      humidity: 75,
      windSpeed: 12,
      pressure: 1013,
      uvIndex: 6,
      visibility: 10,
      feelsLike: 32,
      dewPoint: 23,
      rainChance: 40,
      location: selectedLocation,
      lastUpdated: DateTime.now(),
    );

    // Sample hourly forecast
    hourlyForecast = [
      HourlyForecast(time: DateTime.now(), temperature: 28, condition: 'Partly Cloudy', rainChance: 20, windSpeed: 12),
      HourlyForecast(time: DateTime.now().add(Duration(hours: 1)), temperature: 29, condition: 'Sunny', rainChance: 10, windSpeed: 15),
      HourlyForecast(time: DateTime.now().add(Duration(hours: 2)), temperature: 30, condition: 'Sunny', rainChance: 5, windSpeed: 18),
      HourlyForecast(time: DateTime.now().add(Duration(hours: 3)), temperature: 31, condition: 'Cloudy', rainChance: 30, windSpeed: 20),
      HourlyForecast(time: DateTime.now().add(Duration(hours: 4)), temperature: 29, condition: 'Light Rain', rainChance: 70, windSpeed: 16),
      HourlyForecast(time: DateTime.now().add(Duration(hours: 5)), temperature: 27, condition: 'Rain', rainChance: 90, windSpeed: 14),
    ];

    // Sample weekly forecast
    weeklyForecast = [
      DailyForecast(
        date: DateTime.now(),
        maxTemp: 32,
        minTemp: 24,
        condition: 'Partly Cloudy',
        rainChance: 40,
        windSpeed: 15,
        humidity: 75,
      ),
      DailyForecast(
        date: DateTime.now().add(Duration(days: 1)),
        maxTemp: 30,
        minTemp: 22,
        condition: 'Rain',
        rainChance: 80,
        windSpeed: 18,
        humidity: 85,
      ),
      DailyForecast(
        date: DateTime.now().add(Duration(days: 2)),
        maxTemp: 28,
        minTemp: 20,
        condition: 'Heavy Rain',
        rainChance: 95,
        windSpeed: 25,
        humidity: 90,
      ),
      DailyForecast(
        date: DateTime.now().add(Duration(days: 3)),
        maxTemp: 31,
        minTemp: 23,
        condition: 'Cloudy',
        rainChance: 60,
        windSpeed: 12,
        humidity: 80,
      ),
      DailyForecast(
        date: DateTime.now().add(Duration(days: 4)),
        maxTemp: 33,
        minTemp: 25,
        condition: 'Sunny',
        rainChance: 20,
        windSpeed: 10,
        humidity: 65,
      ),
      DailyForecast(
        date: DateTime.now().add(Duration(days: 5)),
        maxTemp: 34,
        minTemp: 26,
        condition: 'Sunny',
        rainChance: 15,
        windSpeed: 8,
        humidity: 60,
      ),
      DailyForecast(
        date: DateTime.now().add(Duration(days: 6)),
        maxTemp: 32,
        minTemp: 24,
        condition: 'Partly Cloudy',
        rainChance: 30,
        windSpeed: 14,
        humidity: 70,
      ),
    ];

    // Sample agriculture alerts
    agriAlerts = [
      AgricultureAlert(
        type: AlertType.warning,
        title: selectedLanguage == 'Malayalam' ? 'മഴ മുന്നറിയിപ്പ്' : 'Rain Warning',
        message: selectedLanguage == 'Malayalam' 
          ? 'അടുത്ത 2 ദിവസം കനത്ത മഴയ്ക്ക് സാധ്യത. വിളകൾ സംരക്ഷിക്കുക.'
          : 'Heavy rain expected for next 2 days. Protect your crops.',
        cropImpact: selectedLanguage == 'Malayalam' ? 'നെല്ല്, വാഴ' : 'Rice, Banana',
        action: selectedLanguage == 'Malayalam' ? 'ഡ്രെയിനേജ് ഉറപ്പാക്കുക' : 'Ensure proper drainage',
        validUntil: DateTime.now().add(Duration(days: 2)),
      ),
      AgricultureAlert(
        type: AlertType.info,
        title: selectedLanguage == 'Malayalam' ? 'സ്പ്രേയിംഗ് സമയം' : 'Spraying Time',
        message: selectedLanguage == 'Malayalam' 
          ? 'ഇന്ന് വൈകുന്നേരം കീടനാശിനി സ്പ്രേ ചെയ്യാൻ അനുകൂല സമയം'
          : 'Good time for pesticide spraying this evening',
        cropImpact: selectedLanguage == 'Malayalam' ? 'എല്ലാ വിളകളും' : 'All Crops',
        action: selectedLanguage == 'Malayalam' ? '6-8 PM സ്പ്രേ ചെയ്യുക' : 'Spray between 6-8 PM',
        validUntil: DateTime.now().add(Duration(hours: 12)),
      ),
    ];

    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  Future<void> _refreshWeatherData() async {
    setState(() {
      isLoading = true;
    });

    _refreshController.forward();

    // Simulate API call with random variations
    await Future.delayed(Duration(seconds: 1));

    if (currentWeather != null) {
      currentWeather!.temperature += (0.5 - (DateTime.now().millisecond % 100) / 100.0) * 4;
      currentWeather!.humidity += (0.5 - (DateTime.now().millisecond % 50) / 50.0) * 10;
      currentWeather!.lastUpdated = DateTime.now();
    }

    setState(() {
      isLoading = false;
    });

    _refreshController.reset();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 10),
            Text(selectedLanguage == 'Malayalam' 
              ? 'കാലാവസ്ഥ വിവരങ്ങൾ അപ്‌ഡേറ്റ് ചെയ്തു'
              : 'Weather data updated'),
          ],
        ),
        backgroundColor: primaryGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteSmoke,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    children: [
                      _buildForecastTypeSelector(),
                      Expanded(child: _buildContent()),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: ScaleTransition(
        scale: _scaleAnimation,
        child: FloatingActionButton(
          onPressed: _refreshWeatherData,
          backgroundColor: accentOrange,
          child: isLoading
              ? SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : RotationTransition(
                  turns: _refreshAnimation,
                  child: Icon(Icons.refresh, color: Colors.white),
                ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [darkGreen, primaryGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: Icon(Icons.arrow_back, color: Colors.white),
              ),
              Expanded(
                child: Row(
                  children: [
                    Icon(Icons.wb_sunny, color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Text(
                      selectedLanguage == 'Malayalam'
                          ? 'കാലാവസ്ഥ പ്രവചനം'
                          : 'Weather Forecast',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: _showLocationSelector,
                icon: Icon(Icons.location_on, color: Colors.white),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                selectedLocation,
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              Text(
                selectedLanguage == 'Malayalam'
                    ? 'അവസാനം അപ്‌ഡേറ്റ്: ${DateFormat('HH:mm').format(DateTime.now())}'
                    : 'Updated: ${DateFormat('HH:mm').format(DateTime.now())}',
                style: TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildForecastTypeSelector() {
    List<String> forecastTypes = selectedLanguage == 'Malayalam'
        ? ['ഇന്ന്', 'മണിക്കൂറുകൾ', 'ആഴ്ച', 'കൃഷി അലേർട്ട്']
        : ['Today', 'Hourly', 'Weekly', 'Agri Alerts'];
    
    List<String> englishTypes = ['Today', 'Hourly', 'Weekly', 'Agri Alerts'];

    return Container(
      padding: EdgeInsets.all(20),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: forecastTypes.asMap().entries.map((entry) {
            int index = entry.key;
            String type = entry.value;
            String englishType = englishTypes[index];
            bool isSelected = selectedForecastType == englishType;

            return Padding(
              padding: EdgeInsets.only(right: 15),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedForecastType = englishType;
                  });
                },
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? primaryGreen : Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: isSelected ? primaryGreen : primaryGreen.withOpacity(0.3),
                      width: 2,
                    ),
                    boxShadow: isSelected ? [
                      BoxShadow(
                        color: primaryGreen.withOpacity(0.3),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ] : [],
                  ),
                  child: Text(
                    type,
                    style: TextStyle(
                      color: isSelected ? Colors.white : darkGreen,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (isLoading && currentWeather == null) {
      return _buildLoadingState();
    }

    switch (selectedForecastType) {
      case 'Today':
        return _buildTodayForecast();
      case 'Hourly':
        return _buildHourlyForecast();
      case 'Weekly':
        return _buildWeeklyForecast();
      case 'Agri Alerts':
        return _buildAgricultureAlerts();
      default:
        return _buildTodayForecast();
    }
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'Assets/Animations/weather_loading.json',
            height: 200,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return CircularProgressIndicator(
                color: primaryGreen,
                strokeWidth: 4,
              );
            },
          ),
          SizedBox(height: 20),
          Text(
            selectedLanguage == 'Malayalam'
                ? 'കാലാവസ്ഥ വിവരങ്ങൾ ലോഡ് ചെയ്യുന്നു...'
                : 'Loading weather data...',
            style: TextStyle(
              fontSize: 18,
              color: primaryGreen,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayForecast() {
    if (currentWeather == null) return Container();

    return RefreshIndicator(
      onRefresh: _refreshWeatherData,
      color: primaryGreen,
      child: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            // Current Weather Card
            _buildCurrentWeatherCard(),
            SizedBox(height: 20),
            // Weather Details Grid
            _buildWeatherDetailsGrid(),
            SizedBox(height: 20),
            // Agriculture Impact Card
            _buildAgricultureImpactCard(),
            SizedBox(height: 100), // Space for FAB
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentWeatherCard() {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 800),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: Card(
              elevation: 15,
              shadowColor: primaryGreen.withOpacity(0.3),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              child: Container(
                padding: EdgeInsets.all(30),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: LinearGradient(
                    colors: [
                      _getWeatherGradientColor(currentWeather!.condition)[0],
                      _getWeatherGradientColor(currentWeather!.condition)[1],
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  children: [
                    // Weather Icon and Temperature
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Container(
                              width: 100,
                              height: 100,
                              child: _getWeatherIcon(currentWeather!.condition),
                            ),
                            SizedBox(height: 10),
                            Text(
                              currentWeather!.condition,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              '${currentWeather!.temperature.round()}°',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 60,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              selectedLanguage == 'Malayalam' 
                                ? 'അനുഭവപ്പെടുന്നത് ${currentWeather!.feelsLike.round()}°'
                                : 'Feels like ${currentWeather!.feelsLike.round()}°',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    
                    SizedBox(height: 20),
                    
                    // Weather Stats Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildWeatherStat(
                          Icons.water_drop,
                          '${currentWeather!.rainChance}%',
                          selectedLanguage == 'Malayalam' ? 'മഴയുടെ സാധ്യത' : 'Rain',
                        ),
                        _buildWeatherStat(
                          Icons.air,
                          '${currentWeather!.windSpeed} km/h',
                          selectedLanguage == 'Malayalam' ? 'കാറ്റ്' : 'Wind',
                        ),
                        _buildWeatherStat(
                          Icons.opacity,
                          '${currentWeather!.humidity}%',
                          selectedLanguage == 'Malayalam' ? 'ആർദ്രത' : 'Humidity',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWeatherStat(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        SizedBox(height: 5),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildWeatherDetailsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.5,
      children: [
        _buildDetailCard(
          Icons.compress,
          selectedLanguage == 'Malayalam' ? 'മർദ്ദം' : 'Pressure',
          '${currentWeather!.pressure} hPa',
          skyBlue,
        ),
        _buildDetailCard(
          Icons.wb_sunny,
          selectedLanguage == 'Malayalam' ? 'UV സൂചിക' : 'UV Index',
          '${currentWeather!.uvIndex}',
          accentOrange,
        ),
        _buildDetailCard(
          Icons.visibility,
          selectedLanguage == 'Malayalam' ? 'ദൃശ്യത' : 'Visibility',
          '${currentWeather!.visibility} km',
          primaryGreen,
        ),
        _buildDetailCard(
          Icons.thermostat,
          selectedLanguage == 'Malayalam' ? 'മഞ്ഞു പോയിന്റ്' : 'Dew Point',
          '${currentWeather!.dewPoint}°C',
          earthBrown,
        ),
      ],
    );
  }

  Widget _buildDetailCard(IconData icon, String title, String value, Color color) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 600),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double animationValue, child) {
        return Transform.scale(
          scale: animationValue,
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  colors: [Colors.white, color.withOpacity(0.1)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: color, size: 30),
                  SizedBox(height: 8),
                  Text(
                    title,
                    style: TextStyle(
                      color: earthBrown,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 0),
                  Text(
                    value,
                    style: TextStyle(
                      color: color,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAgricultureImpactCard() {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [Colors.white, lightGreen.withOpacity(0.1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.agriculture, color: primaryGreen, size: 28),
                SizedBox(width: 10),
                Text(
                  selectedLanguage == 'Malayalam' 
                    ? 'കാർഷിക സ്വാധീനം'
                    : 'Agricultural Impact',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            _buildAgricultureRecommendation(),
          ],
        ),
      ),
    );
  }

  Widget _buildAgricultureRecommendation() {
    String recommendation = _getAgricultureRecommendation();
    IconData recommendationIcon = _getRecommendationIcon();
    Color recommendationColor = _getRecommendationColor();

    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: recommendationColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: recommendationColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(recommendationIcon, color: recommendationColor, size: 24),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              recommendation,
              style: TextStyle(
                color: darkGreen,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHourlyForecast() {
    return RefreshIndicator(
      onRefresh: _refreshWeatherData,
      color: primaryGreen,
      child: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              selectedLanguage == 'Malayalam' 
                ? '24 മണിക്കൂറിലെ പ്രവചനം'
                : '24-Hour Forecast',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
            SizedBox(height: 15),
            Container(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: hourlyForecast.length,
                itemBuilder: (context, index) {
                  return _buildHourlyCard(hourlyForecast[index], index);
                },
              ),
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildHourlyCard(HourlyForecast forecast, int index) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 400 + (index * 100)),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            width: 100,
            margin: EdgeInsets.only(right: 15),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    colors: [Colors.white, skyBlue.withOpacity(0.1)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      DateFormat('HH:mm').format(forecast.time),
                      style: TextStyle(
                        color: earthBrown,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      child: _getWeatherIcon(forecast.condition),
                    ),
                    Text(
                      '${forecast.temperature}°',
                      style: TextStyle(
                        color: darkGreen,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.water_drop, size: 12, color: skyBlue),
                        SizedBox(width: 2),
                        Text(
                          '${forecast.rainChance}%',
                          style: TextStyle(
                            color: skyBlue,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWeeklyForecast() {
    return RefreshIndicator(
      onRefresh: _refreshWeatherData,
      color: primaryGreen,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 20),
        itemCount: weeklyForecast.length,
        itemBuilder: (context, index) {
          return _buildDailyCard(weeklyForecast[index], index);
        },
      ),
    );
  }

  Widget _buildDailyCard(DailyForecast forecast, int index) {
    bool isToday = index == 0;
    
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 300 + (index * 100)),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: Card(
              elevation: 8,
              margin: EdgeInsets.only(bottom: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: isToday 
                      ? [primaryGreen.withOpacity(0.1), Colors.white]
                      : [Colors.white, lightGreen.withOpacity(0.05)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: [
                    // Day and Date
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isToday 
                              ? (selectedLanguage == 'Malayalam' ? 'ഇന്ന്' : 'Today')
                              : DateFormat('EEEE').format(forecast.date),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isToday ? primaryGreen : darkGreen,
                            ),
                          ),
                          Text(
                            DateFormat('MMM dd').format(forecast.date),
                            style: TextStyle(
                              color: earthBrown,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Weather Icon
                    Container(
                      width: 50,
                      height: 50,
                      child: _getWeatherIcon(forecast.condition),
                    ),
                    
                    SizedBox(width: 15),
                    
                    // Weather Info
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            forecast.condition,
                            style: TextStyle(
                              color: darkGreen,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(Icons.water_drop, size: 14, color: skyBlue),
                              SizedBox(width: 3),
                              Text(
                                '${forecast.rainChance}%',
                                style: TextStyle(color: skyBlue, fontSize: 12),
                              ),
                              SizedBox(width: 10),
                              Icon(Icons.air, size: 14, color: earthBrown),
                              SizedBox(width: 3),
                              Text(
                                '${forecast.windSpeed}km/h',
                                style: TextStyle(color: earthBrown, fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    // Temperature Range
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${forecast.maxTemp}°',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: darkGreen,
                          ),
                        ),
                        Text(
                          '${forecast.minTemp}°',
                          style: TextStyle(
                            fontSize: 14,
                            color: earthBrown,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAgricultureAlerts() {
    return RefreshIndicator(
      onRefresh: _refreshWeatherData,
      color: primaryGreen,
      child: agriAlerts.isEmpty 
        ? _buildNoAlertsState()
        : ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20),
            itemCount: agriAlerts.length,
            itemBuilder: (context, index) {
              return _buildAlertCard(agriAlerts[index], index);
            },
          ),
    );
  }

  Widget _buildNoAlertsState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 100,
            color: primaryGreen.withOpacity(0.5),
          ),
          SizedBox(height: 20),
          Text(
            selectedLanguage == 'Malayalam'
                ? 'നിലവിൽ അലേർട്ടുകളൊന്നുമില്ല'
                : 'No active alerts',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: earthBrown,
            ),
          ),
          SizedBox(height: 10),
          Text(
            selectedLanguage == 'Malayalam'
                ? 'നിങ്ങളുടെ വിളകൾ സുരക്ഷിതമാണ്'
                : 'Your crops are safe',
            style: TextStyle(
              color: earthBrown.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertCard(AgricultureAlert alert, int index) {
    Color alertColor = _getAlertColor(alert.type);
    IconData alertIcon = _getAlertIcon(alert.type);

    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 400 + (index * 150)),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: Card(
              elevation: 10,
              margin: EdgeInsets.only(bottom: 20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.white, alertColor.withOpacity(0.1)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(color: alertColor.withOpacity(0.3), width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Alert Header
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: alertColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(alertIcon, color: alertColor, size: 24),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                alert.title,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: darkGreen,
                                ),
                              ),
                              Text(
                                _getAlertTypeText(alert.type),
                                style: TextStyle(
                                  color: alertColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          _getTimeRemaining(alert.validUntil),
                          style: TextStyle(
                            color: earthBrown,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: 15),
                    
                    // Alert Message
                    Text(
                      alert.message,
                      style: TextStyle(
                        color: darkGreen,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    
                    SizedBox(height: 15),
                    
                    // Crop Impact and Action
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: whiteSmoke,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  selectedLanguage == 'Malayalam' ? 'ബാധിക്കുന്ന വിളകൾ' : 'Affected Crops',
                                  style: TextStyle(
                                    color: earthBrown,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Text(
                                  alert.cropImpact,
                                  style: TextStyle(
                                    color: darkGreen,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: alertColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  selectedLanguage == 'Malayalam' ? 'നിർദ്ദേശിത നടപടി' : 'Recommended Action',
                                  style: TextStyle(
                                    color: earthBrown,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Text(
                                  alert.action,
                                  style: TextStyle(
                                    color: alertColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showLocationSelector() {
    List<String> locations = [
      'Kottayam, Kerala',
      'Alappuzha, Kerala',
      'Thrissur, Kerala',
      'Palakkad, Kerala',
      'Wayanad, Kerala',
      'Idukki, Kerala',
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          selectedLanguage == 'Malayalam' ? 'സ്ഥലം തിരഞ്ഞെടുക്കുക' : 'Select Location',
          style: TextStyle(color: darkGreen),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: locations.length,
            itemBuilder: (context, index) {
              String location = locations[index];
              bool isSelected = selectedLocation == location;
              
              return ListTile(
                leading: Icon(
                  Icons.location_on, 
                  color: isSelected ? primaryGreen : earthBrown,
                ),
                title: Text(
                  location,
                  style: TextStyle(
                    color: isSelected ? primaryGreen : darkGreen,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                selected: isSelected,
                onTap: () {
                  setState(() {
                    selectedLocation = location;
                  });
                  Navigator.pop(context);
                  _loadWeatherData(); // Reload data for new location
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              selectedLanguage == 'Malayalam' ? 'അടയ്ക്കുക' : 'Close',
              style: TextStyle(color: earthBrown),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Methods
  Widget _getWeatherIcon(String condition) {
    String animationPath;
    switch (condition.toLowerCase()) {
      case 'sunny':
        animationPath = 'Assets/Animations/sunny.json';
        break;
      case 'cloudy':
        animationPath = 'Assets/Animations/cloudy.json';
        break;
      case 'partly cloudy':
        animationPath = 'Assets/Animations/partly_cloudy.json';
        break;
      case 'rain':
      case 'light rain':
        animationPath = 'Assets/Animations/rain.json';
        break;
      case 'heavy rain':
        animationPath = 'Assets/Animations/heavy_rain.json';
        break;
      default:
        animationPath = 'Assets/Animations/sunny.json';
    }

    return Lottie.asset(
      animationPath,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Icon(
          _getWeatherIconFallback(condition),
          color: Colors.white,
          size: 50,
        );
      },
    );
  }

  IconData _getWeatherIconFallback(String condition) {
    switch (condition.toLowerCase()) {
      case 'sunny': return Icons.wb_sunny;
      case 'cloudy': return Icons.cloud;
      case 'partly cloudy': return Icons.wb_cloudy;
      case 'rain':
      case 'light rain': return Icons.grain;
      case 'heavy rain': return Icons.thunderstorm;
      default: return Icons.wb_sunny;
    }
  }

  List<Color> _getWeatherGradientColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'sunny':
        return [accentOrange, Colors.orange.shade300];
      case 'cloudy':
        return [earthBrown, earthBrown.withOpacity(0.7)];
      case 'partly cloudy':
        return [skyBlue, lightGreen];
      case 'rain':
      case 'light rain':
        return [skyBlue, primaryGreen];
      case 'heavy rain':
        return [Colors.blueGrey, skyBlue];
      default:
        return [primaryGreen, lightGreen];
    }
  }

  String _getAgricultureRecommendation() {
    if (currentWeather == null) return '';

    if (currentWeather!.rainChance > 70) {
      return selectedLanguage == 'Malayalam'
        ? 'കനത്ത മഴയ്ക്ക് സാധ്യത. വിളകൾക്ക് മതിയായ ഡ്രെയിനേജ് ഉറപ്പാക്കുക. സ്പ്രേയിംഗ് ഒഴിവാക്കുക.'
        : 'Heavy rain expected. Ensure proper drainage for crops. Avoid spraying activities.';
    } else if (currentWeather!.windSpeed > 20) {
      return selectedLanguage == 'Malayalam'
        ? 'കാറ്റിന്റെ വേഗത കൂടുതലാണ്. ഉയരമുള്ള വിളകൾ താങ്ങി നിർത്തുക. സ്പ്രേയിംഗ് ഒഴിവാക്കുക.'
        : 'High wind speed. Support tall crops with stakes. Avoid spraying operations.';
    } else if (currentWeather!.temperature > 35) {
      return selectedLanguage == 'Malayalam'
        ? 'ഉയർന്ന താപനില. വിളകൾക്ക് കൂടുതൽ വെള്ളം നൽകുക. ചെടികൾക്ക് തണൽ നൽകുക.'
        : 'High temperature. Increase watering for crops. Provide shade protection for plants.';
    } else {
      return selectedLanguage == 'Malayalam'
        ? 'കാലാവസ്ഥ കൃഷിക്ക് അനുകൂലമാണ്. സാധാരണ കാർഷിക പ്രവർത്തനങ്ങൾ തുടരാം.'
        : 'Weather conditions are favorable for farming. Continue normal agricultural activities.';
    }
  }

  IconData _getRecommendationIcon() {
    if (currentWeather == null) return Icons.agriculture;

    if (currentWeather!.rainChance > 70) return Icons.umbrella;
    if (currentWeather!.windSpeed > 20) return Icons.air;
    if (currentWeather!.temperature > 35) return Icons.wb_sunny;
    return Icons.thumb_up;
  }

  Color _getRecommendationColor() {
    if (currentWeather == null) return primaryGreen;

    if (currentWeather!.rainChance > 70) return skyBlue;
    if (currentWeather!.windSpeed > 20) return earthBrown;
    if (currentWeather!.temperature > 35) return accentOrange;
    return primaryGreen;
  }

  Color _getAlertColor(AlertType type) {
    switch (type) {
      case AlertType.warning: return Colors.orange;
      case AlertType.danger: return Colors.red;
      case AlertType.info: return skyBlue;
      default: return primaryGreen;
    }
  }

  IconData _getAlertIcon(AlertType type) {
    switch (type) {
      case AlertType.warning: return Icons.warning;
      case AlertType.danger: return Icons.dangerous;
      case AlertType.info: return Icons.info;
      default: return Icons.notifications;
    }
  }

  String _getAlertTypeText(AlertType type) {
    switch (type) {
      case AlertType.warning: 
        return selectedLanguage == 'Malayalam' ? 'മുന്നറിയിപ്പ്' : 'Warning';
      case AlertType.danger: 
        return selectedLanguage == 'Malayalam' ? 'അപകടം' : 'Danger';
      case AlertType.info: 
        return selectedLanguage == 'Malayalam' ? 'വിവരം' : 'Info';
      default: 
        return selectedLanguage == 'Malayalam' ? 'അലേർട്ട്' : 'Alert';
    }
  }

  String _getTimeRemaining(DateTime validUntil) {
    Duration difference = validUntil.difference(DateTime.now());
    
    if (difference.inHours < 24) {
      return selectedLanguage == 'Malayalam' 
        ? '${difference.inHours}h ശേഷിക്കുന്നു'
        : '${difference.inHours}h left';
    } else {
      return selectedLanguage == 'Malayalam' 
        ? '${difference.inDays}d ശേഷിക്കുന്നു'
        : '${difference.inDays}d left';
    }
  }
}

// Data Models
class WeatherData {
  double temperature;
  String condition;
  double humidity;
  double windSpeed;
  double pressure;
  int uvIndex;
  double visibility;
  double feelsLike;
  double dewPoint;
  int rainChance;
  String location;
  DateTime lastUpdated;

  WeatherData({
    required this.temperature,
    required this.condition,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.uvIndex,
    required this.visibility,
    required this.feelsLike,
    required this.dewPoint,
    required this.rainChance,
    required this.location,
    required this.lastUpdated,
  });
}

class DailyForecast {
  final DateTime date;
  final int maxTemp;
  final int minTemp;
  final String condition;
  final int rainChance;
  final int windSpeed;
  final int humidity;

  DailyForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.condition,
    required this.rainChance,
    required this.windSpeed,
    required this.humidity,
  });
}

class HourlyForecast {
  final DateTime time;
  final int temperature;
  final String condition;
  final int rainChance;
  final int windSpeed;

  HourlyForecast({
    required this.time,
    required this.temperature,
    required this.condition,
    required this.rainChance,
    required this.windSpeed,
  });
}

class AgricultureAlert {
  final AlertType type;
  final String title;
  final String message;
  final String cropImpact;
  final String action;
  final DateTime validUntil;

  AgricultureAlert({
    required this.type,
    required this.title,
    required this.message,
    required this.cropImpact,
    required this.action,
    required this.validUntil,
  });
}

enum AlertType {
  info,
  warning,
  danger,
}