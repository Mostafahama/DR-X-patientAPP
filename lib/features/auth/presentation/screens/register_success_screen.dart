import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class RegisterSuccessScreen extends StatefulWidget {
  const RegisterSuccessScreen({super.key});

  @override
  State<RegisterSuccessScreen> createState() => _RegisterSuccessScreenState();
}

class _RegisterSuccessScreenState extends State<RegisterSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F4),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(tokens.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Gap(tokens.spacingXl),
              
              // Success Animation Area
              SizedBox(
                height: 120,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Fake confetti dots could go here
                    ...List.generate(5, (index) {
                      final offsets = [
                        const Offset(-40, -30),
                        const Offset(50, -10),
                        const Offset(-50, 40),
                        const Offset(40, 50),
                        const Offset(-10, 60),
                      ];
                      final colors = [
                        AppColors.primary,
                        const Color(0xFF2DD4BF),
                        const Color(0xFFF59E0B),
                        AppColors.primary,
                        const Color(0xFF2DD4BF),
                      ];
                      return Transform.translate(
                        offset: offsets[index],
                        child: Transform.rotate(
                          angle: index * 0.5,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: colors[index],
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ).animate().scale(delay: (200 + index * 50).ms, duration: 400.ms, curve: Curves.easeOutBack),
                      );
                    }),
                    
                    // Main Circle
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primary, width: 4),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.check_rounded,
                          size: 48,
                          color: AppColors.primary,
                        ).animate().scale(delay: 150.ms, duration: 400.ms, curve: Curves.easeOutBack),
                      ),
                    ).animate().scale(delay: 50.ms, duration: 400.ms, curve: Curves.easeOutBack),
                  ],
                ),
              ),
              
              Gap(tokens.spacingXl),
              
              // Headline & Subtitle
              Text(
                "You're all set, Ahmed!",
                style: AppTypography.textTheme.headlineMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
              const Gap(8),
              Text(
                "Your Doctor X account is ready. Everything your doctor shares with you will appear here — appointments, prescriptions, and results.",
                style: AppTypography.textTheme.bodyMedium?.copyWith(
                  color: AppColors.outline,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 150.ms).slideY(begin: 0.1),
              
              Gap(tokens.spacingXl),
              
              // Doctor Card
              Container(
                padding: EdgeInsets.all(tokens.spacingMd),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.grey.shade100),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2563EB).withOpacity(0.06),
                      blurRadius: 32,
                      offset: const Offset(0, 16),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Icon(Icons.person, color: AppColors.outlineVariant),
                      ),
                    ),
                    const Gap(16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Dr. Dana Ashraf',
                                style: AppTypography.textTheme.titleSmall?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.teal.shade50,
                                  borderRadius: BorderRadius.circular(tokens.radiusFull),
                                  border: Border.all(color: Colors.teal.shade100.withOpacity(0.5)),
                                ),
                                child: Text(
                                  'Verified Connection ✓',
                                  style: AppTypography.textTheme.labelSmall?.copyWith(
                                    color: Colors.teal.shade700,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 9,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Gap(4),
                          Text(
                            'Cardiology • Al-Nile Medical Center',
                            style: AppTypography.textTheme.labelSmall?.copyWith(
                              color: AppColors.outline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
              
              Gap(tokens.spacingXl),
              
              // Next Steps
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'NEXT STEPS',
                        style: AppTypography.textTheme.labelSmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                          fontSize: 10,
                        ),
                      ).animate().fadeIn(delay: 250.ms),
                      Gap(tokens.spacingMd),
                      _NextStepItem(
                        number: '1',
                        text: 'Book your first appointment through the dashboard to get started.',
                        delay: 300,
                      ),
                      Gap(tokens.spacingMd),
                      _NextStepItem(
                        number: '2',
                        text: 'Receive prescriptions digitally after your visit — no more paper slips.',
                        delay: 350,
                      ),
                      Gap(tokens.spacingMd),
                      _NextStepItem(
                        number: '3',
                        text: 'View lab results and doctor’s notes directly in your secure portal.',
                        delay: 400,
                      ),
                    ],
                  ),
                ),
              ),
              
              // Footer Action
              Column(
                children: [
                  Text(
                    'Doctor X v2.0',
                    style: AppTypography.textTheme.labelSmall?.copyWith(
                      color: AppColors.outline.withOpacity(0.5),
                      fontWeight: FontWeight.w600,
                    ),
                  ).animate().fadeIn(delay: 450.ms),
                  Gap(tokens.spacingSm),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      onPressed: () => context.go('/home'), // Or wherever the app naturally flows to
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
                            "Open Dr. Dana's App",
                            style: AppTypography.textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const Gap(8),
                          const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 20),
                        ],
                      ),
                    ),
                  ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NextStepItem extends StatelessWidget {
  const _NextStepItem({required this.number, required this.text, required this.delay});
  final String number;
  final String text;
  final int delay;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.05),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number,
              style: AppTypography.textTheme.labelSmall?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ),
        ),
        const Gap(16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              text,
              style: AppTypography.textTheme.bodySmall?.copyWith(
                color: AppColors.outline,
                height: 1.4,
              ),
            ),
          ),
        ),
      ],
    ).animate().fadeIn(delay: delay.ms).slideX(begin: 0.1);
  }
}
