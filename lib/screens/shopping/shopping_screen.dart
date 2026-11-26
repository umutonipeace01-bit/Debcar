import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/car_provider.dart';
import '../../widgets/car_card.dart';
import '../../widgets/section_title.dart';
import '../car_details/car_details_screen.dart';
import '../wallet/wallet_screen.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cars = context.watch<CarProvider>().visibleCars;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop cars'),
        actions: [
          IconButton(
            tooltip: 'Wallet',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                  builder: (_) => const WalletScreen()),
            ),
            icon: const Icon(Icons.account_balance_wallet_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 5, 20, 16),
            sliver: SliverToBoxAdapter(
              child: TextField(
                onChanged: context.read<CarProvider>().search,
                decoration: const InputDecoration(
                  hintText: 'Search cars to rent',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 5),
            sliver: const SliverToBoxAdapter(
              child: SectionTitle('Available cars'),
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
    );
  }
}
