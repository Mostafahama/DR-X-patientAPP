import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});
  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  final List<_Reminder> _reminders = [
    _Reminder('Lisinopril 10mg', '9:00 AM', '1 tablet', 'Take with food', false),
    _Reminder('Aspirin 100mg', '1:00 PM', '1 tablet', 'After meals', false),
    _Reminder('Atorvastatin 20mg', '10:00 PM', '1 tablet', 'Before sleep', false),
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Today's Reminders", style: AppTypography.textTheme.headlineMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w800)),
                  IconButton(
                    icon: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
                    ),
                    onPressed: () => _showAddReminderSheet(context),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg),
                itemCount: _reminders.length,
                separatorBuilder: (_, __) => const Gap(12),
                itemBuilder: (ctx, i) => _ReminderCard(
                  reminder: _reminders[i],
                  index: i,
                  onTake: () => setState(() => _reminders[i] = _reminders[i].copyWith(taken: true)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddReminderSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: _AddReminderSheet(onAdd: (r) {
          setState(() => _reminders.add(r));
          Navigator.pop(ctx);
        }),
      ),
    );
  }
}

class _ReminderCard extends StatelessWidget {
  const _ReminderCard({required this.reminder, required this.index, required this.onTake});
  final _Reminder reminder;
  final int index;
  final VoidCallback onTake;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final taken = reminder.taken;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: taken ? AppColors.secondary.withOpacity(0.06) : AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(tokens.radiusLg),
        border: Border.all(color: taken ? AppColors.secondary.withOpacity(0.3) : Colors.transparent),
        boxShadow: taken ? null : tokens.cardShadow,
      ),
      child: Row(
        children: [
          // Time badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: taken ? AppColors.secondary.withOpacity(0.1) : AppColors.primaryContainer.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(reminder.time, style: AppTypography.textTheme.labelLarge?.copyWith(color: taken ? AppColors.secondary : AppColors.primary, fontWeight: FontWeight.w700)),
          ),
          const Gap(14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(reminder.name, style: AppTypography.textTheme.titleSmall?.copyWith(color: taken ? AppColors.secondary : AppColors.primary, decoration: taken ? TextDecoration.lineThrough : null)),
              Text('${reminder.dosage} • ${reminder.instruction}', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.outline)),
            ]),
          ),
          if (!taken)
            GestureDetector(
              onTap: onTake,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(20)),
                child: Text('Take', style: AppTypography.textTheme.labelLarge?.copyWith(color: Colors.white)),
              ),
            )
          else
            const Icon(Icons.check_circle_rounded, color: AppColors.secondary, size: 28),
        ],
      ),
    ).animate(delay: (index * 70).ms).fadeIn(duration: 300.ms).slideY(begin: 0.05, duration: 300.ms);
  }
}

class _AddReminderSheet extends StatefulWidget {
  const _AddReminderSheet({required this.onAdd});
  final ValueChanged<_Reminder> onAdd;
  @override
  State<_AddReminderSheet> createState() => _AddReminderSheetState();
}

class _AddReminderSheetState extends State<_AddReminderSheet> {
  final _nameCtrl = TextEditingController();
  final _doseCtrl = TextEditingController();
  String _time = '8:00 AM';

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: EdgeInsets.all(tokens.spacingLg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Add Reminder', style: AppTypography.textTheme.headlineSmall?.copyWith(color: AppColors.primary)),
          const Gap(16),
          TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Medicine Name', prefixIcon: Icon(Icons.medication_rounded))),
          const Gap(12),
          TextField(controller: _doseCtrl, decoration: const InputDecoration(labelText: 'Dosage', prefixIcon: Icon(Icons.medical_information_rounded))),
          const Gap(20),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: () {
                if (_nameCtrl.text.isNotEmpty) {
                  widget.onAdd(_Reminder(_nameCtrl.text, _time, _doseCtrl.text.isEmpty ? '1 tablet' : _doseCtrl.text, 'As prescribed', false));
                }
              },
              style: FilledButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26))),
              child: const Text('Add Reminder'),
            ),
          ),
          Gap(tokens.spacingMd),
        ],
      ),
    );
  }
}

class _Reminder {
  const _Reminder(this.name, this.time, this.dosage, this.instruction, this.taken);
  final String name, time, dosage, instruction;
  final bool taken;
  _Reminder copyWith({bool? taken}) => _Reminder(name, time, dosage, instruction, taken ?? this.taken);
}
