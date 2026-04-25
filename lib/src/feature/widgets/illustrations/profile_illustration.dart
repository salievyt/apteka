import 'dart:math' as math;
import 'package:flutter/material.dart';

class ProfileIllustration extends StatelessWidget {
  const ProfileIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest.shortestSide;
        return SizedBox(
          width: constraints.maxWidth,
          height: constraints.maxHeight,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                top: size * 0.05,
                left: size * 0.15,
                child: Transform.rotate(
                  angle: -0.4,
                  child: _ClosedCapsule(size: size * 0.35),
                ),
              ),
              Positioned(
                top: size * 0.08,
                right: size * 0.15,
                child: Transform.rotate(
                  angle: 0.6,
                  child: _OpenGlassJar(size: size * 0.35),
                ),
              ),
              ..._buildScatteredPills(size),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildScatteredPills(double size) {
    final positions = [
      const Offset(0.3, 0.48),
      const Offset(0.45, 0.58),
      const Offset(0.58, 0.5),
      const Offset(0.35, 0.66),
      const Offset(0.5, 0.72),
      const Offset(0.64, 0.66),
      const Offset(0.28, 0.58),
      const Offset(0.42, 0.78),
      const Offset(0.55, 0.8),
      const Offset(0.62, 0.58),
      const Offset(0.7, 0.74),
      const Offset(0.38, 0.86),
    ];
    return positions.asMap().entries.map((entry) {
      final idx = entry.key;
      final pos = entry.value;
      final s = 22.0 + (idx % 3) * 4;
      return Positioned(
        left: pos.dx * size,
        top: pos.dy * size,
        child: _SmallPill(size: s),
      );
    }).toList();
  }
}

class _ClosedCapsule extends StatelessWidget {
  final double size;

  const _ClosedCapsule({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 0.5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(4, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2E7D32), Color(0xFF4CAF50), Color(0xFF66BB6A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
    );
  }
}

class _OpenGlassJar extends StatelessWidget {
  final double size;

  const _OpenGlassJar({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 0.55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size),
        border: Border.all(
          color: const Color(0xFFBDBDBD).withOpacity(0.5),
          width: 2,
        ),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.6),
            const Color(0xFFE0E0E0).withOpacity(0.5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(4, 6),
          ),
        ],
      ),
    );
  }
}

class _SmallPill extends StatelessWidget {
  final double size;

  const _SmallPill({required this.size});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: math.Random(size.toInt()).nextDouble() * math.pi,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const RadialGradient(
            colors: [Color(0xFF8BC53F), Color(0xFF4CAF50), Color(0xFF2E7D32)],
            center: Alignment(-0.3, -0.3),
            radius: 0.9,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 4,
              offset: const Offset(2, 3),
            ),
          ],
        ),
        child: Center(
          child: Container(
            width: size * 0.35,
            height: size * 0.35,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.35),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
