import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import 'loading_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _fadeController;
  late AnimationController _shimmerController;
  late AnimationController _orbController;

  late Animation<double> _floatAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();

    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _orbController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _floatAnimation = Tween<double>(begin: -12, end: 12).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));

    _shimmerAnimation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _floatController.dispose();
    _fadeController.dispose();
    _shimmerController.dispose();
    _orbController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0A0A0A), Color(0xFF0D0D0D), Color(0xFF111111)],
          ),
        ),
        child: Stack(
          children: [
            // --- Floating background orbs ---
            _buildOrb(top: -80, left: -80, size: 260, opacity: 0.10),
            _buildOrb(bottom: -60, right: -60, size: 240, opacity: 0.08),
            _buildOrb(top: 200, right: -40, size: 160, opacity: 0.05),

            // Animated particle dots
            ..._buildParticles(context),

            // Main content with fade in
            FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 2),

                  // --- Floating Bitcoin icon ---
                  AnimatedBuilder(
                    animation: _floatAnimation,
                    builder: (_, _) => Transform.translate(
                      offset: Offset(0, _floatAnimation.value),
                      child: _buildCryptoIcon(),
                    ),
                  ),

                  const SizedBox(height: 44),

                  // --- NIELS NAME with glow ---
                  _buildNameText(),

                  const SizedBox(height: 16),

                  // Subtitle
                  Text(
                    'Tu billetera cripto inteligente',
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      color: Colors.white38,
                      letterSpacing: 0.5,
                    ),
                  ),

                  const SizedBox(height: 50),

                  // --- Stats row ---
                  _buildStatsRow(),

                  const SizedBox(height: 52),

                  // --- CTA Button ---
                  _buildEnterButton(context),

                  const SizedBox(height: 20),

                  Text(
                    'Seguro · Rápido · Confiable',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: Colors.white24,
                      letterSpacing: 1.2,
                    ),
                  ),

                  const Spacer(flex: 2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrb({
    double? top,
    double? bottom,
    double? left,
    double? right,
    required double size,
    required double opacity,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: AnimatedBuilder(
        animation: _orbController,
        builder: (_, _) => Transform.rotate(
          angle: _orbController.value * 2 * math.pi * 0.1,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFFFF6B00).withOpacity(opacity * 2),
                  const Color(0xFFFF6B00).withOpacity(0),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildParticles(BuildContext context) {
    final positions = [
      [0.15, 0.25],
      [0.82, 0.18],
      [0.65, 0.72],
      [0.08, 0.68],
      [0.90, 0.55],
      [0.45, 0.12],
    ];
    return positions.map((pos) {
      return Positioned(
        left: MediaQuery.sizeOf(context).width * pos[0],
        top: MediaQuery.sizeOf(context).height * pos[1],
        child: AnimatedBuilder(
          animation: _floatController,
          builder: (_, _) => Opacity(
            opacity: 0.2 + _floatController.value * 0.15,
            child: Container(
              width: 3,
              height: 3,
              decoration: const BoxDecoration(
                color: Color(0xFFFF6B00),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      );
    }).toList();
  }

  Widget _buildCryptoIcon() {
    return AnimatedBuilder(
      animation: _shimmerAnimation,
      builder: (_, _) => Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: const [Color(0xFFFF8C00), Color(0xFFFF4500)],
            begin: Alignment((_shimmerAnimation.value - 1).clamp(-1, 1), -0.5),
            end: Alignment((_shimmerAnimation.value).clamp(-1, 1), 0.5),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFF6B00).withOpacity(0.55),
              blurRadius: 40,
              spreadRadius: 8,
            ),
            BoxShadow(
              color: const Color(0xFFFF4500).withOpacity(0.25),
              blurRadius: 70,
              spreadRadius: 15,
            ),
          ],
        ),
        child: const Icon(
          Icons.currency_bitcoin,
          size: 64,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildNameText() {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFFFFFFFF), Color(0xFFFF8C00), Color(0xFFFFFFFF)],
            stops: [0.0, 0.5, 1.0],
          ).createShader(bounds),
          child: Text(
            '¡Hola, Niels! 👋',
            style: GoogleFonts.outfit(
              fontSize: 44,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 3,
          width: 80,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFF8C00), Color(0xFFFF4500)],
            ),
            borderRadius: BorderRadius.circular(100),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF6B00).withValues(alpha: 0.8),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStat('BTC', '\$61,240', '+2.4%'),
          _buildDivider(),
          _buildStat('ETH', '\$3,820', '+1.1%'),
          _buildDivider(),
          _buildStat('SOL', '\$142.5', '+4.8%'),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(width: 1, height: 36, color: Colors.white10);
  }

  Widget _buildStat(String coin, String price, String change) {
    return Column(
      children: [
        Text(
          coin,
          style: GoogleFonts.outfit(
            fontSize: 13,
            color: Colors.white38,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          price,
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          change,
          style: GoogleFonts.outfit(
            fontSize: 12,
            color: const Color(0xFF4CAF50),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildEnterButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: GestureDetector(
        onTap: () {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (_, _, _) => const LoadingScreen(),
              transitionsBuilder: (_, animation, _, child) {
                return FadeTransition(opacity: animation, child: child);
              },
              transitionDuration: const Duration(milliseconds: 400),
            ),
          );
        },
        child: AnimatedBuilder(
          animation: _shimmerAnimation,
          builder: (_, _) => Container(
            width: double.infinity,
            height: 58,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: const [Color(0xFFFF8C00), Color(0xFFFF4500)],
                begin: Alignment((_shimmerAnimation.value - 1).clamp(-1, 1), 0),
                end: Alignment(_shimmerAnimation.value.clamp(-1, 1), 0),
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF6B00).withOpacity(0.5),
                  blurRadius: 20,
                  spreadRadius: 2,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.rocket_launch_rounded,
                  color: Colors.white,
                  size: 22,
                ),
                const SizedBox(width: 10),
                Text(
                  'Entrar a mi Billetera',
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
