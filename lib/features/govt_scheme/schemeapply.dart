

import 'package:digiofficer/features/govt_scheme/govtschemes.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SchemeApplicationPage extends StatefulWidget {
  final GovtScheme scheme;

  const SchemeApplicationPage({super.key, required this.scheme});

  @override
  State<SchemeApplicationPage> createState() => _SchemeApplicationPageState();
}

class _SchemeApplicationPageState extends State<SchemeApplicationPage>
    with TickerProviderStateMixin {
  static const Color primaryGreen = Color(0xFF4CAF50);
  static const Color darkGreen = Color(0xFF2E7D32);
  static const Color lightGreen = Color(0xFF81C784);
  static const Color accentOrange = Color(0xFFFF8C00);
  static const Color earthBrown = Color(0xFF8D6E63);
  static const Color skyBlue = Color(0xFF87CEEB);
  static const Color whiteSmoke = Color(0xFFF5F5F5);

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _aadhaarController = TextEditingController();
  final _addressController = TextEditingController();
  final _bankAccountController = TextEditingController();
  final _ifscController = TextEditingController();

  bool _isSubmitting = false;
  int _currentStep = 0;
  
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _aadhaarController.dispose();
    _addressController.dispose();
    _bankAccountController.dispose();
    _ifscController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteSmoke,
      appBar: AppBar(
        title: const Text('Apply for Scheme', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: widget.scheme.color,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            _buildProgressHeader(),
            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSchemeInfoCard(),
                      const SizedBox(height: 24),
                      
                      _buildFormStep(),
                      const SizedBox(height: 32),
                      
                      _buildNavigationButtons(),
                      const SizedBox(height: 16)
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressHeader() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [widget.scheme.color, widget.scheme.color.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStepIndicator(0, 'Personal', Icons.person_rounded),
              _buildStepConnector(),
              _buildStepIndicator(1, 'Documents', Icons.description_rounded),
              _buildStepConnector(),
              _buildStepIndicator(2, 'Review', Icons.check_circle_rounded),
            ],
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: (_currentStep + 1) / 3,
            backgroundColor: Colors.white.withOpacity(0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            minHeight: 4,
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(int step, String label, IconData icon) {
    bool isActive = step <= _currentStep;
    bool isCurrent = step == _currentStep;
    
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.white.withOpacity(0.3),
            shape: BoxShape.circle,
            border: isCurrent ? Border.all(color: Colors.white, width: 3) : null,
          ),
          child: Icon(
            icon,
            color: isActive ? widget.scheme.color : Colors.white,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildStepConnector() {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(1),
        ),
      ),
    );
  }

  Widget _buildSchemeInfoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: widget.scheme.color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              widget.scheme.icon,
              color: widget.scheme.color,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.scheme.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Benefit: ${widget.scheme.amount}',
                  style: TextStyle(
                    fontSize: 14,
                    color: widget.scheme.color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormStep() {
    switch (_currentStep) {
      case 0:
        return _buildPersonalInfoStep();
      case 1:
        return _buildDocumentsStep();
      case 2:
        return _buildReviewStep();
      default:
        return _buildPersonalInfoStep();
    }
  }
Widget _buildPersonalInfoStep() {
  return _buildStepCard(
    'Personal Information',
    Icons.person_rounded,
    [
      _buildTextField(
        controller: _nameController,
        label: 'Full Name',
        hint: 'Enter your full name as per Aadhaar',
        icon: Icons.person_outline_rounded,
        validator: (value) =>
            value?.isEmpty ?? true ? 'Please enter your name' : null,
      ),
      const SizedBox(height: 16),

      _buildTextField(
        controller: _phoneController,
        label: 'Mobile Number',
        hint: 'Enter 10-digit mobile number',
        icon: Icons.phone_rounded,
        keyboardType: TextInputType.phone,
        validator: (value) {
          if (value?.isEmpty ?? true) {
            return 'Please enter mobile number';
          }
          if (!RegExp(r'^[0-9]{10}$').hasMatch(value!)) {
            return 'Please enter valid 10-digit number';
          }
          return null;
        },
      ),
      const SizedBox(height: 16),

      _buildTextField(
        controller: _emailController,
        label: 'Email Address',
        hint: 'Enter your email address',
        icon: Icons.email_rounded,
        keyboardType: TextInputType.emailAddress,
        validator: (value) {
          if (value?.isEmpty ?? true) {
            return 'Please enter email address';
          }
          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
              .hasMatch(value!)) {
            return 'Please enter valid email address';
          }
          return null;
        },
      ),
      const SizedBox(height: 16),

      _buildTextField(
        controller: _aadhaarController,
        label: 'Aadhaar Number',
        hint: 'Enter 12-digit Aadhaar number',
        icon: Icons.credit_card_rounded,
        keyboardType: TextInputType.number,
        validator: (value) {
          if (value?.isEmpty ?? true) {
            return 'Please enter Aadhaar number';
          }
          if (!RegExp(r'^[0-9]{12}$').hasMatch(value!)) {
            return 'Please enter valid 12-digit Aadhaar number';
          }
          return null;
        },
      ),
      const SizedBox(height: 16),

      _buildTextField(
        controller: _addressController,
        label: 'Address',
        hint: 'Enter your complete address',
        icon: Icons.location_on_rounded,
        maxLines: 3,
        validator: (value) =>
            value?.isEmpty ?? true ? 'Please enter your address' : null,
      ),
    ],
  );
}

          
  Widget _buildDocumentsStep() {
    return _buildStepCard(
      'Banking & Documents',
      Icons.description_rounded,
      [
        _buildTextField(
          controller: _bankAccountController,
          label: 'Bank Account Number',
          hint: 'Enter your bank account number',
          icon: Icons.account_balance_rounded,
          keyboardType: TextInputType.number,
          validator: (value) => value?.isEmpty ?? true ? 'Please enter bank account number' : null,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _ifscController,
          label: 'IFSC Code',
          hint: 'Enter bank IFSC code',
          icon: Icons.code_rounded,
          validator: (value) => value?.isEmpty ?? true ? 'Please enter IFSC code' : null,
        ),
        const SizedBox(height: 24),
        
        Text(
          'Required Documents',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: darkGreen,
          ),
        ),
        const SizedBox(height: 16),
        
        ...widget.scheme.documents.map((doc) => _buildDocumentUpload(doc)),
      ],
    );
  }

  Widget _buildDocumentUpload(String documentName) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Row(
          children: [
            Icon(Icons.insert_drive_file_rounded, color: Colors.grey[600]),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                documentName,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            TextButton.icon(
              onPressed: () {
                _showSnackBar('Document upload feature will be implemented');
              },
              icon: Icon(Icons.upload_file_rounded, size: 18),
              label: const Text('Upload', style: TextStyle(fontSize: 12)),
              style: TextButton.styleFrom(
                foregroundColor: widget.scheme.color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewStep() {
    return _buildStepCard(
      'Review Application',
      Icons.check_circle_rounded,
      [
        _buildReviewItem('Full Name', _nameController.text),
        _buildReviewItem('Mobile Number', _phoneController.text),
        _buildReviewItem('Email Address', _emailController.text),
        _buildReviewItem('Aadhaar Number', _aadhaarController.text),
        _buildReviewItem('Bank Account', _bankAccountController.text),
        _buildReviewItem('IFSC Code', _ifscController.text),
        
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: lightGreen.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: lightGreen),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.info_rounded, color: primaryGreen),
                  const SizedBox(width: 8),
                  Text(
                    'Important Note',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Please ensure all information is correct before submitting. You will receive an SMS confirmation once your application is processed.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStepCard(String title, IconData icon, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: widget.scheme.color, size: 24),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: darkGreen,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: widget.scheme.color),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: widget.scheme.color, width: 2),
            ),
            filled: true,
            fillColor: Colors.grey[50],
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ),
          const Text(': ', style: TextStyle(fontSize: 14)),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : 'Not provided',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: value.isNotEmpty ? Colors.black87 : Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Row(
      children: [
        if (_currentStep > 0)
          Expanded(
            child: OutlinedButton(
              onPressed: () => setState(() => _currentStep--),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: widget.scheme.color),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.arrow_back_rounded, color: widget.scheme.color),
                  const SizedBox(width: 8),
                  Text(
                    'Previous',
                    style: TextStyle(
                      color: widget.scheme.color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (_currentStep > 0) const SizedBox(width: 16),
        Expanded(
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [widget.scheme.color, widget.scheme.color.withOpacity(0.8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _handleNextStep,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isSubmitting
                  ? const SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _currentStep == 2 ? 'Submit' : 'Next',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          _currentStep == 2 ? Icons.send_rounded : Icons.arrow_forward_rounded,
                          color: Colors.white,
                        ),
                      ],
                    ),
            ),
          ),
        ),
        
      ],
    );
  }

  void _handleNextStep() {
    if (_currentStep < 2) {
      if (_validateCurrentStep()) {
        setState(() => _currentStep++);
      }
    } else {
      _submitApplication();
    }
  }

  bool _validateCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _formKey.currentState?.validate() ?? false;
      case 1:
        if (_bankAccountController.text.isEmpty || _ifscController.text.isEmpty) {
          _showSnackBar('Please fill all banking details');
          return false;
        }
        return true;
      default:
        return true;
    }
  }

  void _submitApplication() async {
    setState(() => _isSubmitting = true);
    
    await Future.delayed(const Duration(seconds: 3));
    
    setState(() => _isSubmitting = false);
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 80,
                height: 80,
                child: Lottie.network(
                  'https://assets9.lottiefiles.com/packages/lf20_jbrw3hcz.json',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Application Submitted!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryGreen,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Your application has been submitted successfully. You will receive an SMS confirmation shortly.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 16),
              Text(
                'Application ID: KS${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          actions: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); 
                  Navigator.of(context).pop(); 
                  Navigator.of(context).pop(); 
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Done', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: widget.scheme.color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
    }