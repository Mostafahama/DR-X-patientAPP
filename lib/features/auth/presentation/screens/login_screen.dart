import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    final phone = _phoneCtrl.text.trim();
    if (phone.isEmpty) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() => _loading = false);
      context.go('/otp?phone=%2B20$phone');
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.primary),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Gap(tokens.spacingMd),
              
              // Logo Section
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.monitor_heart_rounded, color: AppColors.primary, size: 32),
                  const Gap(8),
                  Text(
                    'Doctor X',
                    style: AppTypography.textTheme.headlineMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1,
                    ),
                  ),
                ],
              ).animate().fadeIn().slideY(begin: -0.1),
              
              Gap(48),
              
              // Hero Text
              Text(
                "What's your number?",
                style: AppTypography.textTheme.headlineMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn().slideY(begin: 0.1),
              const Gap(8),
              Text(
                "We'll send a verification code. No spam, ever.",
                style: AppTypography.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn().slideY(begin: 0.1),
              
              Gap(tokens.spacingLg),
              
              // Doctor Context Pill
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(tokens.radiusFull),
                  border: Border.all(color: AppColors.outlineVariant.withOpacity(0.5)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          'DA',
                          style: AppTypography.textTheme.labelSmall?.copyWith(
                            color: AppColors.secondary,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                    const Gap(12),
                    Text(
                      "Joining Dr. Dana Ashraf's clinic",
                      style: AppTypography.textTheme.labelMedium?.copyWith(
                        color: AppColors.primary.withOpacity(0.8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Gap(12),
                    const Icon(Icons.verified_rounded, color: AppColors.primary, size: 14),
                  ],
                ),
              ).animate().fadeIn(delay: 150.ms),
              
              Gap(48),
              
              // Phone Input Section
              SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.outlineVariant),
                      ),
                      child: Row(
                        children: [
                          // Country Code
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50.withOpacity(0.3),
                              border: const Border(
                                right: BorderSide(color: AppColors.outlineVariant),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Text('🇪🇬', style: TextStyle(fontSize: 20)),
                                const Gap(8),
                                Text(
                                  '+20',
                                  style: AppTypography.textTheme.bodyLarge?.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Input Field
                          Expanded(
                            child: TextField(
                              controller: _phoneCtrl,
                              keyboardType: TextInputType.phone,
                              style: AppTypography.textTheme.bodyLarge?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                              decoration: InputDecoration(
                                hintText: '01X XXXX XXXX',
                                hintStyle: AppTypography.textTheme.bodyLarge?.copyWith(
                                  color: Colors.grey.shade300,
                                ),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                              ),
                              onChanged: (val) {
                                // Just calling setState to update button state
                                setState(() {});
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        'Format: 010, 011, 012, or 015 + 8 digits',
                        style: AppTypography.textTheme.labelSmall?.copyWith(
                          color: Colors.grey.shade400,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms),
              
              const Spacer(),
              
              // Footer Terms & Action
              Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: Column(
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          const TextSpan(text: 'By continuing, you agree to our '),
                          TextSpan(
                            text: 'Terms of Service',
                            style: TextStyle(color: AppColors.primary, decoration: TextDecoration.underline),
                          ),
                          const TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(color: AppColors.primary, decoration: TextDecoration.underline),
                          ),
                          const TextSpan(text: '.'),
                        ],
                      ),
                      textAlign: TextAlign.center,
                      style: AppTypography.textTheme.labelSmall?.copyWith(
                        color: Colors.grey.shade400,
                        fontSize: 11,
                        height: 1.5,
                      ),
                    ),
                    const Gap(24),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: FilledButton(
                        onPressed: _phoneCtrl.text.isNotEmpty && !_loading ? _continue : null,
                        style: FilledButton.styleFrom(
                          backgroundColor: _phoneCtrl.text.isNotEmpty ? AppColors.primary : AppColors.outlineVariant,
                          disabledBackgroundColor: AppColors.outlineVariant,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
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
                    const Gap(24),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        'Already have an account? Log in',
                        style: AppTypography.textTheme.labelMedium?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms),
            ],
          ),
        ),
      ),
    );
  }
}
