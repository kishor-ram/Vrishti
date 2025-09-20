import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';

class MarketPricesPage extends StatefulWidget {
  const MarketPricesPage({super.key});

  @override
  _MarketPricesPageState createState() => _MarketPricesPageState();
}

class _MarketPricesPageState extends State<MarketPricesPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  String selectedLanguage = 'English';
  String selectedCategory = 'All';
  String searchQuery = '';
  bool isLoading = false;

  TextEditingController searchController = TextEditingController();
  
  final Color primaryGreen = Color(0xFF4CAF50);
  final Color darkGreen = Color(0xFF2E7D32);
  final Color lightGreen = Color(0xFF81C784);
  final Color accentOrange = Color(0xFFFF8C00);
  final Color earthBrown = Color(0xFF8D6E63);
  final Color skyBlue = Color(0xFF87CEEB);
  final Color whiteSmoke = Color(0xFFF5F5F5);

  List<MarketItem> marketItems = [];

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadMarketData();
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
        .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutBack),
    );

    _fadeController.forward();
    Future.delayed(Duration(milliseconds: 300), () => _slideController.forward());
    Future.delayed(Duration(milliseconds: 600), () => _scaleController.forward());
  }

  void _loadMarketData() {
    setState(() {
      isLoading = true;
    });

    // Sample data
    marketItems = [
      MarketItem(
        id: '1',
        name: selectedLanguage == 'Malayalam' ? 'നെല്ല്' : 'Rice',
        category: 'Grains',
        currentPrice: 2850.0,
        previousPrice: 2800.0,
        unit: selectedLanguage == 'Malayalam' ? 'ക്വിന്റൽ' : 'Quintal',
        market: selectedLanguage == 'Malayalam' ? 'കോട്ടയം മാർക്കറ്റ്' : 'Kottayam Market',
        quality: selectedLanguage == 'Malayalam' ? 'നല്ല' : 'Good',
        lastUpdated: DateTime.now().subtract(Duration(minutes: 15)),
      ),
      MarketItem(
        id: '2',
        name: selectedLanguage == 'Malayalam' ? 'തെങ്ങ്' : 'Coconut',
        category: 'Fruits',
        currentPrice: 25.0,
        previousPrice: 23.5,
        unit: selectedLanguage == 'Malayalam' ? 'ഒരെണ്ണം' : 'Per piece',
        market: selectedLanguage == 'Malayalam' ? 'കോട്ടയം മാർക്കറ്റ്' : 'Kottayam Market',
        quality: selectedLanguage == 'Malayalam' ? 'മികച്ച' : 'Excellent',
        lastUpdated: DateTime.now().subtract(Duration(minutes: 5)),
      ),
      MarketItem(
        id: '3',
        name: selectedLanguage == 'Malayalam' ? 'റബ്ബർ' : 'Rubber',
        category: 'Cash Crops',
        currentPrice: 185.0,
        previousPrice: 190.0,
        unit: selectedLanguage == 'Malayalam' ? 'കിലോ' : 'Per kg',
        market: selectedLanguage == 'Malayalam' ? 'കോട്ടയം മാർക്കറ്റ്' : 'Kottayam Market',
        quality: selectedLanguage == 'Malayalam' ? 'നല്ല' : 'Good',
        lastUpdated: DateTime.now().subtract(Duration(minutes: 30)),
      ),
      MarketItem(
        id: '4',
        name: selectedLanguage == 'Malayalam' ? 'കുരുമുളക്' : 'Black Pepper',
        category: 'Spices',
        currentPrice: 450.0,
        previousPrice: 445.0,
        unit: selectedLanguage == 'Malayalam' ? 'കിലോ' : 'Per kg',
        market: selectedLanguage == 'Malayalam' ? 'ആലപ്പുഴ മാർക്കറ്റ്' : 'Alappuzha Market',
        quality: selectedLanguage == 'Malayalam' ? 'മികച്ച' : 'Excellent',
        lastUpdated: DateTime.now().subtract(Duration(hours: 1)),
      ),
      MarketItem(
        id: '5',
        name: selectedLanguage == 'Malayalam' ? 'ഉള്ളി' : 'Onion',
        category: 'Vegetables',
        currentPrice: 35.0,
        previousPrice: 38.0,
        unit: selectedLanguage == 'Malayalam' ? 'കിലോ' : 'Per kg',
        market: selectedLanguage == 'Malayalam' ? 'കോട്ടയം മാർക്കറ്റ്' : 'Kottayam Market',
        quality: selectedLanguage == 'Malayalam' ? 'ഇടത്തരം' : 'Medium',
        lastUpdated: DateTime.now().subtract(Duration(minutes: 45)),
      ),
      MarketItem(
        id: '6',
        name: selectedLanguage == 'Malayalam' ? 'വാഴപ്പഴം' : 'Banana',
        category: 'Fruits',
        currentPrice: 45.0,
        previousPrice: 42.0,
        unit: selectedLanguage == 'Malayalam' ? 'കിലോ' : 'Per kg',
        market: selectedLanguage == 'Malayalam' ? 'ആലപ്പുഴ മാർക്കറ്റ്' : 'Alappuzha Market',
        quality: selectedLanguage == 'Malayalam' ? 'നല്ല' : 'Good',
        lastUpdated: DateTime.now().subtract(Duration(minutes: 20)),
      ),
    ];

    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  Future<void> _refreshData() async {
    setState(() {
      isLoading = true;
    });

    await Future.delayed(Duration(seconds: 1));

    // Update prices with slight variations
    for (var item in marketItems) {
      double variation = (item.currentPrice * 0.02) * (0.5 - (DateTime.now().millisecond % 100) / 100.0);
      item.previousPrice = item.currentPrice;
      item.currentPrice = item.currentPrice + variation;
      item.lastUpdated = DateTime.now();
    }

    setState(() {
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 10),
            Text(selectedLanguage == 'Malayalam' 
              ? 'വിലകൾ അപ്‌ഡേറ്റ് ചെയ്തു'
              : 'Prices updated'),
          ],
        ),
        backgroundColor: primaryGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  List<MarketItem> get filteredItems {
    List<MarketItem> filtered = marketItems;

    if (selectedCategory != 'All') {
      filtered = filtered.where((item) => item.category == selectedCategory).toList();
    }

    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((item) =>
          item.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          item.market.toLowerCase().contains(searchQuery.toLowerCase())).toList();
    }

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
                      _buildSearchAndFilters(),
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
          onPressed: _refreshData,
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
              : Icon(Icons.refresh, color: Colors.white),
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
                    Icon(Icons.trending_up, color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Text(
                      selectedLanguage == 'Malayalam'
                          ? 'മാർക്കറ്റ് വിലകൾ'
                          : 'Market Prices',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                selectedLanguage == 'Malayalam'
                    ? 'തത്സമയ കാർഷിക വിലകൾ'
                    : 'Live agricultural commodity prices',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              Text(
                selectedLanguage == 'Malayalam'
                    ? 'അവസാനം അപ്‌ഡേറ്റ്: ${DateFormat('HH:mm').format(DateTime.now())}'
                    : 'Last updated: ${DateFormat('HH:mm').format(DateTime.now())}',
                style: TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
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
                    ? 'ചരക്ക് തിരയുക...'
                    : 'Search commodities...',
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
          
          // Category Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _buildCategoryChips(),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCategoryChips() {
    List<String> categories = selectedLanguage == 'Malayalam'
        ? ['എല്ലാം', 'ധാന്യങ്ങൾ', 'പച്ചക്കറികൾ', 'പഴങ്ങൾ', 'സുഗന്ധദ്രവ്യങ്ങൾ', 'നാണ്യവിളകൾ']
        : ['All', 'Grains', 'Vegetables', 'Fruits', 'Spices', 'Cash Crops'];
    
    List<String> englishCategories = ['All', 'Grains', 'Vegetables', 'Fruits', 'Spices', 'Cash Crops'];

    return categories.asMap().entries.map((entry) {
      int index = entry.key;
      String category = entry.value;
      String englishCategory = englishCategories[index];
      bool isSelected = selectedCategory == englishCategory;

      return Padding(
        padding: EdgeInsets.only(right: 10),
        child: GestureDetector(
          onTap: () {
            setState(() {
              selectedCategory = englishCategory;
            });
          },
          child: AnimatedContainer(
            duration: Duration(milliseconds: 300),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? primaryGreen : lightGreen.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? primaryGreen : lightGreen,
                width: 1,
              ),
            ),
            child: Text(
              category,
              style: TextStyle(
                color: isSelected ? Colors.white : darkGreen,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      );
    }).toList();
  }

  Widget _buildContent() {
    if (isLoading && marketItems.isEmpty) {
      return _buildLoadingState();
    }

    if (filteredItems.isEmpty) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: _refreshData,
      color: primaryGreen,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 20),
        itemCount: filteredItems.length,
        itemBuilder: (context, index) {
          final item = filteredItems[index];
          return AnimatedContainer(
            duration: Duration(milliseconds: 300 + (index * 100)),
            margin: EdgeInsets.only(bottom: 15),
            child: _buildMarketCard(item, index),
          );
        },
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'Assets/Animations/loading_market.json',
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
                ? 'വിലകൾ ലോഡ് ചെയ്യുന്നു...'
                : 'Loading prices...',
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 100,
            color: earthBrown.withOpacity(0.5),
          ),
          SizedBox(height: 20),
          Text(
            selectedLanguage == 'Malayalam'
                ? 'ചരക്കുകൾ കണ്ടെത്തിയില്ല'
                : 'No commodities found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: earthBrown,
            ),
          ),
          SizedBox(height: 10),
          Text(
            selectedLanguage == 'Malayalam'
                ? 'ഫിൽട്ടറുകൾ മാറ്റി വീണ്ടും ശ്രമിക്കുക'
                : 'Try changing your filters',
            style: TextStyle(
              color: earthBrown.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarketCard(MarketItem item, int index) {
    double priceChange = item.currentPrice - item.previousPrice;
    double percentageChange = (priceChange / item.previousPrice) * 100;
    bool isPriceUp = priceChange > 0;
    bool isPriceDown = priceChange < 0;

    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 600 + (index * 200)),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: GestureDetector(
              onTap: () => _showItemDetails(item),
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
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Header Row
                      Row(
                        children: [
                          // Item Icon
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: primaryGreen.withOpacity(0.1),
                              border: Border.all(color: primaryGreen.withOpacity(0.3)),
                            ),
                            child: Icon(
                              _getCategoryIcon(item.category),
                              color: primaryGreen,
                              size: 30,
                            ),
                          ),
                          
                          SizedBox(width: 15),
                          
                          // Item Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: darkGreen,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  item.category,
                                  style: TextStyle(
                                    color: earthBrown,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Row(
                                  children: [
                                    Icon(Icons.location_on, size: 14, color: skyBlue),
                                    SizedBox(width: 3),
                                    Expanded(
                                      child: Text(
                                        item.market,
                                        style: TextStyle(color: skyBlue, fontSize: 12),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          
                          // Quality Badge
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: _getQualityColor(item.quality).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: _getQualityColor(item.quality).withOpacity(0.3)),
                            ),
                            child: Text(
                              item.quality,
                              style: TextStyle(
                                color: _getQualityColor(item.quality),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      
                      SizedBox(height: 15),
                      
                      // Price Information
                      Container(
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: whiteSmoke,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            // Current Price
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    selectedLanguage == 'Malayalam' ? 'നിലവിലെ വില' : 'Current Price',
                                    style: TextStyle(
                                      color: earthBrown,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Row(
                                    children: [
                                      Text(
                                        '₹${item.currentPrice.toStringAsFixed(item.currentPrice < 100 ? 1 : 0)}',
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: darkGreen,
                                        ),
                                      ),
                                      Text(
                                        ' / ${item.unit}',
                                        style: TextStyle(
                                          color: earthBrown,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            
                            // Price Change
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isPriceUp ? Icons.trending_up : 
                                      isPriceDown ? Icons.trending_down : Icons.trending_flat,
                                      color: isPriceUp ? primaryGreen : 
                                            isPriceDown ? Colors.red : earthBrown,
                                      size: 20,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      '${isPriceUp ? '+' : ''}${priceChange.toStringAsFixed(1)}',
                                      style: TextStyle(
                                        color: isPriceUp ? primaryGreen : 
                                              isPriceDown ? Colors.red : earthBrown,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  '${isPriceUp ? '+' : ''}${percentageChange.toStringAsFixed(1)}%',
                                  style: TextStyle(
                                    color: isPriceUp ? primaryGreen : 
                                          isPriceDown ? Colors.red : earthBrown,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      
                      SizedBox(height: 10),
                      
                      // Footer
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.access_time, size: 14, color: earthBrown.withOpacity(0.7)),
                              SizedBox(width: 5),
                              Text(
                                _getTimeAgo(item.lastUpdated),
                                style: TextStyle(
                                  color: earthBrown.withOpacity(0.7),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () => _showItemDetails(item),
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: accentOrange.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Text(
                                selectedLanguage == 'Malayalam' ? 'വിവരങ്ങൾ' : 'Details',
                                style: TextStyle(
                                  color: accentOrange,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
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
          ),
        );
      },
    );
  }

  void _showItemDetails(MarketItem item) {
    double priceChange = item.currentPrice - item.previousPrice;
    double percentageChange = (priceChange / item.previousPrice) * 100;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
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
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white.withOpacity(0.2),
                    ),
                    child: Icon(
                      _getCategoryIcon(item.category),
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          item.market,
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
            
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Price Section
                    _buildDetailSection(
                      selectedLanguage == 'Malayalam' ? 'വില വിവരങ്ങൾ' : 'Price Information',
                      [
                        _buildDetailRow(
                          selectedLanguage == 'Malayalam' ? 'നിലവിലെ വില' : 'Current Price',
                          '₹${item.currentPrice.toStringAsFixed(item.currentPrice < 100 ? 1 : 0)} / ${item.unit}',
                          primaryGreen,
                        ),
                        _buildDetailRow(
                          selectedLanguage == 'Malayalam' ? 'മുൻ വില' : 'Previous Price',
                          '₹${item.previousPrice.toStringAsFixed(item.previousPrice < 100 ? 1 : 0)} / ${item.unit}',
                          earthBrown,
                        ),
                        _buildDetailRow(
                          selectedLanguage == 'Malayalam' ? 'മാറ്റം' : 'Change',
                          '${priceChange > 0 ? '+' : ''}₹${priceChange.toStringAsFixed(1)} (${priceChange > 0 ? '+' : ''}${percentageChange.toStringAsFixed(1)}%)',
                          priceChange > 0 ? primaryGreen : priceChange < 0 ? Colors.red : earthBrown,
                        ),
                      ],
                    ),
                    
                    SizedBox(height: 20),
                    
                    // Market Section
                    _buildDetailSection(
                      selectedLanguage == 'Malayalam' ? 'മാർക്കറ്റ് വിവരങ്ങൾ' : 'Market Information',
                      [
                        _buildDetailRow(
                          selectedLanguage == 'Malayalam' ? 'മാർക്കറ്റ്' : 'Market',
                          item.market,
                          skyBlue,
                        ),
                        _buildDetailRow(
                          selectedLanguage == 'Malayalam' ? 'ഗുണനിലവാരം' : 'Quality',
                          item.quality,
                          _getQualityColor(item.quality),
                        ),
                        _buildDetailRow(
                          selectedLanguage == 'Malayalam' ? 'വിഭാഗം' : 'Category',
                          item.category,
                          earthBrown,
                        ),
                        _buildDetailRow(
                          selectedLanguage == 'Malayalam' ? 'അവസാനം അപ്‌ഡേറ്റ്' : 'Last Updated',
                          _getTimeAgo(item.lastUpdated),
                          earthBrown,
                        ),
                      ],
                    ),
                    
                    SizedBox(height: 30),
                    
                    // Action Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _setUpPriceAlert(item),
                        icon: Icon(Icons.notifications, color: Colors.white),
                        label: Text(
                          selectedLanguage == 'Malayalam' ? 'വില അലേർട്ട് സജ്ജീകരിക്കുക' : 'Set Price Alert',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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
      ),
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: darkGreen,
          ),
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: primaryGreen.withOpacity(0.1),
                blurRadius: 5,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, Color valueColor) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: earthBrown,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  void _setUpPriceAlert(MarketItem item) {
    Navigator.pop(context);
    TextEditingController alertPriceController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.notifications, color: accentOrange),
            SizedBox(width: 10),
            Text(
              selectedLanguage == 'Malayalam' ? 'വില അലേർട്ട്' : 'Price Alert',
              style: TextStyle(color: darkGreen),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${selectedLanguage == 'Malayalam' ? 'ചരക്ക്' : 'Commodity'}: ${item.name}',
              style: TextStyle(fontWeight: FontWeight.bold, color: darkGreen),
            ),
            SizedBox(height: 15),
            TextField(
              controller: alertPriceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: selectedLanguage == 'Malayalam' ? 'അലേർട്ട് വില' : 'Alert Price',
                hintText: selectedLanguage == 'Malayalam' ? 'വില നൽകുക' : 'Enter price',
                prefixText: '₹',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: primaryGreen, width: 2),
                ),
              ),
            ),
            SizedBox(height: 10),
            Text(
              selectedLanguage == 'Malayalam' 
                ? 'നിലവിലെ വില: ₹${item.currentPrice.toStringAsFixed(1)}'
                : 'Current Price: ₹${item.currentPrice.toStringAsFixed(1)}',
              style: TextStyle(
                color: earthBrown,
                fontSize: 12,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              selectedLanguage == 'Malayalam' ? 'റദ്ദാക്കുക' : 'Cancel',
              style: TextStyle(color: earthBrown),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.white),
                      SizedBox(width: 10),
                      Text(selectedLanguage == 'Malayalam'
                        ? 'വില അലേർട്ട് സജ്ജീകരിച്ചു'
                        : 'Price alert set successfully'),
                    ],
                  ),
                  backgroundColor: primaryGreen,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: accentOrange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              selectedLanguage == 'Malayalam' ? 'സജ്ജീകരിക്കുക' : 'Set Alert',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'grains': return Icons.grass;
      case 'vegetables': return Icons.eco;
      case 'fruits': return Icons.apple;
      case 'spices': return Icons.local_florist;
      case 'cash crops': return Icons.monetization_on;
      default: return Icons.agriculture;
    }
  }

  Color _getQualityColor(String quality) {
    String lowerQuality = quality.toLowerCase();
    if (lowerQuality.contains('excellent') || quality.contains('മികച്ച')) {
      return primaryGreen;
    } else if (lowerQuality.contains('good') || quality.contains('നല്ല')) {
      return skyBlue;
    } else if (lowerQuality.contains('medium') || quality.contains('ഇടത്തരം')) {
      return accentOrange;
    } else {
      return earthBrown;
    }
  }

  String _getTimeAgo(DateTime dateTime) {
    final Duration difference = DateTime.now().difference(dateTime);
    
    if (difference.inMinutes < 1) {
      return selectedLanguage == 'Malayalam' ? 'ഇപ്പോൾ' : 'Just now';
    } else if (difference.inMinutes < 60) {
      return selectedLanguage == 'Malayalam' 
        ? '${difference.inMinutes} മിനിറ്റ് മുമ്പ്'
        : '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return selectedLanguage == 'Malayalam' 
        ? '${difference.inHours} മണിക്കൂർ മുമ്പ്'
        : '${difference.inHours}h ago';
    } else {
      return selectedLanguage == 'Malayalam' 
        ? '${difference.inDays} ദിവസം മുമ്പ്'
        : '${difference.inDays}d ago';
    }
  }
}

// Simple Data Model
class MarketItem {
  final String id;
  final String name;
  final String category;
  double currentPrice;
  double previousPrice;
  final String unit;
  final String market;
  final String quality;
  DateTime lastUpdated;

  MarketItem({
    required this.id,
    required this.name,
    required this.category,
    required this.currentPrice,
    required this.previousPrice,
    required this.unit,
    required this.market,
    required this.quality,
    required this.lastUpdated,
  });
}