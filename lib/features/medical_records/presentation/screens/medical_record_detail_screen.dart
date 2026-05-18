import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class MedicalRecordDetailScreen extends StatelessWidget {
  const MedicalRecordDetailScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Visit Summary'), leading: BackButton(onPressed: () => context.pop()), actions: [
        IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
        IconButton(icon: const Icon(Icons.download_rounded), onPressed: () {}),
      ]),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(tokens.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor card
            Container(
              padding: EdgeInsets.all(tokens.spacingMd),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(tokens.radiusLg), boxShadow: tokens.cardShadow),
              child: Row(children: [
                CircleAvatar(radius: 28, backgroundColor: AppColors.primaryContainer, child: const Icon(Icons.person_rounded, color: Colors.white, size: 28)),
                const Gap(16),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Dr. Dana Ashraf', style: AppTypography.textTheme.titleMedium?.copyWith(color: AppColors.primary)),
                  Text('Cardiologist', style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.outline)),
                ])),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text('May 10, 2024', style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.outline)),
                  Text('30 min', style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.w700)),
                ]),
              ]),
            ),
            Gap(tokens.spacingLg),
            _Section(title: 'Symptoms Reported', content: '• Chest tightness after exercise\n• Mild shortness of breath\n• Occasional fatigue'),
            Gap(tokens.spacingMd),
            _Section(title: 'Diagnosis', content: 'Mild hypertension. Regular monitoring advised with medication adjustment. No immediate concerns at this time.'),
            Gap(tokens.spacingMd),
            _Section(title: 'Medicines Prescribed', content: '• Lisinopril 10mg — Twice daily\n• Aspirin 100mg — Once daily\n• Atorvastatin 20mg — Night'),
            Gap(tokens.spacingMd),
            _Section(title: 'Medical Instructions', content: 'Reduce salt intake. Avoid strenuous exercise for 2 weeks. Monitor BP daily and log readings. Follow-up in 4 weeks.'),
            Gap(tokens.spacingMd),
            _Section(title: 'Warnings & Precautions', highlight: true, content: '⚠️ Avoid alcohol while on Lisinopril\n⚠️ Do not skip doses\n⚠️ Call immediately if chest pain worsens'),
            Gap(tokens.spacingMd),
            Container(
              padding: EdgeInsets.all(tokens.spacingMd),
              decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.08), borderRadius: BorderRadius.circular(tokens.radiusLg), border: Border.all(color: AppColors.secondary.withOpacity(0.2))),
              child: Row(children: [
                const Icon(Icons.event_repeat_rounded, color: AppColors.secondary),
                const Gap(12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Follow-up Schedule', style: AppTypography.textTheme.titleSmall?.copyWith(color: AppColors.secondary)),
                  Text('Next appointment: June 10, 2024', style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.onSurface)),
                ])),
                TextButton(onPressed: () => context.push('/appointments/book'), child: const Text('Book')),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.content, this.highlight = false});
  final String title, content;
  final bool highlight;
  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(tokens.spacingMd),
      decoration: BoxDecoration(
        color: highlight ? AppColors.warning.withOpacity(0.06) : AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(tokens.radiusLg),
        border: highlight ? Border.all(color: AppColors.warning.withOpacity(0.3)) : null,
        boxShadow: highlight ? null : tokens.cardShadow,
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: AppTypography.textTheme.titleSmall?.copyWith(color: highlight ? AppColors.warning : AppColors.secondary, fontWeight: FontWeight.w700)),
        const Gap(8),
        Text(content, style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.onSurface, height: 1.6)),
      ]),
    );
  }
}
