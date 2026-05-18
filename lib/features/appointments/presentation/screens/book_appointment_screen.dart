import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class BookAppointmentScreen extends StatefulWidget {
  const BookAppointmentScreen({super.key});

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  int _step = 0; // 0: Date & Time, 1: Details, 2: Payment
  int _selectedDateIndex = 0;
  int _selectedTimeIndex = -1;
  int _appointmentType = 0; // 0: In Person, 1: Online
  int _paymentMethod = 0; // 0: Card, 1: Fawry, 2: Cash

  final _reasonCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  final List<Map<String, String>> _dates = [
    {'day': 'Mon', 'date': '14'},
    {'day': 'Tue', 'date': '15'},
    {'day': 'Wed', 'date': '16'},
    {'day': 'Thu', 'date': '17'},
    {'day': 'Fri', 'date': '18'},
    {'day': 'Sat', 'date': '19'},
    {'day': 'Sun', 'date': '20'},
  ];

  final List<String> _times = [
    '09:00 AM',
    '09:30 AM',
    '10:00 AM',
    '10:30 AM', // disabled
    '11:00 AM',
    '11:30 AM',
  ];

  @override
  void dispose() {
    _reasonCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_step < 2) {
      setState(() => _step++);
    } else {
      context.go('/home'); // Or success screen
    }
  }

  void _prevStep() {
    if (_step > 0) {
      setState(() => _step--);
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.8),
        elevation: 0,
        scrolledUnderElevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ColorFilter.mode(Colors.white.withOpacity(0.8), BlendMode.srcOver),
            child: Container(color: Colors.transparent),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.primary),
          onPressed: _prevStep,
        ),
        title: Text(
          'Book Appointment',
          style: AppTypography.textTheme.titleMedium?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Text(
                'Doctor X',
                style: AppTypography.textTheme.titleMedium?.copyWith(
                  color: AppColors.primaryContainer,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Step Indicator
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
              child: Row(
                children: [
                  _buildStepIndicator(0, 'Date & Time'),
                  Expanded(child: Container(height: 2, color: _step >= 1 ? AppColors.primary : AppColors.surfaceContainerHighest, margin: const EdgeInsets.only(bottom: 24))),
                  _buildStepIndicator(1, 'Details'),
                  Expanded(child: Container(height: 2, color: _step >= 2 ? AppColors.primary : AppColors.surfaceContainerHighest, margin: const EdgeInsets.only(bottom: 24))),
                  _buildStepIndicator(2, 'Payment'),
                ],
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _buildCurrentStep(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator(int stepIndex, String title) {
    final isActive = _step == stepIndex;
    final isCompleted = _step > stepIndex;
    final color = isActive || isCompleted ? AppColors.primary : AppColors.surfaceContainerHighest;
    final textColor = isActive || isCompleted ? Colors.white : AppColors.outline;
    
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: isActive ? Border.all(color: AppColors.primaryContainer.withOpacity(0.3), width: 4) : null,
          ),
          child: Center(
            child: isCompleted
                ? const Icon(Icons.check, color: Colors.white, size: 20)
                : Text(
                    '${stepIndex + 1}',
                    style: AppTypography.textTheme.labelSmall?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ),
        const Gap(8),
        Text(
          title,
          style: AppTypography.textTheme.labelSmall?.copyWith(
            color: isActive ? AppColors.primary : AppColors.outline,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildCurrentStep() {
    switch (_step) {
      case 0:
        return _buildDateTimeStep().animate().fadeIn().slideX(begin: 0.1);
      case 1:
        return _buildDetailsStep().animate().fadeIn().slideX(begin: 0.1);
      case 2:
        return _buildPaymentStep().animate().fadeIn().slideX(begin: 0.1);
      default:
        return const SizedBox();
    }
  }

  Widget _buildDateTimeStep() {
    return Container(
      key: const ValueKey(0),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Select Date',
                style: AppTypography.textTheme.titleMedium?.copyWith(color: AppColors.onSurface, fontWeight: FontWeight.w700),
              ),
              Text(
                'Oct 2024',
                style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const Gap(16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              children: List.generate(_dates.length, (index) {
                final isSelected = _selectedDateIndex == index;
                final date = _dates[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: InkWell(
                    onTap: () => setState(() => _selectedDateIndex = index),
                    borderRadius: BorderRadius.circular(16),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 56,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16),
                        border: isSelected ? null : Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
                        boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))] : null,
                      ),
                      child: Column(
                        children: [
                          Text(
                            date['day']!,
                            style: AppTypography.textTheme.labelSmall?.copyWith(
                              color: isSelected ? Colors.white.withOpacity(0.8) : AppColors.onSurfaceVariant,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Gap(4),
                          Text(
                            date['date']!,
                            style: AppTypography.textTheme.titleMedium?.copyWith(
                              color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const Gap(32),
          
          Text(
            'Available Times',
            style: AppTypography.textTheme.titleMedium?.copyWith(color: AppColors.onSurface, fontWeight: FontWeight.w700),
          ),
          const Gap(16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 2.5,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: _times.length,
            itemBuilder: (context, index) {
              final isSelected = _selectedTimeIndex == index;
              final isDisabled = index == 3; // 10:30 AM disabled
              return InkWell(
                onTap: isDisabled ? null : () => setState(() => _selectedTimeIndex = index),
                borderRadius: BorderRadius.circular(24),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : (isDisabled ? AppColors.surfaceContainerLow : Colors.transparent),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : (isDisabled ? Colors.transparent : AppColors.primary),
                    ),
                    boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))] : null,
                  ),
                  child: Center(
                    child: Text(
                      _times[index],
                      style: AppTypography.textTheme.bodyMedium?.copyWith(
                        color: isSelected ? Colors.white : (isDisabled ? AppColors.outlineVariant : AppColors.primary),
                        fontWeight: FontWeight.w600,
                        decoration: isDisabled ? TextDecoration.lineThrough : null,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const Gap(32),
          
          Text(
            'Appointment Type',
            style: AppTypography.textTheme.titleMedium?.copyWith(color: AppColors.onSurface, fontWeight: FontWeight.w700),
          ),
          const Gap(16),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _appointmentType = 0),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _appointmentType == 0 ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: _appointmentType == 0 ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))] : null,
                      ),
                      child: Center(
                        child: Text(
                          'In Person',
                          style: AppTypography.textTheme.labelMedium?.copyWith(
                            color: _appointmentType == 0 ? AppColors.primary : AppColors.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _appointmentType = 1),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _appointmentType == 1 ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: _appointmentType == 1 ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))] : null,
                      ),
                      child: Center(
                        child: Text(
                          'Online',
                          style: AppTypography.textTheme.labelMedium?.copyWith(
                            color: _appointmentType == 1 ? AppColors.primary : AppColors.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Gap(32),
          
          SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton(
              onPressed: _selectedTimeIndex != -1 ? _nextStep : null,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 4,
                shadowColor: AppColors.primary.withOpacity(0.4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Next',
                    style: AppTypography.textTheme.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                  ),
                  const Gap(8),
                  const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 20),
                ],
              ),
            ),
          ),
          const Gap(16),
        ],
      ),
    );
  }

  Widget _buildDetailsStep() {
    return Container(
      key: const ValueKey(1),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Reason for visit',
            style: AppTypography.textTheme.titleMedium?.copyWith(color: AppColors.onSurface, fontWeight: FontWeight.w700),
          ),
          const Gap(16),
          TextField(
            controller: _reasonCtrl,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Describe your symptoms or reason for visit...',
              hintStyle: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.outlineVariant),
              fillColor: AppColors.surfaceContainerLow,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: AppColors.outlineVariant.withOpacity(0.3)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: AppColors.outlineVariant.withOpacity(0.3)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
            ),
          ),
          const Gap(24),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Medical notes',
                style: AppTypography.textTheme.titleMedium?.copyWith(color: AppColors.onSurface, fontWeight: FontWeight.w700),
              ),
              Text(
                'Optional',
                style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.outline, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          const Gap(16),
          TextField(
            controller: _notesCtrl,
            maxLines: 2,
            decoration: InputDecoration(
              hintText: 'Previous history or specific notes for the doctor...',
              hintStyle: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.outlineVariant),
              fillColor: AppColors.surfaceContainerLow,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: AppColors.outlineVariant.withOpacity(0.3)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: AppColors.outlineVariant.withOpacity(0.3)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
            ),
          ),
          const Gap(32),
          
          // Booking Summary Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primaryContainer.withOpacity(0.1),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.primaryContainer.withOpacity(0.2)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Icon(Icons.person, color: AppColors.outlineVariant, size: 32),
                      ),
                    ),
                    const Gap(16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dr. Dana Ashraf',
                          style: AppTypography.textTheme.titleMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700),
                        ),
                        Text(
                          'Consultant Dermatologist',
                          style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.onPrimaryContainer),
                        ),
                      ],
                    ),
                  ],
                ),
                const Gap(16),
                const Divider(color: Colors.black12, height: 1),
                const Gap(16),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 4,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  children: [
                    _buildSummaryItem(Icons.calendar_today_rounded, 'Oct 14, 2024'),
                    _buildSummaryItem(Icons.schedule_rounded, '09:30 AM'),
                    _buildSummaryItem(Icons.location_on_rounded, 'In Person'),
                    _buildSummaryItem(Icons.payments_rounded, '300 EGP'),
                  ],
                ),
              ],
            ),
          ),
          
          const Gap(32),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton(
              onPressed: _nextStep,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 4,
                shadowColor: AppColors.primary.withOpacity(0.4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Next',
                    style: AppTypography.textTheme.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                  ),
                  const Gap(8),
                  const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 20),
                ],
              ),
            ),
          ),
          const Gap(16),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primaryContainer, size: 18),
        const Gap(8),
        Text(
          text,
          style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.onSurface, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildPaymentStep() {
    return Container(
      key: const ValueKey(2),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Payment Method',
                style: AppTypography.textTheme.titleMedium?.copyWith(color: AppColors.onSurface, fontWeight: FontWeight.w700),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'TOTAL FEE',
                    style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.outline, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '300 EGP',
                    style: AppTypography.textTheme.titleMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ],
          ),
          const Gap(16),
          const Divider(color: AppColors.surfaceContainerHighest, height: 1),
          const Gap(24),
          
          _buildPaymentOption(
            index: 0,
            icon: Icons.credit_card_rounded,
            iconColor: AppColors.primary,
            title: 'Credit/Debit card',
            subtitle: 'Pay securely with Visa/Mastercard',
          ),
          const Gap(12),
          _buildPaymentOption(
            index: 1,
            icon: Icons.qr_code_2_rounded,
            iconColor: AppColors.secondary,
            title: 'Fawry code',
            subtitle: 'Get a code and pay at any kiosk',
          ),
          const Gap(12),
          _buildPaymentOption(
            index: 2,
            icon: Icons.payments_rounded,
            iconColor: AppColors.tertiaryContainer,
            title: 'Cash at clinic',
            subtitle: 'Pay during your visit',
          ),
          
          const Gap(32),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton(
              onPressed: _nextStep,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.secondary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 4,
                shadowColor: AppColors.secondary.withOpacity(0.4),
              ),
              child: Text(
                'Confirm Booking — 300 EGP',
                style: AppTypography.textTheme.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const Gap(16),
        ],
      ),
    );
  }

  Widget _buildPaymentOption({
    required int index,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    final isSelected = _paymentMethod == index;
    return InkWell(
      onTap: () => setState(() => _paymentMethod = index),
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.05) : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))],
              ),
              child: Center(
                child: Icon(icon, color: iconColor),
              ),
            ),
            const Gap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.textTheme.labelMedium?.copyWith(color: isSelected ? AppColors.primary : AppColors.onSurface, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    subtitle,
                    style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: isSelected ? AppColors.primary : AppColors.outlineVariant, width: 2),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
