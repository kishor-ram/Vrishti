import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:lottie/lottie.dart';
import 'dart:io';

class DiseaseDetectionPage extends StatefulWidget {
  const DiseaseDetectionPage({super.key});

  @override
  State<DiseaseDetectionPage> createState() => _DiseaseDetectionPageState();
}

class _DiseaseDetectionPageState extends State<DiseaseDetectionPage>
    with TickerProviderStateMixin {
  static const Color primaryGreen = Color(0xFF4CAF50);
  static const Color darkGreen = Color(0xFF2E7D32);
  static const Color lightGreen = Color(0xFF81C784);
  static const Color accentOrange = Color(0xFFFF8C00);
  // static const Color earthBrown = Color(0xFF8D6E63);
  // static const Color skyBlue = Color(0xFF87CEEB);
  static const Color whiteSmoke = Color(0xFFF5F5F5);

  final TextEditingController _descriptionController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  final FlutterTts _flutterTts = FlutterTts();
  
  File? _selectedImage;
  String _selectedLanguage = 'Malayalam';
  bool _isLoading = false;
  bool _hasResult = false;
  bool _isSpeaking = false;
  String _resultText = '';
  
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _initializeTTS();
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
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    _fadeController.forward();
    _slideController.forward();
  }

  void _initializeTTS() async {
    await _flutterTts.setLanguage('ml-IN'); 
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setVolume(0.8);
  }

  Future<void> _requestPermissions() async {
    Map<Permission, PermissionStatus> permissions = await [
      Permission.camera,
      Permission.storage,
      Permission.photos,
    ].request();
    
    permissions.forEach((permission, status) {
      if (status != PermissionStatus.granted) {
        _showPermissionDialog();
      }
    });
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: accentOrange),
              const SizedBox(width: 8),
              const Text('Permission Required'),
            ],
          ),
          content: const Text(
            'This app needs camera and storage permissions to help you detect crop diseases. Please enable these permissions in settings.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                openAppSettings();
              },
              style: ElevatedButton.styleFrom(backgroundColor: primaryGreen),
              child: const Text('Open Settings'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    await _requestPermissions();
    
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 80,
      );

      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
        });
        _scaleController.reset();
        _scaleController.forward();
      }
    } catch (e) {
      _showSnackBar('Error picking image: $e', isError: true);
    }
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Select Image Source',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildSourceOption(
                    icon: Icons.camera_alt_rounded,
                    label: 'Camera',
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage(ImageSource.camera);
                    },
                  ),
                  _buildSourceOption(
                    icon: Icons.photo_library_rounded,
                    label: 'Gallery',
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage(ImageSource.gallery);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSourceOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: lightGreen.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: lightGreen),
        ),
        child: Column(
          children: [
            Icon(icon, size: 40, color: primaryGreen),
            const SizedBox(height: 10),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: darkGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _analyzeDisease() async {
    if (_selectedImage == null || _descriptionController.text.trim().isEmpty) {
      _showSnackBar('Please select an image and add description', isError: true);
      return;
    }

    setState(() {
      _isLoading = true;
      _hasResult = false;
    });
    await Future.delayed(const Duration(seconds: 3));
    String result = _selectedLanguage == 'Malayalam'
        ? 'നിങ്ങളുടെ വാഴത്തൊണ്ടിൽ ഇല പുള്ളി രോഗം (Leaf Spot Disease) കാണപ്പെടുന്നു. ചികിത്സ: മാൻകോസെബ് കുമിനാശിനി (2 ഗ്രാം/ലിറ്റർ വെള്ളം) 10-15 ദിവസം ഇടവിട്ട് സ്പ്രേ ചെയ്യുക. രോഗം ബാധിച്ച ഇലകൾ നീക്കം ചെയ്യുക.'
        : 'Your banana plant shows signs of Leaf Spot Disease. Treatment: Spray Mancozeb fungicide (2g/liter water) at 10-15 day intervals. Remove affected leaves and ensure proper drainage.';

    setState(() {
      _isLoading = false;
      _hasResult = true;
      _resultText = result;
    });
    _speakResult();
  }

  Future<void> _speakResult() async {
    if (_resultText.isNotEmpty) {
      setState(() => _isSpeaking = true);
      
      await _flutterTts.setLanguage(_selectedLanguage == 'Malayalam' ? 'ml-IN' : 'en-US');
      await _flutterTts.speak(_resultText);
      
      _flutterTts.setCompletionHandler(() {
        setState(() => _isSpeaking = false);
      });
    }
  }

  void _stopSpeaking() {
    _flutterTts.stop();
    setState(() => _isSpeaking = false);
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : primaryGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteSmoke,
      appBar: AppBar(
        title: const Text('Disease Detection', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [primaryGreen.withOpacity(0.1), lightGreen.withOpacity(0.1)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AI Disease Detection',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: darkGreen,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Upload a photo of your crop and get instant diagnosis',
                              style: TextStyle(
                                fontSize: 16,
                                color: darkGreen.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 80,
                        height: 80,
                        child: Lottie.network(
                          'https://assets2.lottiefiles.com/packages/lf20_1a8dx7zj.json',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                Text(
                  'Select Language',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildLanguageChip('Malayalam'),
                    const SizedBox(width: 12),
                    _buildLanguageChip('English'),
                  ],
                ),
                
                const SizedBox(height: 24),
                Text(
                  'Upload Crop Image',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 12),
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: _buildImageUploadCard(),
                ),
                
                const SizedBox(height: 24),
                Text(
                  'Describe the Problem',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 12),
                _buildDescriptionField(),
                
                const SizedBox(height: 24),
                _buildAnalyzeButton(),
                
                const SizedBox(height: 24),
                if (_hasResult) _buildResultSection(),
                
                if (_isLoading) _buildLoadingSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageChip(String language) {
    bool isSelected = _selectedLanguage == language;
    return GestureDetector(
      onTap: () => setState(() => _selectedLanguage = language),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? primaryGreen : Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? primaryGreen : primaryGreen.withOpacity(0.3),
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: primaryGreen.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  )
                ]
              : [],
        ),
        child: Text(
          language,
          style: TextStyle(
            color: isSelected ? Colors.white : primaryGreen,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildImageUploadCard() {
    return GestureDetector(
      onTap: _showImageSourceDialog,
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: _selectedImage != null ? primaryGreen : Colors.grey[300]!,
            width: 2,
            style: BorderStyle.solid,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: _selectedImage != null
            ? Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: Image.file(
                      _selectedImage!,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.black54,
                      child: IconButton(
                        onPressed: () => setState(() => _selectedImage = null),
                        icon: const Icon(Icons.close, color: Colors.white, size: 20),
                      ),
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: lightGreen.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.add_a_photo_rounded,
                      size: 40,
                      color: primaryGreen,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Tap to upload image',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: darkGreen,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Camera or Gallery',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildDescriptionField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _descriptionController,
        maxLines: 4,
        decoration: InputDecoration(
          hintText: _selectedLanguage == 'Malayalam'
              ? 'നിങ്ങളുടെ വിളയുടെ പ്രശ്നം വിവരിക്കുക...'
              : 'Describe the problem with your crop...',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.all(16),
          prefixIcon: Icon(Icons.edit_rounded, color: primaryGreen),
        ),
      ),
    );
  }

  Widget _buildAnalyzeButton() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: [primaryGreen, lightGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: primaryGreen.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _isLoading ? null : _analyzeDisease,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: _isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(color: Colors.white),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.psychology_rounded, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(
                    _selectedLanguage == 'Malayalam' ? 'വിശകലനം ചെയ്യുക' : 'Analyze Disease',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildLoadingSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            width: 60,
            height: 60,
            child: Lottie.asset(
              'Assets/Animations/loading tractor.json',
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _selectedLanguage == 'Malayalam'
                ? 'AI വിശകലനം നടക്കുന്നു...'
                : 'AI analyzing your crop...',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: darkGreen,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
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
              Icon(Icons.psychology_rounded, color: primaryGreen, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _selectedLanguage == 'Malayalam' ? 'AI നിർദ്ദേശം' : 'AI Recommendation',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
              ),
              IconButton(
                onPressed: _isSpeaking ? _stopSpeaking : _speakResult,
                icon: Icon(
                  _isSpeaking ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                  color: _isSpeaking ? accentOrange : primaryGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            _resultText,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
          // const SizedBox(height: 16),
          // if (_isSpeaking)
          //   Row(
          //     children: [
          //       SizedBox(
          //         width: 20,
          //         height: 20,
          //         child: Lottie.network(
          //           'https://assets4.lottiefiles.com/packages/lf20_2kj4h4mh.json',
          //           fit: BoxFit.contain,
          //         ),
          //       ),
          //       const SizedBox(width: 8),
          //       Text(
          //         _selectedLanguage == 'Malayalam' ? 'വായിക്കുന്നു...' : 'Speaking...',
          //         style: TextStyle(
          //           fontSize: 14,
          //           color: accentOrange,
          //           fontStyle: FontStyle.italic,
          //         ),
          //       ),
          //     ],
          //   ),
        ],
      ),
    );
  }
}