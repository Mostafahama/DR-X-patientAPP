import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  String _selectedGender = 'Male';
  bool _loading = false;

  final List<String> _cities = ['Cairo', 'Alexandria', 'Giza', 'Mansoura', 'Tanta'];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _dobCtrl.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    if (mounted) {
      setState(() => _loading = false);
      // Usually goes to success screen next
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.primary),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Doctor X',
          style: AppTypography.textTheme.titleLarge?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: tokens.spacingMd),
            child: Center(
              child: Text(
                'Step 1 of 2',
                style: AppTypography.textTheme.labelMedium?.copyWith(
                  color: AppColors.outline,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(tokens.spacingMd),
              // Progress Indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _StepCircle(step: '1', isActive: true),
                  Container(
                    width: 64,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceVariant,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: 32,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                  _StepCircle(step: '2', isActive: false),
                ],
              ),
              const Gap(12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'PERSONAL INFO',
                    style: AppTypography.textTheme.labelSmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const Gap(48),
                  Text(
                    'MEDICAL PROFILE',
                    style: AppTypography.textTheme.labelSmall?.copyWith(
                      color: AppColors.outline,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
              Gap(tokens.spacingXl),

              // Welcome message
              Text(
                'Tell us about yourself',
                style: AppTypography.textTheme.displaySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                  fontSize: 26,
                  height: 1.2,
                ),
              ).animate().fadeIn().slideY(begin: 0.1),
              const Gap(8),
              Text(
                'This helps your doctor know you better.',
                style: AppTypography.textTheme.bodyMedium?.copyWith(
                  color: AppColors.outline,
                ),
              ).animate().fadeIn().slideY(begin: 0.1),
              Gap(tokens.spacingXl),

              // Form fields
              _Label(text: 'Full Name'),
              _TextInput(
                controller: _nameCtrl,
                hintText: 'Ahmed Hassan',
              ),
              Gap(tokens.spacingLg),

              _Label(text: 'Date of Birth'),
              _TextInput(
                controller: _dobCtrl,
                hintText: 'DD / MM / YYYY',
                suffixIcon: Icons.calendar_today_rounded,
              ),
              Gap(tokens.spacingLg),

              _Label(text: 'Gender'),
              Row(
                children: [
                  Expanded(child: _GenderButton(label: 'Male', isSelected: _selectedGender == 'Male', onTap: () => setState(() => _selectedGender = 'Male'))),
                  const Gap(12),
                  Expanded(child: _GenderButton(label: 'Female', isSelected: _selectedGender == 'Female', onTap: () => setState(() => _selectedGender = 'Female'))),
                  const Gap(12),
                  Expanded(child: _GenderButton(label: 'Other', isSelected: _selectedGender == 'Other', onTap: () => setState(() => _selectedGender = 'Other'))),
                ],
              ),
              Gap(tokens.spacingLg),

              _Label(text: 'City (optional)'),
              _TextInput(
                controller: _cityCtrl,
                hintText: 'Cairo',
              ),
              Gap(tokens.spacingMd),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(
                  children: _cities.map((city) {
                    final isSelected = _cityCtrl.text == city;
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: InkWell(
                        onTap: () => setState(() => _cityCtrl.text = city),
                        borderRadius: BorderRadius.circular(tokens.radiusFull),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primaryContainer.withOpacity(0.05) : Colors.white,
                            borderRadius: BorderRadius.circular(tokens.radiusFull),
                            border: Border.all(
                              color: isSelected ? AppColors.primary : AppColors.outlineVariant,
                            ),
                          ),
                          child: Text(
                            city,
                            style: AppTypography.textTheme.labelMedium?.copyWith(
                              color: isSelected ? AppColors.primary : AppColors.outline,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              Gap(tokens.spacingXl),

              // Privacy text
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.lock_rounded, size: 16, color: AppColors.outline),
                  const Gap(4),
                  Flexible(
                    child: Text(
                      'Your information is private and only visible to your doctor.',
                      style: AppTypography.textTheme.labelSmall?.copyWith(
                        color: AppColors.outline,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              Gap(tokens.spacingLg),

              // Action button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: _loading ? null : _continue,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                    elevation: 4,
                    shadowColor: AppColors.primary.withOpacity(0.4),
                  ),
                  child: _loading
                      ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : Text(
                          'Continue',
                          style: AppTypography.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ),
              const Gap(40),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepCircle extends StatelessWidget {
  const _StepCircle({required this.step, required this.isActive});
  final String step;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(
          color: isActive ? AppColors.primary : AppColors.surfaceVariant,
          width: 2,
        ),
      ),
      child: Center(
        child: Text(
          step,
          style: AppTypography.textTheme.labelSmall?.copyWith(
            color: isActive ? Colors.white : AppColors.outline,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        text,
        style: AppTypography.textTheme.labelMedium?.copyWith(
          color: AppColors.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _TextInput extends StatelessWidget {
  const _TextInput({
    required this.controller,
    required this.hintText,
    this.suffixIcon,
  });
  final TextEditingController controller;
  final String hintText;
  final IconData? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: TextField(
        controller: controller,
        style: AppTypography.textTheme.bodyLarge?.copyWith(color: AppColors.onSurface),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppTypography.textTheme.bodyLarge?.copyWith(color: AppColors.outlineVariant),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          suffixIcon: suffixIcon != null
              ? Icon(suffixIcon, color: AppColors.outline, size: 20)
              : null,
        ),
      ),
    );
  }
}

class _GenderButton extends StatelessWidget {
  const _GenderButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.outlineVariant,
          ),
          boxShadow: isSelected
              ? [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 4, offset: const Offset(0, 2))]
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: AppTypography.textTheme.labelMedium?.copyWith(
              color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
