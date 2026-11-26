import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../models/car.dart';
import '../../providers/favorite_provider.dart';
import '../../widgets/car_image.dart';
import '../../widgets/custom_button.dart';

class CarDetailsScreen extends StatelessWidget {
  const CarDetailsScreen({required this.car, super.key});

  final Car car;

  @override
  Widget build(BuildContext context) {
    final favorite =
        context.watch<FavoriteProvider>().isFavorite(car.id);
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.canvas,
            leading: IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back_rounded),
            ),
            actions: [
              IconButton(
                tooltip: favorite ? 'Remove favorite' : 'Add favorite',
                onPressed: () =>
                    context.read<FavoriteProvider>().toggle(car.id),
                icon: Icon(
                  favorite ? Icons.favorite : Icons.favorite_border,
                  color: favorite ? Colors.redAccent : AppColors.ink,
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: SizedBox(
                      height: 235,
                      width: double.infinity,
                      child: CarImage(imageUrl: car.imageUrl),
                    ),
                  ),
                  const SizedBox(height: 23),
                  Row(
                    children: [
                      Expanded(
                        child: Text(car.name,
                            style: const TextStyle(
                                fontSize: 25, fontWeight: FontWeight.w800)),
                      ),
                      const Icon(Icons.star_rounded,
                          color: AppColors.gold, size: 21),
                      const SizedBox(width: 4),
                      Text(car.rating.toStringAsFixed(1),
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    car.description,
                    style: const TextStyle(
                        color: AppColors.muted, height: 1.55, fontSize: 14),
                  ),
                  const SizedBox(height: 25),
                  const Text('Specifications',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 13),
                  Row(
                    children: [
                      _Specification(
                          icon: Icons.event_seat_rounded,
                          label: 'Seats',
                          value: '${car.seats}'),
                      const SizedBox(width: 10),
                      _Specification(
                          icon: Icons.speed_rounded,
                          label: 'Max speed',
                          value: '${car.maxSpeed} km/h'),
                      const SizedBox(width: 10),
                      _Specification(
                          icon: Icons.bolt_rounded,
                          label: 'Engine',
                          value: car.engineOutput),
                    ],
                  ),
                  const SizedBox(height: 26),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Text('Rental price',
                              style: TextStyle(color: AppColors.muted)),
                        ),
                        Text(
                          '\$${car.pricePerDay}',
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.w800),
                        ),
                        const Text('/ day',
                            style: TextStyle(color: AppColors.muted)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 10, 20, 12),
        child: CustomButton(
          label: 'Buy Now',
          icon: Icons.arrow_forward_rounded,
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content:
                    Text('Demo only — no purchase or payment was made.')),
          ),
        ),
      ),
    );
  }
}

class _Specification extends StatelessWidget {
  const _Specification({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 104,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: AppColors.muted),
            const SizedBox(height: 7),
            Text(value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
            const SizedBox(height: 3),
            Text(label,
                style:
                    const TextStyle(fontSize: 10, color: AppColors.muted)),
          ],
        ),
      ),
    );
  }
}
