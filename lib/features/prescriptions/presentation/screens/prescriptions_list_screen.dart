import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class PrescriptionsListScreen extends StatefulWidget {
  const PrescriptionsListScreen({super.key});
  @override
  State<PrescriptionsListScreen> createState() => _PrescriptionsListScreenState();
}

class _PrescriptionsListScreenState extends State<PrescriptionsListScreen> {
  int _tab = 0;
  static const _tabs = ['Active', 'Completed', 'Expired'];

  static const _prescriptions = [
    _Rx('Dr. Dana Ashraf', 'Jan 10, 2024', ['Lisinopril 10mg', 'Atorvastatin 20mg', 'Aspirin 100mg'], true),
    _Rx('Dr. Sara Ali', 'Jan 5, 2024', ['Cetirizine 10mg', 'Fluticasone Spray'], true),
  ];

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg, vertical: tokens.spacingMd),
              child: Row(
                children: [
                  Text('Prescriptions', style: AppTypography.textTheme.headlineLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w800)),
                  const Gap(8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                    child: Text('${_prescriptions.length} Active', style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg),
              child: Row(
                children: _tabs.asMap().entries.map((e) {
                  final sel = e.key == _tab;
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GestureDetector(
                      onTap: () => setState(() => _tab = e.key),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                        decoration: BoxDecoration(
                          color: sel ? AppColors.primary : AppColors.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: sel ? null : [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2))],
                        ),
                        child: Text(e.value, style: AppTypography.textTheme.labelLarge?.copyWith(color: sel ? Colors.white : AppColors.outline, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const Gap(16),
            Expanded(
              child: _tab == 0
                  ? ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg),
                      itemCount: _prescriptions.length,
                      separatorBuilder: (_, __) => const Gap(16),
                      itemBuilder: (ctx, i) => _PrescriptionCard(rx: _prescriptions[i], index: i),
                    )
                  : Center(child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.medication_outlined, size: 64, color: AppColors.outlineVariant),
                        const Gap(16),
                        Text('No ${_tabs[_tab].toLowerCase()} prescriptions', style: AppTypography.textTheme.titleLarge?.copyWith(color: AppColors.outline)),
                      ],
                    )),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrescriptionCard extends StatelessWidget {
  const _PrescriptionCard({required this.rx, required this.index});
  final _Rx rx;
  final int index;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return GestureDetector(
      onTap: () => context.push('/prescriptions/1'),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(tokens.radiusXl),
          border: const Border(left: BorderSide(color: AppColors.secondary, width: 4)),
          boxShadow: tokens.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(rx.doctor, style: AppTypography.textTheme.titleSmall?.copyWith(color: AppColors.primary)),
                Text(rx.date, style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.outline)),
              ],
            ),
            const Gap(12),
            ...rx.medicines.take(2).map((m) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(children: [
                Container(width: 6, height: 6, decoration: BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle)),
                const Gap(8),
                Text(m, style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.onSurface)),
              ]),
            )),
            if (rx.medicines.length > 2)
              Text('+${rx.medicines.length - 2} more medicines', style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.outline)),
            const Gap(16),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: FilledButton(
                onPressed: () => context.push('/pharmacy'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                ),
                child: Text('Order Now', style: AppTypography.textTheme.labelLarge?.copyWith(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: (index * 80).ms).fadeIn(duration: 350.ms).slideY(begin: 0.05, duration: 350.ms);
  }
}

class _Rx {
  const _Rx(this.doctor, this.date, this.medicines, this.active);
  final String doctor, date;
  final List<String> medicines;
  final bool active;
}
