import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/car_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/car_card.dart';
import '../../widgets/section_title.dart';
import '../car_details/car_details_screen.dart';
import '../notifications/notifications_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _brands = ['Cadillac', 'Tesla', 'BMW', 'Mazda'];

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    final carProvider = context.watch<CarProvider>();
    final cars = carProvider.visibleCars;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 17, 20, 0),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 23,
                      backgroundColor: const Color(0xFFE9E6DE),
                      child: ClipOval(
                        child: Image.asset(
                          user.photoUrl,
                          width: 46,
                          height: 46,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.person_rounded,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Good morning,',
                              style: TextStyle(
                                  fontSize: 12, color: AppColors.muted)),
                          Text(
                            user.name.split(' ').first,
                            style: const TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ),
                    IconButton.filledTonal(
                      tooltip: 'Notifications',
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                            builder: (_) => const NotificationsScreen()),
                      ),
                      icon: const Icon(Icons.notifications_none_rounded),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
              sliver: SliverToBoxAdapter(
                child: TextField(
                  onChanged: context.read<CarProvider>().search,
                  decoration: const InputDecoration(
                    hintText: 'Search your dream car',
                    prefixIcon: Icon(Icons.search_rounded),
                    suffixIcon: Icon(Icons.tune_rounded),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
              sliver: SliverToBoxAdapter(
                child: SectionTitle(
                  'Brands',
                  action: carProvider.selectedBrand == null ? null : 'Clear',
                  onAction: () => context.read<CarProvider>().selectBrand(null),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 45,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: _brands.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 9),
                  itemBuilder: (context, index) {
                    final brand = _brands[index];
                    final selected = carProvider.selectedBrand == brand;
                    return ChoiceChip(
                      label: Text(brand),
                      selected: selected,
                      onSelected: (_) =>
                          context.read<CarProvider>().selectBrand(brand),
                      selectedColor: AppColors.gold,
                      backgroundColor: Colors.white,
                      side: BorderSide(
                          color: selected ? AppColors.gold : AppColors.line),
                      labelStyle: TextStyle(
                        color: AppColors.ink,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    );
                  },
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 5),
              sliver: const SliverToBoxAdapter(
                child: SectionTitle('Popular cars', action: 'Explore'),
              ),
            ),
            if (cars.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text('No cars match your search.',
                      style: TextStyle(color: AppColors.muted)),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final car = cars[index];
                      return CarCard(
                        car: car,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => CarDetailsScreen(car: car),
                          ),
                        ),
                      );
                    },
                    childCount: cars.length,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 205,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
