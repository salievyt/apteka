import 'package:flutter/material.dart';

class PillIllustration extends StatelessWidget {
  const PillIllustration({super.key});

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
              Container(
                width: size * 0.85,
                height: size * 0.85,
                decoration: const BoxDecoration(
                  color: Color(0xFFF3F3F3),
                  shape: BoxShape.circle,
                ),
              ),
              Positioned(
                left: 20,
                top: size * 0.35,
                child: _CapsulePill(width: size * 0.55, height: size * 0.28),
              ),
              Positioned(
                right: 8,
                top: size * 0.08,
                child: _MedicineCard(
                  name: 'Амоксацилин',
                  price: 'N2,700',
                  address: 'Араванский 12б',
                  rating: '3.5',
                  distance: '1.7 км',
                ),
              ),
              Positioned(
                right: -8,
                top: size * 0.40,
                child: _MedicineCard(
                  name: 'Augmention',
                  price: 'N4,500',
                  address: 'Раимбекова 16а',
                  rating: '4.1',
                  distance: '3.5 км',
                ),
              ),
              Positioned(
                right: 4,
                top: size * 0.72,
                child: _MedicineCard(
                  name: 'Riboflavin',
                  price: 'N3,800',
                  address: 'Зайнабидинова 15а',
                  rating: '3.2',
                  distance: '0.8 км',
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CapsulePill extends StatelessWidget {
  final double width;
  final double height;

  const _CapsulePill({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.5,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(height / 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(4, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(height / 2),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF6BA82F), Color(0xFF8BC53F)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFF8F8F8), Color(0xFFE0E0E0)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MedicineCard extends StatelessWidget {
  final String name;
  final String price;
  final String address;
  final String rating;
  final String distance;

  const _MedicineCard({
    required this.name,
    required this.price,
    required this.address,
    required this.rating,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF8BC53F),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                address,
                style: const TextStyle(
                  fontSize: 9,
                  color: Color(0xFF9E9E9E),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Color(0xFFFFC107), size: 10),
                    const SizedBox(width: 2),
                    Text(
                      rating,
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFFEEF7E0),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              distance,
              style: const TextStyle(
                fontSize: 9,
                color: Color(0xFF6BA82F),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
