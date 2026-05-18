import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class AppointmentDetailScreen extends StatelessWidget {
  const AppointmentDetailScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Appointment Detail'), leading: BackButton(onPressed: () => context.pop())),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(tokens.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor card
            Container(
              padding: EdgeInsets.all(tokens.spacingLg),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(tokens.radiusXl), boxShadow: tokens.cardShadow),
              child: Column(
                children: [
                  CircleAvatar(radius: 48, backgroundColor: AppColors.primaryContainer, child: const Icon(Icons.person_rounded, color: Colors.white, size: 48)),
                  const Gap(12),
                  Text('Dr. Dana Ashraf', style: AppTypography.textTheme.headlineSmall?.copyWith(color: AppColors.primary)),
                  Text('Cardiologist', style: AppTypography.textTheme.bodyLarge?.copyWith(color: AppColors.outline)),
                  const Gap(4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                      const Gap(4),
                      Text('4.9 (320 reviews)', style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.outline)),
                    ],
                  ),
                  const Gap(16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _DoctorAction(icon: Icons.location_on_outlined, label: 'Location', color: AppColors.secondary),
                      _DoctorAction(icon: Icons.phone_outlined, label: 'Call', color: AppColors.secondary),
                      _DoctorAction(icon: Icons.chat_bubble_outline_rounded, label: 'Message', color: AppColors.secondary),
                    ],
                  ),
                ],
              ),
            ),
            Gap(tokens.spacingLg),
            // Details
            Text('Appointment Details', style: AppTypography.textTheme.titleLarge?.copyWith(color: AppColors.primary)),
            const Gap(16),
            Container(
              padding: EdgeInsets.all(tokens.spacingMd),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(tokens.radiusLg), boxShadow: tokens.cardShadow),
              child: Column(
                children: [
                  _DetailRow(icon: Icons.calendar_today_outlined, label: 'Date', value: 'January 15, 2024'),
                  _DetailRow(icon: Icons.schedule_outlined, label: 'Time', value: '10:30 AM'),
                  _DetailRow(icon: Icons.location_on_outlined, label: 'Location', value: 'Al-Nile Medical Center, Cairo'),
                  _DetailRow(icon: Icons.confirmation_number_outlined, label: 'Confirmation', value: 'APT-2024-001'),
                  _DetailRow(icon: Icons.timer_outlined, label: 'Duration', value: '30 minutes'),
                ],
              ),
            ),
            Gap(tokens.spacingLg),
            // Pre-appointment tips
            Container(
              padding: EdgeInsets.all(tokens.spacingMd),
              decoration: BoxDecoration(color: AppColors.info.withOpacity(0.08), borderRadius: BorderRadius.circular(tokens.radiusLg), border: Border.all(color: AppColors.info.withOpacity(0.2))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Icon(Icons.lightbulb_outline_rounded, color: AppColors.info, size: 20),
                    const Gap(8),
                    Text('Tips', style: AppTypography.textTheme.titleSmall?.copyWith(color: AppColors.info)),
                  ]),
                  const Gap(8),
                  Text('• Prepare any documents you may need', style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.onSurface)),
                  const Gap(4),
                  Text('• Arrive 10 minutes early', style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.onSurface)),
                ],
              ),
            ),
            Gap(tokens.spacingXl),
            // Actions
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 52), side: const BorderSide(color: AppColors.outlineVariant), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26))),
              child: Text('Reschedule', style: AppTypography.textTheme.labelLarge?.copyWith(color: AppColors.primary, fontSize: 16)),
            ),
            const Gap(12),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 52), foregroundColor: AppColors.error, side: const BorderSide(color: AppColors.outlineVariant), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26))),
              child: Text('Cancel Appointment', style: AppTypography.textTheme.labelLarge?.copyWith(color: AppColors.error, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}

class _DoctorAction extends StatelessWidget {
  const _DoctorAction({required this.icon, required this.label, required this.color});
  final IconData icon;
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        width: 48, height: 48,
        decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
        child: Icon(icon, color: color, size: 22),
      ),
      const Gap(6),
      Text(label, style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.outline)),
    ]);
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label, value;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(children: [
        Icon(icon, size: 20, color: AppColors.secondary),
        const Gap(12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.outline)),
          Text(value, style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.onSurface, fontWeight: FontWeight.w600)),
        ]),
      ]),
    );
  }
}
