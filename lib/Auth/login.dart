import 'package:flutter/material.dart';
import 'package:digiofficer/services/firebase_service.dart';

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

/// ---- ASSET PATHS (change these to match your project) ----
const String _kLogoAsset = 'assets/images/vrishTi_logo.png'; // leaf logo
const String _kNameAsset = 'assets/images/vrishTi_text.png'; // "Vrishti" text
const String _kBottomAsset = 'assets/images/login_bottom.png'; // field + tractor

/// Bottom artwork is reserved as a fraction of screen width so the
/// "Create Account" row never collides with it. Tune if your PNG differs.
const double _kBottomArtFactor = 0.40;

/// Fraction of each image's height that stays in layout (crops transparent
/// padding). Lower = logo and name sit closer together.
/// If the leaf/name gets cut off, raise these; if still too far apart, lower.
const double _kLogoTrim = 0.58;
const double _kNameTrim = 0.80;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, this.onRegister, this.onForgotPassword});

  final VoidCallback? onRegister;
  final VoidCallback? onForgotPassword;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with TickerProviderStateMixin {
  late final AnimationController _intro; // staggered entrance
  late final AnimationController _float; // idle logo float / arrow nudge

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  bool _isPasswordVisible = false;
  bool _isLoading = false;
  bool _buttonPressed = false;

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
    _float = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );
    Future.delayed(const Duration(milliseconds: 150), () {
      if (!mounted) return;
      _intro.forward().whenComplete(() {
        if (mounted) _float.repeat(reverse: true);
      });
    });
  }

  @override
  void dispose() {
    _intro.dispose();
    _float.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------------
  // Functionality (same as previous version)
  // ------------------------------------------------------------------
  Future<void> _login() async {
    FocusScope.of(context).unfocus();

    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _showSnackBar('Please fill all fields', KrishiColors.warning);
      return;
    }

    // Basic email validation
    if (!_emailController.text.contains('@')) {
      _showSnackBar('Please enter a valid email', KrishiColors.error);
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseService.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      _showSnackBar('Login Successful!', KrishiColors.success);
      // The AuthWrapper will handle navigation based on user type
    } catch (e) {
      _showSnackBar(e.toString(), KrishiColors.error);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message, Color backgroundColor) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message, style: const TextStyle(color: Colors.white)),
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
  }

  // ------------------------------------------------------------------
  // Animation helper: fade + slide-up, driven by one controller
  // ------------------------------------------------------------------
  Widget _reveal({
    required double begin,
    required Widget child,
    double span = 0.32,
    double dy = 28,
    Curve curve = Curves.easeOutCubic,
  }) {
    final interval = Interval(begin, (begin + span).clamp(0.0, 1.0), curve: curve);
    return AnimatedBuilder(
      animation: _intro,
      child: child,
      builder: (context, child) {
        final t = interval.transform(_intro.value);
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.translate(offset: Offset(0, (1 - t) * dy), child: child),
        );
      },
    );
  }

  // ------------------------------------------------------------------
  // Build
  // ------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final size = mq.size;
    final keyboardOpen = mq.viewInsets.bottom > 0;
    final isTablet = size.width > 600;
    final contentWidth = isTablet ? 460.0 : size.width;
    final hPad = isTablet ? 0.0 : (size.width * 0.075).clamp(20.0, 32.0);
    final bottomArtHeight = (isTablet ? 460.0 : size.width) * _kBottomArtFactor;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background gradient
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFE3F6F3),
                    Colors.white,
                    const Color(0xFFF1FAF0),
                  ],
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),

          // Soft decorative blobs (top-left / top-right)
          Positioned(
            top: -size.width * 0.28,
            left: -size.width * 0.22,
            child: _blob(size.width * 0.8, const Color(0xFF9BE0D3)),
          ),
          Positioned(
            top: size.height * 0.08,
            right: -size.width * 0.3,
            child: _blob(size.width * 0.6, KrishiColors.lightGreen),
          ),

          // Bottom artwork (field + tractor)
          Positioned(
            left: 0,
            right: -10,
            bottom: 10,
            child: AnimatedBuilder(
              animation: _intro,
              builder: (context, child) {
                final t = const Interval(0.45, 1.0, curve: Curves.easeOutCubic)
                    .transform(_intro.value);
                return Opacity(
                  opacity: t,
                  child: Transform.translate(
                    offset: Offset(0, (1 - t) * 80),
                    child: child,
                  ),
                );
              },
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 250),
                opacity: keyboardOpen ? 0 : 1,
                child: Image.asset(
                  _kBottomAsset,
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                  alignment: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // Foreground content
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final h = constraints.maxHeight;
                final logoSize = (h * 0.17).clamp(90.0, 150.0);
                final nameHeight = (h * 0.075).clamp(40.0, 64.0);

                return SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: h),
                    child: Center(
                      child: SizedBox(
                        width: contentWidth,
                        child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              hPad,
                              10,
                              hPad,
                              keyboardOpen ? 16 : bottomArtHeight * 0.55,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildBrand(logoSize, nameHeight),
                                SizedBox(height: (h * 0.08).clamp(14.0, 30.0)),
                                _reveal(
                                  begin: 0.30,
                                  child: _buildWelcome(),
                                ),
                                const SizedBox(height: 20),
                                _reveal(
                                  begin: 0.38,
                                  child: _buildInputField(
                                    controller: _emailController,
                                    focusNode: _emailFocus,
                                    hint: 'Email or Phone Number',
                                    icon: Icons.mail_outline_rounded,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    onSubmitted: (_) => FocusScope.of(context)
                                        .requestFocus(_passwordFocus),
                                  ),
                                ),
                                const SizedBox(height: 14),
                                _reveal(
                                  begin: 0.44,
                                  child: _buildInputField(
                                    controller: _passwordController,
                                    focusNode: _passwordFocus,
                                    hint: 'Password',
                                    icon: Icons.lock_outline_rounded,
                                    isPassword: true,
                                    textInputAction: TextInputAction.done,
                                    onSubmitted: (_) => _login(),
                                  ),
                                ),
                                _reveal(
                                  begin: 0.50,
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: widget.onForgotPassword,
                                      style: TextButton.styleFrom(
                                        foregroundColor: KrishiColors.darkGreen,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 10),
                                        minimumSize: const Size(0, 36),
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      child: const Text(
                                        'Forgot Password?',
                                        style: TextStyle(
                                          color: KrishiColors.darkGreen,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                _reveal(
                                  begin: 0.55,
                                  child: _buildLoginButton(),
                                ),
                                const SizedBox(height: 22),
                                _reveal(
                                  begin: 0.62,
                                  child: _buildDivider(),
                                ),
                                const SizedBox(height: 16),
                                _reveal(
                                  begin: 0.68,
                                  child: _buildSocialRow(),
                                ),
                                const SizedBox(height: 14),
                                _reveal(
                                  begin: 0.76,
                                  child: _buildRegisterRow(),
                                ),
                              ],
                            ),
                          ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------------
  // Sections
  // ------------------------------------------------------------------
  Widget _blob(double diameter, Color color) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: 0.45),
            color.withValues(alpha: 0.0),
          ],
        ),
      ),
    );
  }

  Widget _buildBrand(double logoSize, double nameHeight) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          // Logo: pop-in with overshoot, then gentle idle float
          AnimatedBuilder(
            animation: Listenable.merge([_intro, _float]),
            builder: (context, child) {
              final t = const Interval(0.0, 0.40, curve: Curves.easeOutBack)
                  .transform(_intro.value);
              final floatY = Curves.easeInOut.transform(_float.value) * -6;
              return Opacity(
                opacity: t.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(0, floatY),
                  child: Transform.scale(scale: 0.6 + 0.4 * t, child: child),
                ),
              );
            },
            // heightFactor trims the transparent padding above/below the leaf
            child: Align(
              heightFactor: _kLogoTrim,
              child: Image.asset(
                _kLogoAsset,
                height: logoSize,
                width: logoSize,
                fit: BoxFit.contain,
              ),
            ),
          ),
          _reveal(
            begin: 0.18,
            span: 0.30,
            dy: 16,
            child: Align(
              heightFactor: _kNameTrim,
              child: Image.asset(
                _kNameAsset,
                height: nameHeight,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcome() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Flexible(
              child: Text(
                'Welcome Back',
                style: TextStyle(
                  fontSize: 28,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF101810),
                  letterSpacing: -0.3,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Transform.translate(
              offset: const Offset(0, -4),
              child: Transform.rotate(
                angle: -0.35,
                child: const Icon(Icons.eco_rounded,
                    size: 18, color: KrishiColors.primaryGreen),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'Sign in to continue',
          style: TextStyle(
            fontSize: 15,
            color: Color(0xFF3C3C3C),
          ),
        ),
      ],
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction textInputAction = TextInputAction.next,
    bool isPassword = false,
    ValueChanged<String>? onSubmitted,
  }) {
    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: c, width: w),
        );

    return AnimatedBuilder(
      animation: focusNode,
      builder: (context, child) {
        final focused = focusNode.hasFocus;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: focused
                    ? KrishiColors.primaryGreen.withValues(alpha: 0.22)
                    : Colors.black.withValues(alpha: 0.04),
                blurRadius: focused ? 16 : 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: child,
        );
      },
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        onFieldSubmitted: onSubmitted,
        obscureText: isPassword && !_isPasswordVisible,
        autocorrect: false,
        enableSuggestions: !isPassword,
        style: const TextStyle(fontSize: 16, color: KrishiColors.darkText),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF6B6B6B), fontSize: 16),
          prefixIcon: Icon(icon, color: const Color(0xFF1F1F1F), size: 24),
          suffixIcon: isPassword
              ? IconButton(
                  splashRadius: 20,
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: const Color(0xFF1F1F1F),
                    size: 22,
                  ),
                  onPressed: () =>
                      setState(() => _isPasswordVisible = !_isPasswordVisible),
                )
              : null,
          filled: true,
          fillColor: Colors.white.withValues(alpha: 0.9),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
          border: border(const Color(0xFFD9DEDB)),
          enabledBorder: border(const Color(0xFFD9DEDB)),
          focusedBorder: border(KrishiColors.primaryGreen, 1.8),
        ),
      ),
    );
  }

  Widget _buildLoginButton() {
    return AnimatedScale(
      scale: _buttonPressed ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF55B22B), Color(0xFF1E6B2C)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: KrishiColors.darkGreen.withValues(alpha: 0.35),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(30),
            onHighlightChanged: (v) => setState(() => _buttonPressed = v),
            onTap: _isLoading ? null : _login,
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, anim) =>
                    FadeTransition(opacity: anim, child: ScaleTransition(scale: anim, child: child)),
                child: _isLoading
                    ? const SizedBox(
                        key: ValueKey('loading'),
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.4,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Row(
                        key: const ValueKey('label'),
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Sign In',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 10),
                          AnimatedBuilder(
                            animation: _float,
                            builder: (context, child) => Transform.translate(
                              offset: Offset(
                                  Curves.easeInOut.transform(_float.value) * 5,
                                  0),
                              child: child,
                            ),
                            child: const Icon(Icons.arrow_forward_rounded,
                                color: Colors.white, size: 22),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    final line = Expanded(
      child: Container(height: 1, color: const Color(0xFFC9CFCB)),
    );
    return Row(
      children: [
        line,
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            'Or continue with',
            style: TextStyle(fontSize: 14, color: Color(0xFF3C3C3C)),
          ),
        ),
        line,
      ],
    );
  }

  Widget _buildSocialRow() {
    return Row(
      children: [
        Expanded(
          child: _socialButton(
            child: const _GoogleG(),
            onTap: () => _showSnackBar(
                'Google sign-in coming soon', KrishiColors.warning),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _socialButton(
            child: const Icon(Icons.apple, size: 28, color: Colors.black),
            onTap: () => _showSnackBar(
                'Apple sign-in coming soon', KrishiColors.warning),
          ),
        ),
      ],
    );
  }

  Widget _socialButton({required Widget child, required VoidCallback onTap}) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.white.withValues(alpha: 0.92),
        shape: StadiumBorder(
          side: BorderSide(color: Colors.grey.shade300),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Center(child: child),
        ),
      ),
    );
  }

  Widget _buildRegisterRow() {
    return Align(
      alignment: Alignment.center,
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const Text(
            'New to Vrishti?  ',
            style: TextStyle(fontSize: 14.5, color: Color(0xFF3C3C3C)),
          ),
          GestureDetector(
            onTap: widget.onRegister,
            behavior: HitTestBehavior.opaque,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Create Account',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: KrishiColors.darkGreen,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Multicolour "G" (no extra asset needed). Swap for an SVG/PNG if you have one.
class _GoogleG extends StatelessWidget {
  const _GoogleG();

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (rect) => const SweepGradient(
        colors: [
          Color(0xFF4285F4), // blue (right)
          Color(0xFF34A853), // green (bottom)
          Color(0xFFFBBC05), // yellow (left)
          Color(0xFFEA4335), // red (top)
          Color(0xFF4285F4),
        ],
        stops: [0.0, 0.25, 0.5, 0.75, 1.0],
      ).createShader(rect),
      child: const Text(
        'G',
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          height: 1.0,
        ),
      ),
    );
  }
}