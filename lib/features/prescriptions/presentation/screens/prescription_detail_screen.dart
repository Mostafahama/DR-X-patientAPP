import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class PrescriptionDetailScreen extends StatelessWidget {
  const PrescriptionDetailScreen({super.key, required this.id});
  final String id;
  static const _medicines = [
    _Med('Lisinopril', '10mg', 'Twice daily', '7 days', 'Take with food'),
    _Med('Atorvastatin', '20mg', 'Once daily (night)', '30 days', 'Avoid grapefruit'),
    _Med('Aspirin', '100mg', 'Once daily', '30 days', 'Take after meals'),
  ];

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Prescription Details'), leading: BackButton(onPressed: () => context.pop())),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(tokens.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor card
            Container(
              padding: EdgeInsets.all(tokens.spacingMd),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(tokens.radiusLg), boxShadow: tokens.cardShadow),
              child: Row(
                children: [
                  CircleAvatar(radius: 28, backgroundColor: AppColors.primaryContainer, child: const Icon(Icons.person_rounded, color: Colors.white, size: 28)),
                  const Gap(16),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Dr. Dana Ashraf', style: AppTypography.textTheme.titleMedium?.copyWith(color: AppColors.primary)),
                    Text('Cardiologist', style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.outline)),
                    Text('Prescribed: Jan 10, 2024', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.outline)),
                  ])),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 36), padding: const EdgeInsets.symmetric(horizontal: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                    child: Text('Contact', style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.primary)),
                  ),
                ],
              ),
            ),
            Gap(tokens.spacingLg),
            Text('Medicines', style: AppTypography.textTheme.titleLarge?.copyWith(color: AppColors.primary)),
            const Gap(12),
            ..._medicines.map((m) => Padding(padding: const EdgeInsets.only(bottom: 12), child: _MedCard(med: m))),
            Gap(tokens.spacingLg),
            // Actions row
            Row(children: [
              Expanded(child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download_rounded, size: 18),
                label: const Text('Download PDF'),
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48), side: const BorderSide(color: AppColors.outlineVariant), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))),
              )),
              const Gap(12),
              Expanded(child: FilledButton.icon(
                onPressed: () => context.push('/pharmacy'),
                icon: const Icon(Icons.local_pharmacy_rounded, size: 18),
                label: const Text('Order All'),
                style: FilledButton.styleFrom(backgroundColor: AppColors.secondary, minimumSize: const Size(0, 48), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))),
              )),
            ]),
          ],
        ),
      ),
    );
  }
}

class _MedCard extends StatefulWidget {
  const _MedCard({required this.med});
  final _Med med;
  @override
  State<_MedCard> createState() => _MedCardState();
}

class _MedCardState extends State<_MedCard> {
  bool _expanded = false;
  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(tokens.radiusLg), boxShadow: tokens.cardShadow),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.medication_rounded, color: AppColors.secondary, size: 22)),
                const Gap(12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('${widget.med.name} ${widget.med.dose}', style: AppTypography.textTheme.titleSmall?.copyWith(color: AppColors.primary)),
                  Text(widget.med.frequency, style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.outline)),
                ])),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text(widget.med.duration, style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.w600)),
                  IconButton(icon: Icon(_expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: AppColors.outline), onPressed: () => setState(() => _expanded = !_expanded)),
                ]),
              ],
            ),
          ),
          if (_expanded) Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.info.withOpacity(0.08), borderRadius: BorderRadius.circular(8)),
              child: Text('📋 ${widget.med.instructions}', style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.onSurface)),
            ),
          ),
        ],
      ),
    );
  }
}

class _Med {
  const _Med(this.name, this.dose, this.frequency, this.duration, this.instructions);
  final String name, dose, frequency, duration, instructions;
}
