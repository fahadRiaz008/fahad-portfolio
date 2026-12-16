import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class ParticleBackground extends StatefulWidget {
  final Widget child;
  final bool isDark;

  const ParticleBackground({
    super.key,
    required this.child,
    required this.isDark,
  });

  @override
  State<ParticleBackground> createState() => _ParticleBackgroundState();
}

class _ParticleBackgroundState extends State<ParticleBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Particle> _particles = [];
  final Random _random = Random();
  static const int _particleCount = 18;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();

    for (int i = 0; i < _particleCount; i++) {
      _particles.add(
        _Particle(
          x: _random.nextDouble(),
          y: _random.nextDouble(),
          radius: _random.nextDouble() * 2.5 + 1.0,
          speedX: (_random.nextDouble() - 0.5) * 0.0008,
          speedY: (_random.nextDouble() - 0.5) * 0.0008,
          opacity: _random.nextDouble() * 0.5 + 0.2,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 680;
    return Stack(
      children: [
        // Subtle ambient gradient background
        Positioned.fill(
          child: Container(
            color: widget.isDark ? AppColors.darkBg : AppColors.lightBg,
          ),
        ),

        // Glowing ambient orbs in background
        Positioned(
          top: -100,
          right: -100,
          child: Container(
            width: 450,
            height: 450,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  (widget.isDark ? AppColors.primary : AppColors.primaryLight)
                      .withAlpha(widget.isDark ? 40 : 25),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        Positioned(
          top: 600,
          left: -150,
          child: Container(
            width: 500,
            height: 500,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  (widget.isDark
                          ? AppColors.secondary
                          : AppColors.secondaryLight)
                      .withAlpha(widget.isDark ? 35 : 20),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        // Animated Particle Mesh (desktop only — keeps mobile scrolling fast)
        if (!isMobile)
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                for (var particle in _particles) {
                  particle.update();
                }
                return CustomPaint(
                  painter: _ParticlePainter(
                    particles: _particles,
                    isDark: widget.isDark,
                  ),
                );
              },
            ),
          ),

        // Main content
        widget.child,
      ],
    );
  }
}

class _Particle {
  double x;
  double y;
  double radius;
  double speedX;
  double speedY;
  double opacity;

  _Particle({
    required this.x,
    required this.y,
    required this.radius,
    required this.speedX,
    required this.speedY,
    required this.opacity,
  });

  void update() {
    x += speedX;
    y += speedY;

    if (x < 0) x = 1.0;
    if (x > 1.0) x = 0.0;
    if (y < 0) y = 1.0;
    if (y > 1.0) y = 0.0;
  }
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final bool isDark;

  _ParticlePainter({required this.particles, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.75;

    final dotColor = isDark ? const Color(0xFF818CF8) : const Color(0xFF6366F1);
    final linkColor = isDark
        ? const Color(0xFF6366F1)
        : const Color(0xFF06B6D4);

    // Draw connecting lines between close particles
    for (int i = 0; i < particles.length; i++) {
      final p1 = particles[i];
      final dx1 = p1.x * size.width;
      final dy1 = p1.y * size.height;

      for (int j = i + 1; j < particles.length; j++) {
        final p2 = particles[j];
        final dx2 = p2.x * size.width;
        final dy2 = p2.y * size.height;

        final dist = sqrt(pow(dx1 - dx2, 2) + pow(dy1 - dy2, 2));
        if (dist < 110) {
          final alpha = ((1.0 - (dist / 110)) * 0.18 * 255).toInt();
          linePaint.color = linkColor.withAlpha(alpha);
          canvas.drawLine(Offset(dx1, dy1), Offset(dx2, dy2), linePaint);
        }
      }

      // Draw particle dot
      paint.color = dotColor.withAlpha(
        (p1.opacity * (isDark ? 180 : 120)).toInt(),
      );
      canvas.drawCircle(Offset(dx1, dy1), p1.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
