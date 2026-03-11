import 'dart:math';
import 'package:flutter/material.dart';
import 'package:ai_vision_journal/core/constants/app_colors.dart';

/// 🌌 Animated 3D Orb Background
/// Creates a stunning animated particle + orb background
class AnimatedOrbBackground extends StatefulWidget {
  const AnimatedOrbBackground({super.key});

  @override
  State<AnimatedOrbBackground> createState() => _AnimatedOrbBackgroundState();
}

class _AnimatedOrbBackgroundState extends State<AnimatedOrbBackground>
    with TickerProviderStateMixin {
  late AnimationController _orb1Controller;
  late AnimationController _orb2Controller;
  late AnimationController _orb3Controller;
  late AnimationController _particleController;

  late Animation<double> _orb1X;
  late Animation<double> _orb1Y;
  late Animation<double> _orb2X;
  late Animation<double> _orb2Y;
  late Animation<double> _orb3X;
  late Animation<double> _orb3Y;

  final List<Particle> _particles = [];

  @override
  void initState() {
    super.initState();
    _initOrbs();
    _initParticles();
  }

  void _initOrbs() {
    _orb1Controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);

    _orb2Controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);

    _orb3Controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);

    _orb1X = Tween<double>(begin: -0.1, end: 0.2).animate(
      CurvedAnimation(parent: _orb1Controller, curve: Curves.easeInOut),
    );
    _orb1Y = Tween<double>(begin: -0.05, end: 0.1).animate(
      CurvedAnimation(parent: _orb1Controller, curve: Curves.easeInOut),
    );

    _orb2X = Tween<double>(begin: 0.1, end: -0.15).animate(
      CurvedAnimation(parent: _orb2Controller, curve: Curves.easeInOut),
    );
    _orb2Y = Tween<double>(begin: 0.05, end: -0.1).animate(
      CurvedAnimation(parent: _orb2Controller, curve: Curves.easeInOut),
    );

    _orb3X = Tween<double>(begin: -0.05, end: 0.1).animate(
      CurvedAnimation(parent: _orb3Controller, curve: Curves.easeInOut),
    );
    _orb3Y = Tween<double>(begin: 0.1, end: -0.05).animate(
      CurvedAnimation(parent: _orb3Controller, curve: Curves.easeInOut),
    );
  }

  void _initParticles() {
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    final rng = Random();
    for (int i = 0; i < 40; i++) {
      _particles.add(Particle(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        size: rng.nextDouble() * 3 + 1,
        speed: rng.nextDouble() * 0.003 + 0.001,
        opacity: rng.nextDouble() * 0.6 + 0.1,
        color: i % 3 == 0
            ? AppColors.primary
            : i % 3 == 1
                ? AppColors.secondary
                : AppColors.accent,
      ));
    }

    _particleController.addListener(() {
      setState(() {
        for (final p in _particles) {
          p.y -= p.speed;
          if (p.y < 0) p.y = 1.0;
        }
      });
    });
  }

  @override
  void dispose() {
    _orb1Controller.dispose();
    _orb2Controller.dispose();
    _orb3Controller.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: size.width,
      height: size.height,
      child: Stack(
        children: [
          // Base gradient
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.authGradient,
            ),
          ),

          // Orb 1 - Purple (top left area)
          AnimatedBuilder(
            animation: _orb1Controller,
            builder: (_, _) => Positioned(
              left: size.width * (0.1 + _orb1X.value),
              top: size.height * (0.05 + _orb1Y.value),
              child: _buildOrb(
                size: 300,
                color: AppColors.primary,
                opacity: 0.15,
              ),
            ),
          ),

          // Orb 2 - Cyan (bottom right area)
          AnimatedBuilder(
            animation: _orb2Controller,
            builder: (_, _) => Positioned(
              right: size.width * (0.0 + _orb2X.value),
              bottom: size.height * (0.15 + _orb2Y.value),
              child: _buildOrb(
                size: 280,
                color: AppColors.secondary,
                opacity: 0.12,
              ),
            ),
          ),

          // Orb 3 - Accent (center)
          AnimatedBuilder(
            animation: _orb3Controller,
            builder: (_, _) => Positioned(
              left: size.width * (0.3 + _orb3X.value),
              top: size.height * (0.3 + _orb3Y.value),
              child: _buildOrb(
                size: 200,
                color: AppColors.accent,
                opacity: 0.08,
              ),
            ),
          ),

          // Floating Particles
          ..._particles.map((p) => Positioned(
                left: p.x * size.width,
                top: p.y * size.height,
                child: Container(
                  width: p.size,
                  height: p.size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: p.color.withValues(alpha: p.opacity),
                    boxShadow: [
                      BoxShadow(
                        color: p.color.withValues(alpha: p.opacity * 0.5),
                        blurRadius: p.size * 2,
                      ),
                    ],
                  ),
                ),
              )),

          // Grid overlay (subtle)
          CustomPaint(
            size: size,
            painter: _GridPainter(),
          ),
        ],
      ),
    );
  }

  Widget _buildOrb({
    required double size,
    required Color color,
    required double opacity,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: opacity),
            color.withValues(alpha: opacity * 0.5),
            Colors.transparent,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
    );
  }
}

class Particle {
  double x, y, size, speed, opacity;
  Color color;

  Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.opacity,
    required this.color,
  });
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.03)
      ..strokeWidth = 1;

    const spacing = 40.0;

    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
