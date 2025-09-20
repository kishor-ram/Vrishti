import 'package:digiofficer/features/govt_scheme/schemedetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';

class GovtSchemesPage extends StatefulWidget {
  const GovtSchemesPage({Key? key}) : super(key: key);

  @override
  State<GovtSchemesPage> createState() => _GovtSchemesPageState();
}

class _GovtSchemesPageState extends State<GovtSchemesPage>
    with TickerProviderStateMixin {
  // Color theme
  static const Color primaryGreen = Color(0xFF4CAF50);
  static const Color darkGreen = Color(0xFF2E7D32);
  static const Color lightGreen = Color(0xFF81C784);
  static const Color accentOrange = Color(0xFFFF8C00);
  static const Color earthBrown = Color(0xFF8D6E63);
  static const Color skyBlue = Color(0xFF87CEEB);
  static const Color whiteSmoke = Color(0xFFF5F5F5);

  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _searchQuery = '';
  
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final List<String> _categories = [
    'All',
    'Subsidies',
    'Insurance',
    'Loans',
    'Technology',
    'Training'
  ];

  final List<GovtScheme> _allSchemes = [
    GovtScheme(
      id: '1',
      title: 'PM-KISAN Samman Nidhi',
      subtitle: 'Direct Income Support',
      description: 'Financial benefit of ₹6000 per year in three equal installments to all eligible farmer families.',
      category: 'Subsidies',
      eligibility: ['Small & marginal farmers', 'Land holding up to 2 hectares', 'Valid Aadhaar card'],
      benefits: ['₹2000 every 4 months', 'Direct bank transfer', 'No middlemen'],
      documents: ['Aadhaar Card', 'Bank Account Details', 'Land Records', 'Mobile Number'],
      applicationProcess: [
        'Visit PM-KISAN portal',
        'Enter Aadhaar number',
        'Fill farmer details',
        'Upload documents',
        'Submit application'
      ],
      amount: '₹6,000/year',
      icon: Icons.monetization_on_rounded,
      color: primaryGreen,
      isActive: true,
      deadline: '31 March 2025',
    ),
    GovtScheme(
      id: '2',
      title: 'Pradhan Mantri Fasal Bima Yojana',
      subtitle: 'Crop Insurance Scheme',
      description: 'Comprehensive insurance coverage against crop failure due to natural calamities, pests & diseases.',
      category: 'Insurance',
      eligibility: ['All farmers', 'Landowner/tenant farmers', 'Sharecroppers'],
      benefits: ['Up to ₹2 lakh coverage', 'Low premium rates', 'Quick claim settlement'],
      documents: ['Aadhaar Card', 'Bank Account', 'Land Documents', 'Crop Details'],
      applicationProcess: [
        'Visit nearest bank/CSC',
        'Fill application form',
        'Pay premium amount',
        'Get policy document',
        'SMS confirmation'
      ],
      amount: '2% of Sum Insured',
      icon: Icons.shield_rounded,
      color: skyBlue,
      isActive: true,
      deadline: '31 July 2025',
    ),
    GovtScheme(
      id: '3',
      title: 'Kisan Credit Card (KCC)',
      subtitle: 'Agricultural Credit',
      description: 'Easy access to adequate and timely credit support for comprehensive credit needs.',
      category: 'Loans',
      eligibility: ['All farmers', 'SHG members', 'Tenant farmers', 'Sharecroppers'],
      benefits: ['Flexible repayment', 'Lower interest rates', 'No collateral for small loans'],
      documents: ['Application Form', 'Identity Proof', 'Address Proof', 'Land Documents'],
      applicationProcess: [
        'Visit bank branch',
        'Submit application',
        'Document verification',
        'Credit assessment',
        'Card issuance'
      ],
      amount: 'Up to ₹3 Lakhs',
      icon: Icons.credit_card_rounded,
      color: accentOrange,
      isActive: true,
      deadline: 'Ongoing',
    ),
    GovtScheme(
      id: '4',
      title: 'Sub-Mission on Agricultural Mechanization',
      subtitle: 'Modern Equipment Subsidy',
      description: 'Financial assistance for purchase of agricultural machinery and equipment.',
      category: 'Technology',
      eligibility: ['Small farmers: 50% subsidy', 'Other farmers: 40% subsidy', 'Valid documents required'],
      benefits: ['50-80% subsidy', 'Modern equipment access', 'Increased productivity'],
      documents: ['Farmer Registration', 'Aadhaar Card', 'Bank Account', 'Land Records'],
      applicationProcess: [
        'Online registration',
        'Select machinery',
        'Document upload',
        'Approval process',
        'Purchase & subsidy'
      ],
      amount: 'Up to ₹5 Lakhs',
      icon: Icons.precision_manufacturing_rounded,
      color: earthBrown,
      isActive: true,
      deadline: '15 March 2025',
    ),
    GovtScheme(
      id: '5',
      title: 'Rashtriya Krishi Vikas Yojana',
      subtitle: 'Agricultural Development',
      description: 'Comprehensive development of agriculture and allied sectors to achieve 4% annual growth.',
      category: 'Training',
      eligibility: ['All farmers', 'Agricultural entrepreneurs', 'FPOs & SHGs'],
      benefits: ['Technical training', 'Infrastructure development', 'Market linkages'],
      documents: ['Registration Certificate', 'Project Proposal', 'Financial Documents'],
      applicationProcess: [
        'Prepare project proposal',
        'Submit to district collector',
        'Technical evaluation',
        'Approval & funding',
        'Implementation'
      ],
      amount: 'Project based',
      icon: Icons.school_rounded,
      color: lightGreen,
      isActive: true,
      deadline: '30 June 2025',
    ),
    GovtScheme(
      id: '6',
      title: 'Organic Farming Promotion',
      subtitle: 'Chemical-free Agriculture',
      description: 'Support for transition to organic farming methods and certification assistance.',
      category: 'Subsidies',
      eligibility: ['Individual farmers', 'Farmer groups', 'Organic farming interest'],
      benefits: ['Certification support', '25% input subsidy', 'Premium prices'],
      documents: ['Land Records', 'Soil Health Card', 'Bank Details', 'Group Certificate'],
      applicationProcess: [
        'Join farmer group',
        'Training program',
        'Transition period',
        'Certification process',
        'Market linkage'
      ],
      amount: '₹20,000/hectare',
      icon: Icons.eco_rounded,
      color: primaryGreen,
      isActive: true,
      deadline: '31 December 2024',
    ),
  ];

  List<GovtScheme> get _filteredSchemes {
    List<GovtScheme> filtered = _allSchemes.where((scheme) {
      bool matchesCategory = _selectedCategory == 'All' || scheme.category == _selectedCategory;
      bool matchesSearch = _searchQuery.isEmpty || 
          scheme.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          scheme.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          scheme.category.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch && scheme.isActive;
    }).toList();
    return filtered;
  }

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteSmoke,
      appBar: AppBar(
        title: const Text('Government Schemes', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Column(
            children: [
              // Header Section
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryGreen, lightGreen],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Explore Benefits',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Discover government schemes designed for farmers',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 80,
                            height: 80,
                            child: Lottie.network(
                              'https://assets1.lottiefiles.com/packages/lf20_9wpyhdzo.json',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Search Bar
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: _buildSearchBar(),
                    ),
                    
                    // Category Chips
                    Container(
                      height: 60,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: _categories.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: _buildCategoryChip(_categories[index]),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              
              // Schemes List
              Expanded(
                child: _filteredSchemes.isEmpty 
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _filteredSchemes.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _buildSchemeCard(_filteredSchemes[index], index),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: 'Search schemes...',
          prefixIcon: Icon(Icons.search_rounded, color: primaryGreen),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                  icon: Icon(Icons.clear_rounded, color: Colors.grey[600]),
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String category) {
    bool isSelected = _selectedCategory == category;
    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = category),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white,
            width: 1,
          ),
        ),
        child: Text(
          category,
          style: TextStyle(
            color: isSelected ? primaryGreen : Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildSchemeCard(GovtScheme scheme, int index) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 300 + (index * 100)),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 50 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: GestureDetector(
              onTap: () => _navigateToSchemeDetails(scheme),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header with icon and category
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [scheme.color.withOpacity(0.1), scheme.color.withOpacity(0.05)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: scheme.color,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              scheme.icon,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        scheme.title,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: scheme.color.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        scheme.category,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: scheme.color,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  scheme.subtitle,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Content
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            scheme.description,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.4,
                              color: Colors.black54,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 16),
                          
                          // Benefits row
                          Row(
                            children: [
                              Icon(Icons.currency_rupee, size: 16, color: primaryGreen),
                              const SizedBox(width: 4),
                              Text(
                                'Amount: ',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                              Text(
                                scheme.amount,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const Spacer(),
                              Icon(Icons.schedule, size: 16, color: accentOrange),
                              const SizedBox(width: 4),
                              Text(
                                scheme.deadline,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: accentOrange,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          
                          // Action button
                          Container(
                            width: double.infinity,
                            height: 45,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [scheme.color, scheme.color.withOpacity(0.8)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ElevatedButton(
                              onPressed: () => _navigateToSchemeDetails(scheme),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    'View Details & Apply',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 150,
            height: 150,
            child: Lottie.network(
              'https://assets4.lottiefiles.com/packages/lf20_E2w5A6.json',
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No schemes found',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or category filter',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _selectedCategory = 'All';
                _searchQuery = '';
                _searchController.clear();
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryGreen,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Clear Filters', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _navigateToSchemeDetails(GovtScheme scheme) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SchemeDetailsPage(scheme: scheme),
      ),
    );
  }
}
class GovtScheme {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String category;
  final List<String> eligibility;
  final List<String> benefits;
  final List<String> documents;
  final List<String> applicationProcess;
  final String amount;
  final IconData icon;
  final Color color;
  final bool isActive;
  final String deadline;

  GovtScheme({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.category,
    required this.eligibility,
    required this.benefits,
    required this.documents,
    required this.applicationProcess,
    required this.amount,
    required this.icon,
    required this.color,
    required this.isActive,
    required this.deadline,
  });
}

