import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class AppointmentsListScreen extends StatefulWidget {
  const AppointmentsListScreen({super.key});
  @override
  State<AppointmentsListScreen> createState() => _AppointmentsListScreenState();
}

class _AppointmentsListScreenState extends State<AppointmentsListScreen> {
  int _tab = 0;
  static const _tabs = ['Upcoming', 'Past', 'Cancelled'];

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg, vertical: tokens.spacingMd),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Appointments', style: AppTypography.textTheme.headlineLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w800)),
                  FilledButton.icon(
                    onPressed: () => context.push('/appointments/book'),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Book'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      minimumSize: const Size(0, 40),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                ],
              ),
            ),
            // Tab pills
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
                        child: Text(
                          e.value,
                          style: AppTypography.textTheme.labelLarge?.copyWith(
                            color: sel ? Colors.white : AppColors.outline,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const Gap(16),
            // Appointment list
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg),
                children: [
                  if (_tab == 0) ...[
                    _AppointmentCard(
                      doctor: 'Dr. Dana Ashraf',
                      specialty: 'Cardiologist',
                      date: 'Jan 15, 2024',
                      time: '10:30 AM',
                      location: 'Al-Nile Medical Center',
                      status: 'Confirmed',
                      statusColor: AppColors.secondary,
                      type: 'In Person',
                    ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.05),
                    const Gap(16),
                    _AppointmentCard(
                      doctor: 'Dr. Sara Ali',
                      specialty: 'Dermatology',
                      date: 'Jan 19, 2024',
                      time: '2:00 PM',
                      location: 'Online Consultation',
                      status: 'Pending',
                      statusColor: Colors.amber,
                      type: 'Online',
                    ).animate().fadeIn(delay: 100.ms, duration: 350.ms).slideY(begin: 0.05, delay: 100.ms),
                    const Gap(16),
                    _HelpBanner(),
                  ] else
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 80),
                        child: Column(
                          children: [
                            Icon(Icons.calendar_today_outlined, size: 64, color: AppColors.outlineVariant),
                            const Gap(16),
                            Text('No ${_tabs[_tab].toLowerCase()} appointments', style: AppTypography.textTheme.titleLarge?.copyWith(color: AppColors.outline)),
                          ],
                        ),
                      ),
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

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard({
    required this.doctor, required this.specialty, required this.date,
    required this.time, required this.location, required this.status,
    required this.statusColor, required this.type,
  });
  final String doctor, specialty, date, time, location, status, type;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return GestureDetector(
      onTap: () => context.push('/appointments/1'),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(tokens.radiusXl),
          boxShadow: tokens.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                  child: Text(status, style: AppTypography.textTheme.labelSmall?.copyWith(color: statusColor, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: AppColors.surfaceContainerHigh, borderRadius: BorderRadius.circular(8)),
                  child: Text(type, style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            const Gap(16),
            Row(
              children: [
                CircleAvatar(radius: 28, backgroundColor: AppColors.primaryContainer, child: const Icon(Icons.person_rounded, color: Colors.white, size: 28)),
                const Gap(16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(doctor, style: AppTypography.textTheme.titleMedium?.copyWith(color: AppColors.primary)),
                    Text(specialty, style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.outline)),
                  ],
                ),
              ],
            ),
            const Gap(16),
            const Divider(color: AppColors.surfaceContainerHigh, height: 1),
            const Gap(12),
            Row(
              children: [
                _MiniInfo(icon: Icons.calendar_today_outlined, label: date, color: AppColors.secondary),
                const Gap(20),
                _MiniInfo(icon: Icons.schedule_outlined, label: time, color: AppColors.secondary),
              ],
            ),
            const Gap(10),
            _MiniInfo(icon: Icons.location_on_outlined, label: location, color: AppColors.outline),
            const Gap(16),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () => context.push('/appointments/1'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      minimumSize: const Size(0, 44),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                    ),
                    child: const Text('View Details'),
                  ),
                ),
                if (status == 'Confirmed') ...[
                  const Gap(12),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 44),
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.outlineVariant),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                    ),
                    child: const Text('Cancel'),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniInfo extends StatelessWidget {
  const _MiniInfo({required this.icon, required this.label, required this.color});
  final IconData icon;
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const Gap(6),
        Text(label, style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.onSurface)),
      ],
    );
  }
}

class _HelpBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: EdgeInsets.all(tokens.spacingLg),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(tokens.radiusXl),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Need help finding a doctor?', style: AppTypography.textTheme.titleMedium?.copyWith(color: Colors.white)),
                const Gap(4),
                Text('Our experts are here 24/7', style: AppTypography.textTheme.bodyMedium?.copyWith(color: Colors.white54)),
              ],
            ),
          ),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.secondary,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              minimumSize: const Size(0, 40),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: Text('Chat Now', style: AppTypography.textTheme.labelLarge?.copyWith(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
