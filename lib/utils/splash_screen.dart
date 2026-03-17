import 'package:flutter/material.dart';
import 'dart:math';
import '../routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    // Navigate to Welcome Screen after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.welcome);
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
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF4A0000),
              // Deep Burgundy
              Color(0xFF8B0000),
              // Rich Red
              Color(0xFF4A0000),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Background Pattern
            Positioned.fill(
              child: Opacity(
                opacity: 0.1,
                child: Image.asset(
                  'assets/images/nwdbannner.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Fixed Layout with Scroll capability (No Overflow)
            Positioned.fill(
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(
                  context,
                ).copyWith(scrollbars: false),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: size.height),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 40,
                        horizontal: 20,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Responsive Glassmorphic Container
                          Container(
                            constraints: const BoxConstraints(maxWidth: 500),
                            width: isMobile ? size.width * 0.9 : 450,
                            padding: EdgeInsets.symmetric(
                              vertical: isMobile ? 30 : 50,
                              horizontal: isMobile ? 20 : 30,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(13),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: Colors.white.withAlpha(25),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha(76),
                                  blurRadius: 30,
                                  offset: const Offset(0, 15),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                // Logo with elastic scale
                                TweenAnimationBuilder<double>(
                                  tween: Tween<double>(begin: 0.0, end: 1.0),
                                  duration: const Duration(milliseconds: 1500),
                                  curve: Curves.elasticOut,
                                  builder: (context, value, child) {
                                    return Transform.scale(
                                      scale: value,
                                      child: child,
                                    );
                                  },
                                  child: Image.asset(
                                    'assets/images/logo.png',
                                    width: isMobile ? size.width * 0.35 : 220,
                                  ),
                                ),

                                SizedBox(height: isMobile ? 30 : 40),

                                // Animated HD Global Icon (CORS-Safe Alternative)
                                SizedBox(
                                  height: isMobile ? 150 : 200,
                                  width: isMobile ? 150 : 200,
                                  child: AnimatedBuilder(
                                    animation: _controller,
                                    builder: (context, child) {
                                      return Transform(
                                        alignment: Alignment.center,
                                        transform: Matrix4.identity()
                                          ..rotateY(
                                            _controller.value *
                                                2 *
                                                3.1415926535,
                                          ),
                                        child: Transform.scale(
                                          scale:
                                              1.0 +
                                              (0.05 *
                                                  (1.0 -
                                                      (_controller.value - 0.5)
                                                              .abs() *
                                                          2)), // Subtle pulse
                                          child: Container(
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: const Color(
                                                    0xFFC09D52,
                                                  ).withAlpha(40),
                                                  blurRadius: 30,
                                                  spreadRadius: 10,
                                                ),
                                              ],
                                            ),
                                            child: Icon(
                                              Icons.public_rounded,
                                              size: isMobile ? 100 : 130,
                                              color: const Color(0xFFC09D52),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: isMobile ? 40 : 50),

                          // Title with Fade-in Effect
                          TweenAnimationBuilder<double>(
                            tween: Tween<double>(begin: 0.0, end: 1.0),
                            duration: const Duration(milliseconds: 1200),
                            builder: (context, value, child) {
                              return Opacity(
                                opacity: value,
                                child: Transform.translate(
                                  offset: Offset(0, 20 * (1 - value)),
                                  child: child,
                                ),
                              );
                            },
                            child: Column(
                              children: [
                                Text(
                                  "NATIONWIDE VISAS",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: isMobile ? 24 : 34,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    letterSpacing: isMobile ? 4.0 : 6.0,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "PREMIUM IMMIGRATION SOLUTIONS",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: isMobile ? 12 : 14,
                                    color: const Color(0xFFC09D52),
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: isMobile ? 2.0 : 4.0,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: isMobile ? 40 : 60),

                          // Premium Animated Loading Text
                          AnimatedBuilder(
                            animation: _controller,
                            builder: (context, child) {
                              return Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "LOADING",
                                    style: TextStyle(
                                      color: const Color(0xFFC09D52).withAlpha(
                                        150 +
                                            (105 *
                                                    (sin(
                                                      _controller.value *
                                                          8 * // Pulse 8 times per rotation
                                                          2 *
                                                          3.14159,
                                                    ).abs()))
                                                .toInt(),
                                      ),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 2.5,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  ...List.generate(3, (index) {
                                    final double dotOpacity = (sin(
                                      (_controller.value * 8 * 2 * 3.14159) -
                                          (index * 1.5), // More staggered
                                    ).abs());
                                    return Opacity(
                                      opacity: 0.2 + (0.8 * dotOpacity),
                                      child: Container(
                                        width: 4,
                                        height: 4,
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 2,
                                        ),
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFC09D52),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
