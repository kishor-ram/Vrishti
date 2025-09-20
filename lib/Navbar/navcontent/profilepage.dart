import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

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

class FarmerProfilePage extends StatefulWidget {
  const FarmerProfilePage({super.key});

  @override
  State<FarmerProfilePage> createState() => _FarmerProfilePageState();
}

class _FarmerProfilePageState extends State<FarmerProfilePage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  bool _isEditing = false;
  final String _profileImageUrl = '';
  
  final TextEditingController _nameController = TextEditingController(text: 'Kishor R');
  final TextEditingController _phoneController = TextEditingController(text: '+91 98765 43210');
  final TextEditingController _emailController = TextEditingController(text: 'Kishor@gmail.com');
  final TextEditingController _addressController = TextEditingController(text: 'Neerazhi House, Near Thodu PalamEdakkara Road ');
  final TextEditingController _districtController = TextEditingController(text: 'Malappuram');
  final TextEditingController _stateController = TextEditingController(text: 'Kerala');
  final TextEditingController _pincodeController = TextEditingController(text: '342603');
  final TextEditingController _farmSizeController = TextEditingController(text: '5.2');
  final TextEditingController _mainCropsController = TextEditingController(text: 'Wheat, Cotton, Bajra');
  final TextEditingController _experienceController = TextEditingController(text: '15');
  final TextEditingController _languageController = TextEditingController(text: 'Malayalam, Tamil, English');
  
  String _farmerCategory = 'Small Farmer';
  String _farmingType = 'Traditional';
  String _irrigationSource = 'Borewell';
  
  final List<String> _farmerCategories = ['Marginal Farmer', 'Small Farmer', 'Semi-Medium Farmer', 'Medium Farmer', 'Large Farmer'];
  final List<String> _farmingTypes = ['Traditional', 'Organic', 'Mixed', 'Commercial'];
  final List<String> _irrigationSources = ['Rain-fed', 'Borewell', 'Canal', 'Pond', 'River'];

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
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

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutBack,
    ));
  }

  void _startAnimations() {
    _fadeController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      _slideController.forward();
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _districtController.dispose();
    _stateController.dispose();
    _pincodeController.dispose();
    _farmSizeController.dispose();
    _mainCropsController.dispose();
    _experienceController.dispose();
    _languageController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
    });
    HapticFeedback.lightImpact();
  }

  void _saveProfile() {
   
    setState(() {
      _isEditing = false;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Profile updated successfully!'),
        backgroundColor: KrishiColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
    HapticFeedback.mediumImpact();
  }

  Widget _buildProfileImage() {
    return Center(
      child: Stack(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: KrishiColors.primaryGreen, width: 4),
              boxShadow: [
                BoxShadow(
                  color: KrishiColors.primaryGreen.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(60),
              child: _profileImageUrl.isEmpty
                  ? Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [KrishiColors.primaryGreen, KrishiColors.darkGreen],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 60,
                        color: Colors.white,
                      ),
                    )
                  : Image.network(
                      _profileImageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [KrishiColors.primaryGreen, KrishiColors.darkGreen],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: const Icon(
                            Icons.person,
                            size: 60,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
            ),
          ),
          if (_isEditing)
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: () {
                  
                  HapticFeedback.lightImpact();
                },
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: KrishiColors.accentOrange,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  color: KrishiColors.primaryGreen,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: KrishiColors.darkText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: KrishiColors.darkText,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            enabled: _isEditing,
            style: TextStyle(
              fontSize: 16,
              color: _isEditing ? KrishiColors.darkText : KrishiColors.lightText,
            ),
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: KrishiColors.primaryGreen, size: 20),
              filled: true,
              fillColor: _isEditing ? Colors.white : Colors.grey.shade50,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: KrishiColors.primaryGreen, width: 2),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade200),
              ),
            ),
          ),
        ],
      ),
    );
  }
Widget _buildDropdownField({
  required String label,
  required String value,
  required List<String> items,
  required IconData icon,
  required Function(String?) onChanged,
}) {
  return AnimatedSwitcher(
    duration: const Duration(milliseconds: 300),
    transitionBuilder: (child, anim) =>
        FadeTransition(opacity: anim, child: child),
    child: !_isEditing
        ? _buildReadOnlyDropdown(label, value, icon) // view mode
        : _buildEditableDropdown(label, value, items, icon, onChanged), // edit mode
  );
}

Widget _buildReadOnlyDropdown(String label, String value, IconData icon) {
  return Padding(
    key: const ValueKey('readonly'),
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: KrishiColors.darkText)),
        const SizedBox(height: 8),
        InputDecorator(
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: KrishiColors.primaryGreen, size: 20),
            filled: true,
            fillColor: Colors.grey.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
          child: Text(value,
              style: TextStyle(color: KrishiColors.darkText, fontSize: 16)),
        ),
      ],
    ),
  );
}

Widget _buildEditableDropdown(String label, String? value,
    List<String> items, IconData icon, Function(String?) onChanged) {
  return Padding(
    key: const ValueKey('editable'),
    padding: const EdgeInsets.only(bottom: 16),
    child: _animatedCustomDropdown(
      label: label,
      hint: 'Select $label',
      items: items,
      selectedValue: value,
      icon: icon,
      onChanged: onChanged,
    ),
  );
}
Widget _animatedCustomDropdown({
  required String label,
  required String hint,
  required List<String> items,
  String? selectedValue,
  required IconData icon,
  required Function(String?) onChanged,
}) {
  return Stack(
    children: [
      AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: SizedBox(
          width: double.infinity,
          child: CustomDropdown<String>(
            closedHeaderPadding:
                const EdgeInsets.only(top: 25, bottom: 13, left: 48, right: 19),
            expandedHeaderPadding:
                const EdgeInsets.only(top: 25, bottom: 13, left: 48, right: 19),
            hintText: hint,
            items: items,
            initialItem: selectedValue,
            onChanged: onChanged,
            decoration: CustomDropdownDecoration(
              closedFillColor: Colors.transparent,
              expandedFillColor: Colors.white,
              closedBorderRadius: BorderRadius.circular(12),
              expandedBorderRadius: BorderRadius.circular(12),
              closedBorder:
                  Border.all(color: Colors.grey, width: 1),
              expandedBorder:
                  Border.all(color: KrishiColors.primaryGreen, width: 1),
              closedSuffixIcon: const Icon(Icons.keyboard_arrow_down),
              expandedSuffixIcon: const Icon(Icons.keyboard_arrow_up),
              headerStyle:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              listItemStyle:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ),
      Positioned(
        left: 46,
        top: 7,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          color: Colors.white,
          child: Text(
            label,
            style: const TextStyle(
                fontSize: 12, color: Color.fromARGB(255, 105, 105, 105)),
          ),
        ),
      ),
      Positioned(
        left: 14,
        top: 24,
        child:
            Icon(icon, color: KrishiColors.primaryGreen, size: 20),
      ),
    ],
  );
}


  Widget _buildStatsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [KrishiColors.primaryGreen, KrishiColors.darkGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: KrishiColors.primaryGreen.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Farming Overview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  icon: Icons.landscape,
                  value: '${_farmSizeController.text} Acres',
                  label: 'Farm Size',
                ),
              ),
              Container(width: 1, height: 40, color: Colors.white.withOpacity(0.3)),
              Expanded(
                child: _buildStatItem(
                  icon: Icons.timeline,
                  value: '${_experienceController.text} Years',
                  label: 'Experience',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  icon: Icons.category,
                  value: _farmerCategory.split(' ').first,
                  label: 'Category',
                ),
              ),
              Container(width: 1, height: 40, color: Colors.white.withOpacity(0.3)),
              Expanded(
                child: _buildStatItem(
                  icon: Icons.water_drop,
                  value: _irrigationSource,
                  label: 'Irrigation',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: KrishiColors.whiteSmoke,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          'Farmer Profile',
          style: TextStyle(
            color: KrishiColors.darkText,
            fontWeight: FontWeight.bold,
          ),
        ),
       actions: [
  IconButton(
    onPressed: _isEditing ? _saveProfile : _toggleEdit,
    icon: AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: Icon(
        _isEditing ? Icons.save : Icons.edit,
        key: ValueKey(_isEditing),
        color: KrishiColors.primaryGreen,
      ),
    ),
  ),
  if (_isEditing)
    IconButton(
      onPressed: _toggleEdit,
      icon: const Icon(Icons.close, color: KrishiColors.error),
    ),
  IconButton(
    tooltip: 'Logout',
   onPressed: () async {
  final confirm = await Get.dialog<bool>(
    AlertDialog(
      title: const Text('Logout'),
      content: const Text('Are you sure you want to log out?'),
      actions: [
        TextButton(onPressed: () => Get.back(result: false), child: const Text('Cancel')),
        TextButton(onPressed: () => Get.back(result: true), child: const Text('Logout')),
      ],
    ),
  );

  if (confirm == true) {
    await FirebaseAuth.instance.signOut(); 
  }
},
    icon: const Icon(Icons.logout, color: Colors.red),
  ),
],

      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? size.width * 0.1 : 20,
              vertical: 20,
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildProfileImage(),
                      const SizedBox(height: 20),
                      Text(
                        _nameController.text,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: KrishiColors.darkText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: KrishiColors.lightGreen.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _farmerCategory,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: KrishiColors.darkGreen,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Stats Overview
                _buildStatsCard(),
                const SizedBox(height: 24),

                // Personal Information
                _buildInfoCard(
                  'Personal Information',
                  [
                    _buildInfoField(
                      label: 'Full Name',
                      controller: _nameController,
                      icon: Icons.person,
                    ),
                    _buildInfoField(
                      label: 'Mobile Number',
                      controller: _phoneController,
                      icon: Icons.phone,
                      keyboardType: TextInputType.phone,
                    ),
                    _buildInfoField(
                      label: 'Email Address',
                      controller: _emailController,
                      icon: Icons.email,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    _buildInfoField(
                      label: 'Languages Known',
                      controller: _languageController,
                      icon: Icons.language,
                    ),
                  ],
                ),

                // Location Information
                _buildInfoCard(
                  'Location Details',
                  [
                    _buildInfoField(
                      label: 'Address',
                      controller: _addressController,
                      icon: Icons.location_on,
                      maxLines: 2,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoField(
                            label: 'District',
                            controller: _districtController,
                            icon: Icons.location_city,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildInfoField(
                            label: 'State',
                            controller: _stateController,
                            icon: Icons.map,
                          ),
                        ),
                      ],
                    ),
                    _buildInfoField(
                      label: 'Pin Code',
                      controller: _pincodeController,
                      icon: Icons.pin_drop,
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),

                _buildInfoCard(
                  'Farming Details',
                  [
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoField(
                            label: 'Farm Size (Acres)',
                            controller: _farmSizeController,
                            icon: Icons.landscape,
                            keyboardType: TextInputType.numberWithOptions(decimal: true),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildInfoField(
                            label: 'Experience (Years)',
                            controller: _experienceController,
                            icon: Icons.timeline,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    _buildDropdownField(
                      label: 'Farmer Category',
                      value: _farmerCategory,
                      items: _farmerCategories,
                      icon: Icons.category,
                      onChanged: (value) {
                        setState(() {
                          _farmerCategory = value!;
                        });
                      },
                    ),
                    _buildDropdownField(
                      label: 'Farming Type',
                      value: _farmingType,
                      items: _farmingTypes,
                      icon: Icons.eco,
                      onChanged: (value) {
                        setState(() {
                          _farmingType = value!;
                        });
                      },
                    ),
                    _buildDropdownField(
                      label: 'Irrigation Source',
                      value: _irrigationSource,
                      items: _irrigationSources,
                      icon: Icons.water_drop,
                      onChanged: (value) {
                        setState(() {
                          _irrigationSource = value!;
                        });
                      },
                    ),
                    _buildInfoField(
                      label: 'Main Crops',
                      controller: _mainCropsController,
                      icon: Icons.grass,
                      maxLines: 2,
                    ),
                  ],
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }
}