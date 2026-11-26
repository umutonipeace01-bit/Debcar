import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../navigation/main_navigation.dart';
import '../../widgets/car_image.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/crown_mark.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const _heroImage = 'assets/cars/porsche_911.jpg';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ink,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  CrownMark(size: 28),
                  SizedBox(width: 8),
                  Text(
                    'DEB CARS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                  Spacer(),
                  Text('01 / 01',
                      style: TextStyle(color: Colors.white60, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 32),
              Expanded(
                flex: 6,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const CarImage(imageUrl: _heroImage),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              const Color.fromRGBO(0, 0, 0, 0.60),
                            ],
                          ),
                        ),
                      ),
                      const Positioned(
                        left: 20,
                        bottom: 20,
                        child: Row(
                          children: [
                            Icon(Icons.circle,
                                size: 7, color: AppColors.gold),
                            SizedBox(width: 6),
                            Text(
                              'FIND YOUR NEXT DRIVE',
                              style: TextStyle(
                                color: Colors.white,
                                letterSpacing: 2,
                                fontWeight: FontWeight.w700,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Every journey,\nmade exceptional.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  height: 1.12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Discover and book the perfect car for every road ahead.',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 25),
              CustomButton(
                label: 'Get Started',
                icon: Icons.arrow_forward_rounded,
                backgroundColor: AppColors.gold,
                foregroundColor: AppColors.ink,
                onPressed: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                      builder: (_) => const MainNavigation()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
