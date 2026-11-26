import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_theme.dart';
import '../models/car.dart';
import '../providers/favorite_provider.dart';
import 'car_image.dart';

class CarCard extends StatelessWidget {
  const CarCard({required this.car, required this.onTap, super.key});

  final Car car;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final favorite = context.watch<FavoriteProvider>().isFavorite(car.id);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 122,
                  width: double.infinity,
                  child: CarImage(imageUrl: car.imageUrl),
                ),
                Positioned(
                  top: 9,
                  right: 9,
                  child: Material(
                    color: const Color.fromRGBO(255, 255, 255, 0.94),
                    shape: const CircleBorder(),
                    child: IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: () =>
                          context.read<FavoriteProvider>().toggle(car.id),
                      icon: Icon(
                        favorite ? Icons.favorite : Icons.favorite_border,
                        color: favorite ? Colors.redAccent : AppColors.ink,
                        size: 19,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 11, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    car.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          size: 16, color: AppColors.gold),
                      const SizedBox(width: 3),
                      Text(
                        car.rating.toStringAsFixed(1),
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      const Spacer(),
                      Text(
                        '\$${car.pricePerDay}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Text('/day',
                          style: TextStyle(
                              color: AppColors.muted, fontSize: 10)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
