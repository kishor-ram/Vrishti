import 'package:digiofficer/Navbar/navigation_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:avatar_glow/avatar_glow.dart';
import 'package:permission_handler/permission_handler.dart';

class AIQueryPage extends StatefulWidget {
  const AIQueryPage({super.key});

  @override
  _AIQueryPageState createState() => _AIQueryPageState();
}

class _AIQueryPageState extends State<AIQueryPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  String selectedLanguage = '';
  bool isLanguageSelected = false;
  bool isListening = false;
  bool isProcessing = false;
  bool hasResponse = false;
  bool micPermissionGranted = false;
  bool speechAvailable = false;

  TextEditingController queryController = TextEditingController();
  late stt.SpeechToText speech;
  late FlutterTts flutterTts;
  String aiResponse = '';
  String currentQuery = '';
  final Color primaryGreen = Color(0xFF4CAF50);
  final Color darkGreen = Color(0xFF2E7D32);
  final Color lightGreen = Color(0xFF81C784);
  final Color accentOrange = Color(0xFFFF8C00);
  final Color earthBrown = Color(0xFF8D6E63);
  final Color skyBlue = Color(0xFF87CEEB);
  final Color whiteSmoke = Color(0xFFF5F5F5);

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _initializeSpeechAndTts();
    _checkMicrophonePermission();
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
  }

  void _initializeSpeechAndTts() async {
    speech = stt.SpeechToText();
    flutterTts = FlutterTts();
    speechAvailable = await speech.initialize();
    flutterTts.setLanguage(selectedLanguage == 'Malayalam' ? 'ml-IN' : 'en-US');
    setState(() {});
  }

  Future<void> _checkMicrophonePermission() async {
    final status = await Permission.microphone.status;
    setState(() {
      micPermissionGranted = status.isGranted;
    });
  }

  Future<void> _requestMicrophonePermission() async {
    final status = await Permission.microphone.request();
    setState(() {
      micPermissionGranted = status.isGranted;
    });

    if (!status.isGranted) {
      _showPermissionDialog();
    }
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            selectedLanguage == 'Malayalam'
                ? 'മൈക്രോഫോൺ അനുമതി'
                : 'Microphone Permission',
          ),
          content: Text(
            selectedLanguage == 'Malayalam'
                ? 'വോയ്സ് ഇൻപുട്ട് ഉപയോഗിക്കാൻ മൈക്രോഫോൺ അനുമതി ആവശ്യമാണ്'
                : 'Microphone permission is required to use voice input feature',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                selectedLanguage == 'Malayalam' ? 'റദ്ദാക്കുക' : 'Cancel',
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                openAppSettings();
              },
              child: Text(
                selectedLanguage == 'Malayalam' ? 'ക്രമീകരണങ്ങൾ' : 'Settings',
              ),
            ),
          ],
        );
      },
    );
  }

  void _selectLanguage(String language) {
    setState(() {
      selectedLanguage = language;
      isLanguageSelected = true;
    });
    _slideController.forward();
    Future.delayed(Duration(milliseconds: 200), () {
      _scaleController.forward();
    });
    flutterTts.setLanguage(language == 'Malayalam' ? 'ml-IN' : 'en-US');
  }

  void _startListening() async {
    if (!micPermissionGranted) {
      await _requestMicrophonePermission();
      if (!micPermissionGranted) return;
    }

    bool available = await speech.initialize();
    if (available) {
      setState(() => isListening = true);
      speech.listen(
        onResult: (result) {
          setState(() {
            currentQuery = result.recognizedWords;
            queryController.text = currentQuery;
          });
        },
        localeId: selectedLanguage == 'Malayalam' ? 'ml-IN' : 'en-US',
      );
    }
  }

  void _stopListening() {
    setState(() => isListening = false);
    speech.stop();
  }

  void _processQuery() async {
    if (queryController.text.isEmpty) return;
    FocusScope.of(context).unfocus();

    setState(() {
      isProcessing = true;
      hasResponse = false;
    });

    await Future.delayed(Duration(seconds: 2));

    String mockResponse = selectedLanguage == 'Malayalam'
        ? 'നിങ്ങളുടെ വാഴയിലെ ഇലപ്പുള്ളി രോഗത്തിന് കോപ്പർ ഓക്സിക്ലോറൈഡ് സ്പ്രേ ചെയ്യുക. ആഴ്ചയിൽ രണ്ടുതവണ പ്രയോഗിക്കുക. രാവിലെ നേരത്തെ അല്ലെങ്കിൽ വൈകുന്നേരം സ്പ്രേ ചെയ്യുക. മഴയ്ക്ക് മുമ്പ് സ്പ്രേ ചെയ്യരുത്.'
        : 'For leaf spot disease in banana, apply Copper Oxychloride spray twice a week. Spray early morning or evening. Avoid spraying before rain. Also ensure proper drainage and remove affected leaves.';

    setState(() {
      aiResponse = mockResponse;
      isProcessing = false;
      hasResponse = true;
    });
  }

  void _speakResponse() {
    flutterTts.speak(aiResponse);
  }

  void _clearQuery() {
    setState(() {
      queryController.clear();
      currentQuery = '';
      aiResponse = '';
      hasResponse = false;
      isProcessing = false;
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    queryController.dispose();
    speech.cancel();
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteSmoke,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: !isLanguageSelected
              ? _buildLanguageSelection()
              : _buildQueryInterface(),
        ),
      ),
    );
  }

  Widget _buildLanguageSelection() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primaryGreen.withOpacity(0.1), lightGreen.withOpacity(0.2)],
        ),
      ),
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight:
                MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.top,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.3,
                child: Lottie.asset(
                  'Assets/Animations/farmerr.json',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.agriculture,
                      size: 150,
                      color: primaryGreen,
                    );
                  },
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Text(
                      'Select Your Language',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'നിങ്ങളുടെ ഭാഷ തിരഞ്ഞെടുക്കുക',
                      style: TextStyle(
                        fontSize: 18,
                        color: earthBrown,
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 50),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  children: [
                    _buildLanguageButton('English', Icons.language),
                    SizedBox(height: 20),
                    _buildLanguageButton('Malayalam', Icons.translate),
                  ],
                ),
              ),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageButton(String language, IconData icon) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => _selectLanguage(language),
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          elevation: 8,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24),
            SizedBox(width: 12),
            Text(
              language,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQueryInterface() {
    return SlideTransition(
      position: _slideAnimation,
      child: Column(
        children: [
          Container(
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
                      onPressed: () => Get.to(() =>const NavigationWrapper()),
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    Expanded(
                      child: Text(
                        selectedLanguage == 'Malayalam'
                            ? 'AI കൃഷി സഹായി'
                            : 'AI Farm Assistant',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() {
                        isLanguageSelected = false;
                        selectedLanguage = '';
                        _slideController.reset();
                        _scaleController.reset();
                      }),
                      icon: Icon(Icons.language, color: Colors.white),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  selectedLanguage == 'Malayalam'
                      ? 'നിങ്ങളുടെ കൃഷി സംബന്ധമായ സംശയങ്ങൾ ചോദിക്കുക'
                      : 'Ask your farming questions here',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: _buildQueryInputSection(),
                  ),

                  SizedBox(height: 20),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.5,
                    child: _buildResponseSection(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQueryInputSection() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryGreen.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          TextField(
            controller: queryController,
            maxLines: 3,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _processQuery(),
            decoration: InputDecoration(
              hintText: selectedLanguage == 'Malayalam'
                  ? 'നിങ്ങളുടെ ചോദ്യം ടൈപ്പ് ചെയ്യുക...'
                  : 'Type your question...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: lightGreen),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: primaryGreen, width: 2),
              ),
            ),
          ),

          SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              AvatarGlow(
                animate: isListening,
                glowColor: primaryGreen,
                child: FloatingActionButton(
                  onPressed: speechAvailable
                      ? (isListening ? _stopListening : _startListening)
                      : _showPermissionDialog,
                  backgroundColor: isListening
                      ? accentOrange
                      : (speechAvailable ? primaryGreen : Colors.grey),
                  child: Icon(
                    isListening
                        ? Icons.mic_off
                        : (speechAvailable ? Icons.mic : Icons.mic_off),
                    color: Colors.white,
                  ),
                ),
              ),

              ElevatedButton(
                onPressed: queryController.text.isNotEmpty && !isProcessing
                    ? _processQuery
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentOrange,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.send, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      selectedLanguage == 'Malayalam' ? 'അയക്കുക' : 'Send',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: _clearQuery,
                icon: Icon(Icons.clear, color: earthBrown),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResponseSection() {
    if (isProcessing) {
      return _buildProcessingWidget();
    } else if (hasResponse) {
      return _buildResponseWidget();
    } else {
      return _buildIdleWidget();
    }
  }

  Widget _buildProcessingWidget() {
    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 150,
            child: Lottie.asset(
              'Assets/Animations/loading tractor.json', 
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return CircularProgressIndicator(
                  color: primaryGreen,
                  strokeWidth: 3,
                );
              },
            ),
          ),
          SizedBox(height: 20),
          Text(
            selectedLanguage == 'Malayalam'
                ? 'AI ചിന്തിക്കുന്നു...'
                : 'AI is thinking...',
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

  Widget _buildResponseWidget() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: skyBlue.withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.psychology, color: primaryGreen, size: 28),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  selectedLanguage == 'Malayalam' ? 'AI ഉത്തരം' : 'AI Response',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
              ),
              IconButton(
                onPressed: _speakResponse,
                icon: Icon(Icons.volume_up, color: accentOrange),
              ),
            ],
          ),

          Divider(color: lightGreen),

          Expanded(
            child: SingleChildScrollView(
              child: Text(
                aiResponse,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                  height: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdleWidget() {
    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 200,
            child: Lottie.asset(
              'Assets/Animations/farmerr.json',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.agriculture, size: 100, color: primaryGreen);
              },
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              textAlign: TextAlign.center,
              selectedLanguage == 'Malayalam'
                  ? 'നിങ്ങളുടെ കൃഷി സംബന്ധമായ ചോദ്യങ്ങൾ ചോദിക്കൂ'
                  : 'Ask me about farming, crops, pests, or weather',
              style: TextStyle(fontSize: 16, color: earthBrown),
            ),
          ),
        ],
      ),
    );
  }
}
