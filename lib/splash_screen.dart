import 'dart:math' as math;
import 'package:flutter/material.dart';

class VrishTiSplashScreen extends StatefulWidget {
  final VoidCallback? onFinished;

  const VrishTiSplashScreen({super.key, this.onFinished});

  @override
  State<VrishTiSplashScreen> createState() => _VrishTiSplashScreenState();
}

class _VrishTiSplashScreenState extends State<VrishTiSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _logoFade;
  late Animation<double> _logoScale;
  late Animation<double> _logoMove;

  late Animation<double> _titleFade;
  late Animation<double> _titleScale;
  late Animation<double> _titleMove;

  late List<Animation<double>> _taglineWordAnimations;

  static const List<String> _taglineWords = ['Nature', 'meets', 'Innovation'];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4200),
    );

    // Sprout logo fade animation
    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.03, 0.25, curve: Curves.easeIn),
    );

    // Sprout logo zoom animation
    _logoScale = Tween<double>(begin: 0.55, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.03, 0.35, curve: Curves.easeOutBack),
      ),
    );

    // Slight upward movement of logo
    _logoMove = Tween<double>(begin: 12, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.15, 0.42, curve: Curves.easeInOutCubic),
      ),
    );

    // Vrishti wordmark fade
    _titleFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.27, 0.52, curve: Curves.easeIn),
    );

    // Vrishti wordmark zoom
    _titleScale = Tween<double>(begin: 0.90, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.27, 0.55, curve: Curves.easeOutBack),
      ),
    );

    // Vrishti wordmark slide-up
    _titleMove = Tween<double>(begin: 22, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.27, 0.54, curve: Curves.easeOutCubic),
      ),
    );

    // Tagline word-by-word animation
    _taglineWordAnimations = List.generate(_taglineWords.length, (index) {
      final start = 0.55 + index * 0.09;

      return CurvedAnimation(
        parent: _controller,
        curve: Interval(start, start + 0.17, curve: Curves.easeOutCubic),
      );
    });

    // Start animation
    _controller.forward().then((_) {
      if (mounted) {
        widget.onFinished?.call();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FFF9),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final height = constraints.maxHeight;
          final width = constraints.maxWidth;

          // Responsive sizing
          final logoSize = math.min(
            math.min(width * 0.62, height * 0.34),
            270.0,
          );

          final wordmarkWidth = math.min(width * 0.78, 370.0);

          final wordmarkHeight = wordmarkWidth * 0.30;

          final taglineSize = math.min(width * 0.045, 21.0);

          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final progress = _controller.value;

              return Stack(
                fit: StackFit.expand,
                children: [
                  // --------------------------------
                  // LIGHT GRADIENT BACKGROUND
                  // --------------------------------
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFFFFFFF),
                          Color(0xFFF0FFF0),
                          Color(0xFFE4FAF4),
                          Color(0xFFEAFBFF),
                        ],
                      ),
                    ),
                  ),

                  // --------------------------------
                  // ANIMATED BACKGROUND WAVES
                  // --------------------------------
                  CustomPaint(
                    painter: SplashBackgroundPainter(progress: progress),
                  ),

                  // --------------------------------
                  // SOFT CENTRAL GLOW
                  // --------------------------------
                  Positioned(
                    top: height * 0.20,
                    left: width * 0.10,
                    right: width * 0.10,
                    height: height * 0.48,
                    child: Opacity(
                      opacity: 0.35,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              const Color(0xFF8FE8A1).withOpacity(0.30),
                              const Color(0xFFB9F5E9).withOpacity(0.12),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // --------------------------------
                  // MAIN BRAND ANIMATION
                  // --------------------------------
                  Positioned.fill(
                    child: Center(
                      child: Transform.translate(
                        offset: Offset(0, -height * 0.045),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // SPR0UT LOGO
                            Opacity(
                              opacity: _logoFade.value,
                              child: Transform.translate(
                                offset: Offset(0, _logoMove.value),
                                child: Transform.scale(
                                  scale: _logoScale.value,
                                  child: Image.asset(
                                    'assets/images/vrishTi_logo.png',
                                    width: logoSize,
                                    height: logoSize,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),

                            // CLOSE LOGO AND WORDMARK
                            const SizedBox(height: 0),

                            // --------------------------------
                            // VRISHTI TEXT PNG ANIMATION
                            // --------------------------------
                            Opacity(
                              opacity: _titleFade.value,
                              child: Transform.translate(
                                offset: Offset(
                                  0,
                                  _titleMove.value - logoSize * 0.055,
                                ),
                                child: Transform.scale(
                                  scale: _titleScale.value,
                                  child: Image.asset(
                                    'assets/images/vrishTi_text.png',
                                    width: wordmarkWidth,
                                    height: wordmarkHeight,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),

                            // --------------------------------
                            // TAGLINE
                            // --------------------------------
                            const SizedBox(height: 5),

                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 7,
                                runSpacing: 4,
                                children: List.generate(_taglineWords.length, (
                                  index,
                                ) {
                                  final animation =
                                      _taglineWordAnimations[index];

                                  final value = animation.value;

                                  return Opacity(
                                    opacity: value,
                                    child: Transform.translate(
                                      offset: Offset(0, 14 * (1 - value)),
                                      child: Transform.scale(
                                        scale: 0.94 + (0.06 * value),
                                        child: Text(
                                          _taglineWords[index],
                                          style: TextStyle(
                                            fontSize: taglineSize,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0.5,
                                            color: const Color(0xFF52836A),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

// ==========================================
// BACKGROUND WAVES AND FLOATING PARTICLES
// ==========================================

class SplashBackgroundPainter extends CustomPainter {
  final double progress;

  SplashBackgroundPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    // Top wave
    final wavePaint = Paint()
      ..style = PaintingStyle.fill
      ..shader = const LinearGradient(
        colors: [Color(0x263DD6B1), Color(0x1836CF85), Color(0x0838D7C8)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final wave = Path();

    final shift = math.sin(progress * math.pi * 2) * 12;

    wave.moveTo(0, size.height * 0.12 + shift);

    wave.cubicTo(
      size.width * 0.30,
      size.height * 0.05,
      size.width * 0.65,
      size.height * 0.23,
      size.width,
      size.height * 0.10,
    );

    wave.lineTo(size.width, size.height * 0.35);

    wave.cubicTo(
      size.width * 0.65,
      size.height * 0.43,
      size.width * 0.30,
      size.height * 0.23,
      0,
      size.height * 0.34,
    );

    wave.close();

    canvas.drawPath(wave, wavePaint);

    // Bottom wave
    final bottomWave = Path();

    bottomWave.moveTo(0, size.height * 0.88);

    bottomWave.cubicTo(
      size.width * 0.3,
      size.height * 0.80,
      size.width * 0.7,
      size.height * 0.98,
      size.width,
      size.height * 0.85,
    );

    bottomWave.lineTo(size.width, size.height);

    bottomWave.lineTo(0, size.height);

    bottomWave.close();

    canvas.drawPath(
      bottomWave,
      Paint()
        ..shader =
            const LinearGradient(
              colors: [Color(0x1839D8BD), Color(0x1A62D98D)],
            ).createShader(
              Rect.fromLTWH(
                0,
                size.height * 0.80,
                size.width,
                size.height * 0.20,
              ),
            ),
    );

    // Floating light particles
    final particlePaint = Paint()..color = const Color(0x5581CDA3);

    for (int i = 0; i < 28; i++) {
      final x = (math.sin(i * 45.7) * 0.5 + 0.5) * size.width;

      final baseY = (math.cos(i * 19.3) * 0.5 + 0.5) * size.height;

      final y =
          (baseY + math.sin(progress * math.pi * 2 + i) * 12) % size.height;

      final radius = 1.2 + (i % 3) * 0.7;

      canvas.drawCircle(Offset(x, y), radius, particlePaint);
    }
  }

  @override
  bool shouldRepaint(covariant SplashBackgroundPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
