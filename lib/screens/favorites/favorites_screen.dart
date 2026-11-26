import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/car_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../widgets/car_image.dart';
import '../car_details/car_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteIds = context.watch<FavoriteProvider>().ids;
    final cars = context
        .watch<CarProvider>()
        .cars
        .where((car) => favoriteIds.contains(car.id))
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite cars')),
      body: cars.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.favorite_border_rounded,
                        size: 54, color: AppColors.muted),
                    SizedBox(height: 14),
                    Text('Your saved cars will appear here.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.muted)),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
              itemCount: cars.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final car = cars[index];
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: SizedBox(
                              height: 92,
                              width: 112,
                              child: CarImage(imageUrl: car.imageUrl),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: InkWell(
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) =>
                                      CarDetailsScreen(car: car),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(car.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 15)),
                                  const SizedBox(height: 7),
                                  Row(
                                    children: [
                                      const Icon(Icons.star_rounded,
                                          size: 16, color: AppColors.gold),
                                      const SizedBox(width: 3),
                                      Text(car.rating.toStringAsFixed(1),
                                          style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600)),
                                    ],
                                  ),
                                  const SizedBox(height: 7),
                                  Text('\$${car.pricePerDay} / day',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13)),
                                ],
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Remove from favorites',
                            onPressed: () => context
                                .read<FavoriteProvider>()
                                .toggle(car.id),
                            icon: const Icon(Icons.favorite,
                                color: Colors.redAccent),
                          ),
                        ],
                      ),
                      const SizedBox(height: 11),
                      SizedBox(
                        width: double.infinity,
                        height: 42,
                        child: ElevatedButton(
                          onPressed: () => ScaffoldMessenger.of(context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                  'Demo only — no purchase or payment was made.'),
                            ),
                          ),
                          child: const Text('Buy Now'),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
