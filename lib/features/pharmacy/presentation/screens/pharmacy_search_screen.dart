import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class PharmacySearchScreen extends StatefulWidget {
  const PharmacySearchScreen({super.key});
  @override
  State<PharmacySearchScreen> createState() => _PharmacySearchScreenState();
}

class _PharmacySearchScreenState extends State<PharmacySearchScreen> {
  final _searchCtrl = TextEditingController();
  bool _searched = false;

  static const _pharmacies = [
    _Pharmacy('Al-Nile Pharmacy', '0.3 km', 4.8, 120, true, '30-45 min'),
    _Pharmacy('Cairo Central Drugs', '1.2 km', 4.6, 89, true, '45-60 min'),
    _Pharmacy('MedPlus Pharmacy', '2.1 km', 4.9, 210, false, 'Out of stock'),
  ];

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Search Medicine'), leading: BackButton(onPressed: () => context.pop())),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg),
            child: TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: 'Search medicine name...',
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.outline),
                suffixIcon: IconButton(icon: const Icon(Icons.near_me_rounded, color: AppColors.secondary), onPressed: () => setState(() => _searched = true)),
              ),
              onSubmitted: (_) => setState(() => _searched = true),
            ),
          ),
          const Gap(16),
          if (_searched)
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg),
                itemCount: _pharmacies.length,
                separatorBuilder: (_, __) => const Gap(12),
                itemBuilder: (ctx, i) => _PharmacyCard(pharmacy: _pharmacies[i], index: i),
              ),
            )
          else
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.local_pharmacy_outlined, size: 72, color: AppColors.outlineVariant),
                    const Gap(16),
                    Text('Search a medicine to find\nnearby pharmacies', textAlign: TextAlign.center, style: AppTypography.textTheme.bodyLarge?.copyWith(color: AppColors.outline)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PharmacyCard extends StatelessWidget {
  const _PharmacyCard({required this.pharmacy, required this.index});
  final _Pharmacy pharmacy;
  final int index;
  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(tokens.radiusLg),
        boxShadow: tokens.cardShadow,
        border: pharmacy.inStock ? Border.all(color: AppColors.secondary.withOpacity(0.2)) : null,
      ),
      child: Column(
        children: [
          Row(children: [
            Container(width: 52, height: 52, decoration: BoxDecoration(color: AppColors.secondaryContainer.withOpacity(0.3), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.local_pharmacy_rounded, color: AppColors.secondary, size: 26)),
            const Gap(14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(pharmacy.name, style: AppTypography.textTheme.titleSmall?.copyWith(color: AppColors.primary)),
              Row(children: [
                const Icon(Icons.location_on_outlined, size: 14, color: AppColors.outline),
                const Gap(4),
                Text(pharmacy.distance, style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.outline)),
                const Gap(12),
                const Icon(Icons.star_rounded, size: 14, color: Colors.amber),
                const Gap(4),
                Text('${pharmacy.rating} (${pharmacy.reviews})', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.outline)),
              ]),
            ])),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: pharmacy.inStock ? AppColors.secondary.withOpacity(0.1) : AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(pharmacy.inStock ? 'In Stock' : 'Out of Stock', style: AppTypography.textTheme.labelSmall?.copyWith(color: pharmacy.inStock ? AppColors.secondary : AppColors.error, fontWeight: FontWeight.w700)),
            ),
          ]),
          if (pharmacy.inStock) ...[
            const Gap(12),
            Row(children: [
              Expanded(child: Row(children: [
                const Icon(Icons.delivery_dining_rounded, size: 18, color: AppColors.info),
                const Gap(6),
                Text('Delivery: ${pharmacy.deliveryTime}', style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.onSurface)),
              ])),
              FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(backgroundColor: AppColors.primary, minimumSize: const Size(0, 36), padding: const EdgeInsets.symmetric(horizontal: 20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                child: Text('Order', style: AppTypography.textTheme.labelLarge?.copyWith(color: Colors.white)),
              ),
            ]),
          ],
        ],
      ),
    ).animate(delay: (index * 80).ms).fadeIn(duration: 300.ms).slideY(begin: 0.05, duration: 300.ms);
  }
}

class _Pharmacy {
  const _Pharmacy(this.name, this.distance, this.rating, this.reviews, this.inStock, this.deliveryTime);
  final String name, distance, deliveryTime;
  final double rating;
  final int reviews;
  final bool inStock;
}
