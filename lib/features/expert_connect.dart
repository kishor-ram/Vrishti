import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class ExpertConnectPage extends StatefulWidget {
  const ExpertConnectPage({super.key});

  @override
  _ExpertConnectPageState createState() => _ExpertConnectPageState();
}

class _ExpertConnectPageState extends State<ExpertConnectPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  String selectedLanguage = 'English'; // You can get this from shared preferences
  String selectedFilter = 'All';
  String searchQuery = '';
  bool isLoadingLocation = false;
  Position? currentPosition;

  TextEditingController searchController = TextEditingController();
  
  final Color primaryGreen = Color(0xFF4CAF50);
  final Color darkGreen = Color(0xFF2E7D32);
  final Color lightGreen = Color(0xFF81C784);
  final Color accentOrange = Color(0xFFFF8C00);
  final Color earthBrown = Color(0xFF8D6E63);
  final Color skyBlue = Color(0xFF87CEEB);
  final Color whiteSmoke = Color(0xFFF5F5F5);

  // Sample data - Replace with Firebase data
  List<Expert> experts = [];

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadExperts();
    _getCurrentLocation();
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

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(begin: Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutBack),
    );

    _fadeController.forward();
    Future.delayed(Duration(milliseconds: 300), () {
      _slideController.forward();
    });
    Future.delayed(Duration(milliseconds: 600), () {
      _scaleController.forward();
    });
  }

  void _loadExperts() {
    experts = [
      Expert(
        id: '1',
        name: selectedLanguage == 'Malayalam' ? 'രാജേഷ് കുമാർ' : 'Rajesh Kumar',
        type: ExpertType.villageOfficer,
        village: selectedLanguage == 'Malayalam' ? 'കോട്ടയം' : 'Kottayam',
        district: selectedLanguage == 'Malayalam' ? 'കോട്ടയം ജില്ല' : 'Kottayam District',
        phone: '+91 6369292050',
        email: 'rajesh.kumar@gov.in',
        experience: 8,
        specialization: selectedLanguage == 'Malayalam' ? 'നെല്ല്, തെങ്ങ്' : 'Rice, Coconut',
        rating: 4.5,
        availability: ExpertAvailability.available,
        distance: 2.3,
        profileImage: 'https://littlejohnremodeling.com/wp-content/uploads/2023/01/human-human-avatar-male-icon-with-png-and-vector-format-for-free-19807.png',
        languages: ['Malayalam', 'English'],
        workingHours: '9:00 AM - 5:00 PM',
      ),
      Expert(
        id: '2',
        name: selectedLanguage == 'Malayalam' ? 'സുനിത മേനോൻ' : 'Sunitha Menon',
        type: ExpertType.agriculturalAnalyst,
        village: selectedLanguage == 'Malayalam' ? 'ആലപ്പുഴ' : 'Alappuzha',
        district: selectedLanguage == 'Malayalam' ? 'ആലപ്പുഴ ജില്ല' : 'Alappuzha District',
        phone: '+91 6369292050',
        email: 'sunitha.menon@agri.gov.in',
        experience: 12,
        specialization: selectedLanguage == 'Malayalam' ? 'കീട നിയന്ത്രണം, മണ്ണ് പരിശോധന' : 'Pest Control, Soil Testing',
        rating: 4.8,
        availability: ExpertAvailability.busy,
        distance: 5.7,
        profileImage: 'https://littlejohnremodeling.com/wp-content/uploads/2023/01/human-human-avatar-male-icon-with-png-and-vector-format-for-free-19807.png',
        languages: ['Malayalam', 'English'],
        workingHours: '8:00 AM - 4:00 PM',
      ),
      Expert(
        id: '3',
        name: selectedLanguage == 'Malayalam' ? 'അനിൽ വർഗീസ്' : 'Anil Varghese',
        type: ExpertType.villageOfficer,
        village: selectedLanguage == 'Malayalam' ? 'പാലാ' : 'Pala',
        district: selectedLanguage == 'Malayalam' ? 'കോട്ടയം ജില്ല' : 'Kottayam District',
        phone: '+91 6369292050',
        email: 'anil.varghese@gov.in',
        experience: 6,
        specialization: selectedLanguage == 'Malayalam' ? 'റബ്ബർ, കുരുമുളക്' : 'Rubber, Pepper',
        rating: 4.2,
        availability: ExpertAvailability.available,
        distance: 8.1,
        profileImage: 'https://littlejohnremodeling.com/wp-content/uploads/2023/01/human-human-avatar-male-icon-with-png-and-vector-format-for-free-19807.png',
        languages: ['Malayalam', 'English'],
        workingHours: '9:30 AM - 5:30 PM',
      ),
      Expert(
        id: '4',
        name: selectedLanguage == 'Malayalam' ? 'പ്രീത വർമ്മ' : 'Preeta Varma',
        type: ExpertType.agriculturalAnalyst,
        village: selectedLanguage == 'Malayalam' ? 'തിരുവല്ല' : 'Thiruvalla',
        district: selectedLanguage == 'Malayalam' ? 'പത്തനംതിട്ട ജില്ല' : 'Pathanamthitta District',
        phone: '+91 6369292050',
        email: 'preeta.varma@agri.gov.in',
        experience: 15,
        specialization: selectedLanguage == 'Malayalam' ? 'ജൈവകൃഷി, വിത്ത് ഉത്പാദനം' : 'Organic Farming, Seed Production',
        rating: 4.9,
        availability: ExpertAvailability.available,
        distance: 12.5,
        profileImage: 'https://littlejohnremodeling.com/wp-content/uploads/2023/01/human-human-avatar-male-icon-with-png-and-vector-format-for-free-19807.png',
        languages: ['Malayalam', 'English', 'Tamil'],
        workingHours: '8:30 AM - 4:30 PM',
      ),
    ];
    setState(() {});
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      isLoadingLocation = true;
    });

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showLocationServiceDialog();
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showLocationPermissionDialog();
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showLocationPermissionDialog();
        return;
      }

      currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      
      // Recalculate distances based on current location
      _updateDistances();
    } catch (e) {
      print('Error getting location: $e');
    } finally {
      setState(() {
        isLoadingLocation = false;
      });
    }
  }

  void _updateDistances() {
    setState(() {});
  }

  void _showLocationServiceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          selectedLanguage == 'Malayalam' 
            ? 'ലൊക്കേഷൻ സേവനം' 
            : 'Location Service',
        ),
        content: Text(
          selectedLanguage == 'Malayalam'
            ? 'ലൊക്കേഷൻ സേവനം ഓൺ ചെയ്യേണ്ടതുണ്ട്'
            : 'Please enable location services',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(selectedLanguage == 'Malayalam' ? 'ശരി' : 'OK'),
          ),
        ],
      ),
    );
  }

  void _showLocationPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          selectedLanguage == 'Malayalam' 
            ? 'ലൊക്കേഷൻ അനുമതി' 
            : 'Location Permission',
        ),
        content: Text(
          selectedLanguage == 'Malayalam'
            ? 'അടുത്തുള്ള വിദഗ്ധരെ കാണിക്കാൻ ലൊക്കേഷൻ അനുമതി ആവശ്യമാണ്'
            : 'Location permission is needed to show nearby experts',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(selectedLanguage == 'Malayalam' ? 'റദ്ദാക്കുക' : 'Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text(selectedLanguage == 'Malayalam' ? 'ക്രമീകരണങ്ങൾ' : 'Settings'),
          ),
        ],
      ),
    );
  }

  List<Expert> get filteredExperts {
    List<Expert> filtered = experts;

    // Filter by type
    if (selectedFilter != 'All') {
      ExpertType filterType = selectedFilter == 'Village Officers'
          ? ExpertType.villageOfficer
          : ExpertType.agriculturalAnalyst;
      filtered = filtered.where((expert) => expert.type == filterType).toList();
    }

    // Filter by search query
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((expert) =>
          expert.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          expert.village.toLowerCase().contains(searchQuery.toLowerCase()) ||
          expert.specialization.toLowerCase().contains(searchQuery.toLowerCase())).toList();
    }

    // Sort by distance
    filtered.sort((a, b) => a.distance.compareTo(b.distance));

    return filtered;
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    searchController.dispose();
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
                      _buildSearchAndFilter(),
                      Expanded(
                        child: _buildExpertsList(),
                      ),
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
        child: FloatingActionButton.extended(
          onPressed: _showEmergencyContact,
          backgroundColor: accentOrange,
          icon: Icon(Icons.emergency, color: Colors.white),
          label: Text(
            selectedLanguage == 'Malayalam' ? 'അടിയന്തിരം' : 'Emergency',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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
                    Icon(Icons.people, color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Text(
                      selectedLanguage == 'Malayalam'
                          ? 'വിദഗ്ധ കണക്ഷൻ'
                          : 'Expert Connect',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              if (isLoadingLocation)
                SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              else
                IconButton(
                  onPressed: _getCurrentLocation,
                  icon: Icon(Icons.my_location, color: Colors.white),
                ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            selectedLanguage == 'Malayalam'
                ? 'നിങ്ങളുടെ പ്രദേശത്തെ കാർഷിക വിദഗ്ധരുമായി ബന്ധപ്പെടുക'
                : 'Connect with agricultural experts in your area',
            style: TextStyle(color: Colors.white70, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: primaryGreen.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: selectedLanguage == 'Malayalam'
                    ? 'വിദഗ്ധരെ തിരയുക...'
                    : 'Search experts...',
                prefixIcon: Icon(Icons.search, color: primaryGreen),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          searchController.clear();
                          setState(() {
                            searchQuery = '';
                          });
                        },
                        icon: Icon(Icons.clear, color: earthBrown),
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              ),
            ),
          ),
          
          SizedBox(height: 15),
          
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _buildFilterChips(),
            ),
          ),
          
          SizedBox(height: 10),
          
          // Results Count
          Row(
            children: [
              Icon(Icons.location_on, color: primaryGreen, size: 16),
              SizedBox(width: 5),
              Text(
                selectedLanguage == 'Malayalam'
                    ? '${filteredExperts.length} വിദഗ്ധരെ കണ്ടെത്തി'
                    : '${filteredExperts.length} experts found',
                style: TextStyle(
                  color: earthBrown,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacer(),
              Text(
                selectedLanguage == 'Malayalam'
                    ? 'ദൂരം അനുസരിച്ച് ക്രമീകരിച്ചത്'
                    : 'Sorted by distance',
                style: TextStyle(
                  color: earthBrown,
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildFilterChips() {
    List<String> filters = selectedLanguage == 'Malayalam'
        ? ['എല്ലാം', 'വില്ലേജ് ഓഫീസറുമാർ', 'കാർഷിക വിശകലകർ']
        : ['All', 'Village Officers', 'Agricultural Analysts'];
    
    List<String> englishFilters = ['All', 'Village Officers', 'Agricultural Analysts'];

    return filters.asMap().entries.map((entry) {
      int index = entry.key;
      String filter = entry.value;
      String englishFilter = englishFilters[index];
      bool isSelected = selectedFilter == englishFilter;

      return Padding(
        padding: EdgeInsets.only(right: 10),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          child: FilterChip(
            label: Text(
              filter,
              style: TextStyle(
                color: isSelected ? Colors.white : darkGreen,
                fontWeight: FontWeight.w500,
              ),
            ),
            selected: isSelected,
            onSelected: (selected) {
              setState(() {
                selectedFilter = selected ? englishFilter : 'All';
              });
            },
            selectedColor: primaryGreen,
            backgroundColor: lightGreen.withOpacity(0.2),
            checkmarkColor: Colors.white,
            side: BorderSide(
              color: isSelected ? primaryGreen : lightGreen,
              width: 1,
            ),
          ),
        ),
      );
    }).toList();
  }

  Widget _buildExpertsList() {
    if (filteredExperts.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20),
      itemCount: filteredExperts.length,
      itemBuilder: (context, index) {
        final expert = filteredExperts[index];
        return AnimatedContainer(
          duration: Duration(milliseconds: 300 + (index * 100)),
          curve: Curves.easeOutBack,
          margin: EdgeInsets.only(bottom: 15),
          child: _buildExpertCard(expert, index),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'Assets/Animations/empty_search.json', // Add your empty state animation
            height: 200,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.search_off,
                size: 100,
                color: earthBrown.withOpacity(0.5),
              );
            },
          ),
          SizedBox(height: 20),
          Text(
            selectedLanguage == 'Malayalam'
                ? 'വിദഗ്ധരെ കണ്ടെത്തിയില്ല'
                : 'No experts found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: earthBrown,
            ),
          ),
          SizedBox(height: 10),
          Text(
            selectedLanguage == 'Malayalam'
                ? 'തിരച്ചിൽ വ്യവസ്ഥകൾ മാറ്റി വീണ്ടും ശ്രമിക്കുക'
                : 'Try changing your search criteria',
            style: TextStyle(
              color: earthBrown.withOpacity(0.7),
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildExpertCard(Expert expert, int index) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 600 + (index * 200)),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: Card(
              elevation: 8,
              shadowColor: primaryGreen.withOpacity(0.2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.white, lightGreen.withOpacity(0.05)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildExpertHeader(expert),
                      SizedBox(height: 15),
                      _buildExpertDetails(expert),
                      SizedBox(height: 15),
                      _buildActionButtons(expert),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildExpertHeader(Expert expert) {
    return Row(
      children: [
        // Profile Image
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: primaryGreen, width: 2),
            image: DecorationImage(
              image: NetworkImage(expert.profileImage),
              fit: BoxFit.cover,
              onError: (error, stackTrace) => AssetImage('assets/images/default_avatar.png'),
            ),
          ),
          child: expert.profileImage.isEmpty
              ? Icon(Icons.person, color: primaryGreen, size: 30)
              : null,
        ),
        
        SizedBox(width: 15),
        
        // Expert Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      expert.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                      ),
                    ),
                  ),
                  _buildAvailabilityStatus(expert.availability),
                ],
              ),
              
              SizedBox(height: 5),
              
              Row(
                children: [
                  Icon(
                    expert.type == ExpertType.villageOfficer
                        ? Icons.account_balance
                        : Icons.science,
                    size: 16,
                    color: earthBrown,
                  ),
                  SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      expert.type == ExpertType.villageOfficer
                          ? (selectedLanguage == 'Malayalam' ? 'വില്ലേജ് ഓഫീസർ' : 'Village Officer')
                          : (selectedLanguage == 'Malayalam' ? 'കാർഷിക വിശകലകൻ' : 'Agricultural Analyst'),
                      style: TextStyle(
                        color: earthBrown,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 3),
              
              Row(
                children: [
                  Icon(Icons.location_on, size: 14, color: primaryGreen),
                  SizedBox(width: 3),
                  Text(
                    '${expert.village} • ${expert.distance.toStringAsFixed(1)} km',
                    style: TextStyle(color: primaryGreen, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAvailabilityStatus(ExpertAvailability availability) {
    Color statusColor;
    String statusText;
    IconData statusIcon;

    switch (availability) {
      case ExpertAvailability.available:
        statusColor = primaryGreen;
        statusText = selectedLanguage == 'Malayalam' ? 'ലഭ്യമാണ്' : 'Available';
        statusIcon = Icons.check_circle;
        break;
      case ExpertAvailability.busy:
        statusColor = accentOrange;
        statusText = selectedLanguage == 'Malayalam' ? 'തിരക്കുള്ള' : 'Busy';
        statusIcon = Icons.access_time;
        break;
      case ExpertAvailability.offline:
        statusColor = Colors.grey;
        statusText = selectedLanguage == 'Malayalam' ? 'ഓഫ്‌ലൈൻ' : 'Offline';
        statusIcon = Icons.offline_bolt;
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(statusIcon, size: 12, color: statusColor),
          SizedBox(width: 4),
          Text(
            statusText,
            style: TextStyle(
              color: statusColor,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpertDetails(Expert expert) {
    return Column(
      children: [
        Row(
          children: [
            _buildDetailItem(
              Icons.stars,
              '${expert.rating}',
              accentOrange,
            ),
            SizedBox(width: 20),
            _buildDetailItem(
              Icons.work,
              '${expert.experience} ${selectedLanguage == 'Malayalam' ? 'വർഷം' : 'years'}',
              skyBlue,
            ),
            SizedBox(width: 20),
            _buildDetailItem(
              Icons.schedule,
              expert.workingHours.split(' ')[0],
              earthBrown,
            ),
          ],
        ),
        
        SizedBox(height: 10),
        
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.agriculture, size: 16, color: primaryGreen),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                '${selectedLanguage == 'Malayalam' ? 'വിശേഷജ്ഞത' : 'Specialization'}: ${expert.specialization}',
                style: TextStyle(
                  color: darkGreen,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        
        SizedBox(height: 5),
        
        Row(
          children: [
            Icon(Icons.language, size: 16, color: skyBlue),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                expert.languages.join(', '),
                style: TextStyle(
                  color: earthBrown,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailItem(IconData icon, String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(Expert expert) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => _makeCall(expert.phone),
            icon: Icon(Icons.call, size: 18),
            label: Text(
              selectedLanguage == 'Malayalam' ? 'വിളിക്കുക' : 'Call',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryGreen,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              elevation: 3,
            ),
          ),
        ),
        
        SizedBox(width: 10),
        
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _sendMessage(expert),
            icon: Icon(Icons.message, size: 18),
            label: Text(
              selectedLanguage == 'Malayalam' ? 'സന്ദേശം' : 'Message',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: accentOrange,
              side: BorderSide(color: accentOrange, width: 2),
              padding: EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ),
        ),
        
        SizedBox(width: 10),
        
        Container(
          decoration: BoxDecoration(
            color: skyBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(25),
          ),
          child: IconButton(
            onPressed: () => _viewExpertProfile(expert),
            icon: Icon(Icons.info_outline, color: skyBlue),
            tooltip: selectedLanguage == 'Malayalam' ? 'വിവരങ്ങൾ' : 'View Profile',
          ),
        ),
      ],
    );
  }

  void _makeCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    try {
      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri);
      } else {
        _showErrorDialog(
          selectedLanguage == 'Malayalam' 
            ? 'ഫോൺ കോൾ ചെയ്യാൻ കഴിയുന്നില്ല'
            : 'Cannot make phone call',
        );
      }
    } catch (e) {
      _showErrorDialog('Error: $e');
    }
  }

  void _sendMessage(Expert expert) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildMessageBottomSheet(expert),
    );
  }

  Widget _buildMessageBottomSheet(Expert expert) {
    TextEditingController messageController = TextEditingController();
    
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: whiteSmoke,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: primaryGreen,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(expert.profileImage),
                  radius: 25,
                  onBackgroundImageError: (error, stackTrace) {},
                  child: expert.profileImage.isEmpty 
                    ? Icon(Icons.person, color: Colors.white)
                    : null,
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        expert.name,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        expert.village,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, color: Colors.white),
                ),
              ],
            ),
          ),
          
          // Quick Message Templates
          Container(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  selectedLanguage == 'Malayalam' 
                    ? 'ദ്രുത സന്ദേശങ്ങൾ'
                    : 'Quick Messages',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
                SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _getQuickMessages().map((message) => 
                    GestureDetector(
                      onTap: () => messageController.text = message,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: lightGreen.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: primaryGreen.withOpacity(0.3)),
                        ),
                        child: Text(
                          message,
                          style: TextStyle(
                            color: darkGreen,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ).toList(),
                ),
              ],
            ),
          ),
          
          // Message Input
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: InputDecoration(
                        hintText: selectedLanguage == 'Malayalam'
                          ? 'നിങ്ങളുടെ സന്ദേശം ഇവിടെ ടൈപ്പ് ചെയ്യുക...'
                          : 'Type your message here...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: lightGreen),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: primaryGreen, width: 2),
                        ),
                        contentPadding: EdgeInsets.all(15),
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 15),
                  
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _sendMessageToExpert(expert, messageController.text),
                      icon: Icon(Icons.send, color: Colors.white),
                      label: Text(
                        selectedLanguage == 'Malayalam' ? 'സന്ദേശം അയയ്ക്കുക' : 'Send Message',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentOrange,
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: 5,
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

  List<String> _getQuickMessages() {
    return selectedLanguage == 'Malayalam' ? [
      'നമസ്കാരം, എനിക്ക് കാർഷിക സഹായം ആവശ്യമാണ്',
      'എന്റെ വിളകളിൽ രോഗം കണ്ടെത്തി',
      'മണ്ണ് പരിശോധന ആവശ്യമാണ്',
      'വള പ്രയോഗത്തെക്കുറിച്ച് ഉപദേശം വേണം',
      'കീട നിയന്ത്രണത്തിന് സഹായം',
    ] : [
      'Hello, I need agricultural assistance',
      'Found disease in my crops',
      'Need soil testing',
      'Need advice on fertilizer application',
      'Help with pest control',
    ];
  }

  void _sendMessageToExpert(Expert expert, String message) {
    if (message.trim().isEmpty) return;
    
    // Here you would integrate with your messaging system (Firebase, etc.)
    Navigator.pop(context);
    
    _showSuccessDialog(
      selectedLanguage == 'Malayalam'
        ? 'സന്ദേശം വിജയകരമായി അയച്ചു'
        : 'Message sent successfully',
    );
  }

  void _viewExpertProfile(Expert expert) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Profile Header
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(expert.profileImage),
                    radius: 35,
                    onBackgroundImageError: (error, stackTrace) {},
                    child: expert.profileImage.isEmpty 
                      ? Icon(Icons.person, size: 35, color: primaryGreen)
                      : null,
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          expert.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: darkGreen,
                          ),
                        ),
                        Text(
                          expert.type == ExpertType.villageOfficer
                            ? (selectedLanguage == 'Malayalam' ? 'വില്ലേജ് ഓഫീസർ' : 'Village Officer')
                            : (selectedLanguage == 'Malayalam' ? 'കാർഷിക വിശകലകൻ' : 'Agricultural Analyst'),
                          style: TextStyle(
                            color: earthBrown,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 20),
              
              // Profile Details
              _buildProfileDetail(Icons.location_on, 
                selectedLanguage == 'Malayalam' ? 'സ്ഥലം' : 'Location', 
                '${expert.village}, ${expert.district}'),
              
              _buildProfileDetail(Icons.email, 
                selectedLanguage == 'Malayalam' ? 'ഇമെയിൽ' : 'Email', 
                expert.email),
              
              _buildProfileDetail(Icons.phone, 
                selectedLanguage == 'Malayalam' ? 'ഫോൺ' : 'Phone', 
                expert.phone),
              
              _buildProfileDetail(Icons.work, 
                selectedLanguage == 'Malayalam' ? 'പരിചയം' : 'Experience', 
                '${expert.experience} ${selectedLanguage == 'Malayalam' ? 'വർഷം' : 'years'}'),
              
              _buildProfileDetail(Icons.schedule, 
                selectedLanguage == 'Malayalam' ? 'സമയം' : 'Working Hours', 
                expert.workingHours),
              
              _buildProfileDetail(Icons.agriculture, 
                selectedLanguage == 'Malayalam' ? 'വിശേഷജ്ഞത' : 'Specialization', 
                expert.specialization),
              
              SizedBox(height: 20),
              
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _makeCall(expert.phone);
                      },
                      child: Text(
                        selectedLanguage == 'Malayalam' ? 'വിളിക്കുക' : 'Call Now',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        padding: EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      selectedLanguage == 'Malayalam' ? 'അടയ്ക്കുക' : 'Close',
                      style: TextStyle(color: earthBrown),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileDetail(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: primaryGreen),
          SizedBox(width: 10),
          Text(
            '$label: ',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: darkGreen,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: earthBrown),
            ),
          ),
        ],
      ),
    );
  }

  void _showEmergencyContact() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.emergency, color: Colors.red),
            SizedBox(width: 10),
            Text(
              selectedLanguage == 'Malayalam' 
                ? 'അടിയന്തിര സഹായം'
                : 'Emergency Contact',
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              selectedLanguage == 'Malayalam'
                ? 'അടിയന്തിര കാർഷിക സഹായത്തിന് ബന്ധപ്പെടുക'
                : 'Contact for immediate agricultural assistance',
            ),
            SizedBox(height: 15),
            ListTile(
              leading: Icon(Icons.call, color: Colors.red),
              title: Text(
                selectedLanguage == 'Malayalam' ? 'കാർഷിക ഹെൽപ്പ്‌ലൈൻ' : 'Agriculture Helpline',
              ),
              subtitle: Text('1800-180-1551'),
              onTap: () {
                Navigator.pop(context);
                _makeCall('1800-180-1551');
              },
            ),
            ListTile(
              leading: Icon(Icons.local_hospital, color: Colors.red),
              title: Text(
                selectedLanguage == 'Malayalam' ? 'വെറ്ററിനറി ഹെൽപ്പ്‌ലൈൻ' : 'Veterinary Helpline',
              ),
              subtitle: Text('1962'),
              onTap: () {
                Navigator.pop(context);
                _makeCall('1962');
              },
            ),
          ],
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

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          selectedLanguage == 'Malayalam' ? 'പിശക്' : 'Error',
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              selectedLanguage == 'Malayalam' ? 'ശരി' : 'OK',
              style: TextStyle(color: primaryGreen),
            ),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.check_circle, color: primaryGreen),
            SizedBox(width: 10),
            Text(
              selectedLanguage == 'Malayalam' ? 'വിജയം' : 'Success',
            ),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              selectedLanguage == 'Malayalam' ? 'ശരി' : 'OK',
              style: TextStyle(color: primaryGreen),
            ),
          ),
        ],
      ),
    );
  }
}

// Data Models
class Expert {
  final String id;
  final String name;
  final ExpertType type;
  final String village;
  final String district;
  final String phone;
  final String email;
  final int experience;
  final String specialization;
  final double rating;
  final ExpertAvailability availability;
  final double distance;
  final String profileImage;
  final List<String> languages;
  final String workingHours;

  Expert({
    required this.id,
    required this.name,
    required this.type,
    required this.village,
    required this.district,
    required this.phone,
    required this.email,
    required this.experience,
    required this.specialization,
    required this.rating,
    required this.availability,
    required this.distance,
    required this.profileImage,
    required this.languages,
    required this.workingHours,
  });

  factory Expert.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Expert(
      id: documentId,
      name: data['name'] ?? '',
      type: ExpertType.values[data['type'] ?? 0],
      village: data['village'] ?? '',
      district: data['district'] ?? '',
      phone: data['phone'] ?? '',
      email: data['email'] ?? '',
      experience: data['experience'] ?? 0,
      specialization: data['specialization'] ?? '',
      rating: (data['rating'] ?? 0.0).toDouble(),
      availability: ExpertAvailability.values[data['availability'] ?? 0],
      distance: (data['distance'] ?? 0.0).toDouble(),
      profileImage: data['profileImage'] ?? '',
      languages: List<String>.from(data['languages'] ?? []),
      workingHours: data['workingHours'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'type': type.index,
      'village': village,
      'district': district,
      'phone': phone,
      'email': email,
      'experience': experience,
      'specialization': specialization,
      'rating': rating,
      'availability': availability.index,
      'distance': distance,
      'profileImage': profileImage,
      'languages': languages,
      'workingHours': workingHours,
    };
  }
}

enum ExpertType {
  villageOfficer,
  agriculturalAnalyst,
}

enum ExpertAvailability {
  available,
  busy,
  offline,
}