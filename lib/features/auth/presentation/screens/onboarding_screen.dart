import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

enum SlideType { verifiedGuide, prescriptions, aiAnalysis }

class _SlideData {
  const _SlideData({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.type,
  });
  final String title;
  final String subtitle;
  final String imageUrl;
  final SlideType type;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _page = 0;
  final PageController _controller = PageController();

  static const _slides = [
    _SlideData(
      title: 'Your Health,\nOne Tap Away',
      subtitle: 'Book appointments, get prescriptions,\nand track your health — all in one place',
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAW_k6HCrBYGzE9zq3gB6ndOhWPSFyR7AyZAk_q9ZcjHhVErYwRWD6DRd_U6m1x9ED1dySAHPtV2Ac40-QkG9GbRTJgFFRalNZ4tzc7UhGPOY_ZqE4bkBckMbphPBTPWk9J0GZ7QaP4qClIcjzfYj5WcylmrWj4qPYh4YO2xKUHxOspizJrxk-6RePYbVaGMpleJg1zr5g6_8mZEmiVVJMXLTBZE-nTd5k7eOhIHH5fmY4rk2cANHs8ZFkYN6--ushHTWFKBxHQz-8',
      type: SlideType.verifiedGuide,
    ),
    _SlideData(
      title: 'Prescriptions &\nResults Instantly',
      subtitle: 'Receive your prescription right after your visit.\nFind available medications near you in seconds.',
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuB-awjAtX_uW3ehhRQyOGPG9sR6KjHDnQ55CW7TGSRkJfVW22ZoaXK10Pwv9W_aeA0FSbkRzanlocZhUbZlj6dXMxq4VPVBOYsUDqoq1JYNqOzgHy4Sj2l8iBIPtKIxcvvfHoIjZCpVTBpKJxg3UKi_12dB6VnryWAtNe7LmWJjvaNxGkDZjNdomqKQfMgCKkoz6G74VgFRfagDiotYEOSV_B9BX6hS1kEeGx9WcLnnJjYwF4aj7zsph8vjfmqMbMZnFx2aDcX-1MI',
      type: SlideType.prescriptions,
    ),
    _SlideData(
      title: 'AI Explains\nYour Results',
      subtitle: 'Get a simple, clear explanation of your lab\nand radiology results before your doctor responds.',
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBQVXUI-5sTLLC3qkLFHHlkcu5_VEVSVAjtPQm0Hft-dKdBTZWmaciDmPTBlz_mbWMXmvmtKVZPj0EY2Zc-JpBQHhf_yrRPd-mSdYBw90cDGsuz-PEEHbvloDwcbZCfdu6LjBiLWc0rYrVKLVkD3j9c9wy6_612ET0r5IRKcFjWBP3z9uoIoqawsREZDrwOrhT6qmkgWHYV_TJsjNySVu8kXQXBDTP_Gi82AabfhZKUdVNqi6XpjbkxglCaL1_NI-aZOyPFX6kSHfg',
      type: SlideType.aiAnalysis,
    ),
  ];

  void _next() {
    if (_page < _slides.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.fastOutSlowIn,
      );
    } else {
      context.go('/login');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background Decorative Gradients
          Positioned(
            top: -size.height * 0.1,
            right: -size.width * 0.1,
            width: size.width * 0.6,
            height: size.height * 0.6,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.secondaryFixed.withOpacity(0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -size.height * 0.1,
            left: -size.width * 0.1,
            width: size.width * 0.6,
            height: size.height * 0.6,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primaryFixed.withOpacity(0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                // ─── Header ───────────────────────────────────────────────────
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: tokens.spacingLg,
                    vertical: tokens.spacingMd,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Doctor X',
                        style: AppTypography.textTheme.titleLarge?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go('/login'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.onSurfaceVariant,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'SKIP',
                          style: AppTypography.textTheme.labelSmall?.copyWith(
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ─── Page View ────────────────────────────────────────────────
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: _slides.length,
                    onPageChanged: (i) => setState(() => _page = i),
                    itemBuilder: (ctx, i) {
                      return _SlideWidget(data: _slides[i]);
                    },
                  ),
                ),

                // ─── Footer ───────────────────────────────────────────────────
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: tokens.spacingXl,
                    vertical: tokens.spacingMd,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Progress Indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_slides.length, (i) {
                          final isActive = i == _page;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: isActive ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: isActive ? AppColors.primary : AppColors.outlineVariant,
                              borderRadius: BorderRadius.circular(tokens.radiusFull),
                            ),
                          );
                        }),
                      ),
                      Gap(tokens.spacingXl),
                      // Action Button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: FilledButton(
                          onPressed: _next,
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primaryContainer,
                            foregroundColor: AppColors.onPrimary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(tokens.radiusFull),
                            ),
                            elevation: 4,
                            shadowColor: AppColors.primaryContainer.withOpacity(0.4),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _page == _slides.length - 1 ? 'Get Started' : 'Next',
                                style: AppTypography.textTheme.titleMedium?.copyWith(
                                  color: AppColors.onPrimary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              if (_page < _slides.length - 1) ...[
                                const Gap(8),
                                const Icon(Icons.arrow_forward_rounded, size: 20),
                              ]
                            ],
                          ),
                        ),
                      ),
                      if (_page == _slides.length - 1) ...[
                        const Gap(16),
                        TextButton(
                          onPressed: () => context.go('/login'),
                          style: TextButton.styleFrom(
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: RichText(
                            text: TextSpan(
                              text: 'Already have an account? ',
                              style: AppTypography.textTheme.bodyMedium?.copyWith(
                                color: AppColors.onSurfaceVariant,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Log in',
                                  style: AppTypography.textTheme.bodyMedium?.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ] else ...[
                        const Gap(16),
                        const SizedBox(height: 18), // keep space so button doesn't jump
                      ],
                      const Gap(16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SlideWidget extends StatelessWidget {
  const _SlideWidget({required this.data});
  final _SlideData data;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: tokens.spacingLg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration Box (Flexible to prevent overflow)
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 320, maxWidth: 320),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      // Backdrop for illustrations
                      if (data.type == SlideType.verifiedGuide)
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(40),
                            border: Border.all(color: Colors.white.withOpacity(0.8), width: 1.5),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 24,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                        ),
                      if (data.type == SlideType.prescriptions)
                        Container(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF0D9E75), Color(0xFF0A805E)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(40),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF0D9E75).withOpacity(0.3),
                                blurRadius: 24,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                        ),
                      
                      // Main Image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(40),
                        child: Image.network(
                          data.imageUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),

                      // Overlays
                      if (data.type == SlideType.verifiedGuide)
                        Positioned(
                          bottom: 16,
                          right: 16,
                          child: _GlassOverlay(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: AppColors.secondary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const Gap(6),
                                Text(
                                  'VERIFIED GUIDE',
                                  style: AppTypography.textTheme.labelSmall?.copyWith(
                                    color: AppColors.primary,
                                    fontSize: 9,
                                    letterSpacing: 1.2,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),

                      if (data.type == SlideType.prescriptions) ...[
                        Positioned(
                          top: -12,
                          right: 16,
                          child: _GlassOverlay(
                            padding: const EdgeInsets.all(12),
                            child: const Icon(Icons.medication_liquid_rounded, color: Color(0xFF0D9E75), size: 24),
                          ),
                        ).animate(onPlay: (c) => c.repeat(reverse: true)).moveY(begin: -5, end: 5, duration: 2.seconds),
                        Positioned(
                          bottom: 24,
                          left: -12,
                          child: _GlassOverlay(
                            padding: const EdgeInsets.all(12),
                            child: const Icon(Icons.local_pharmacy_rounded, color: Color(0xFF0D9E75), size: 24),
                          ),
                        ).animate(onPlay: (c) => c.repeat(reverse: true)).moveY(begin: 5, end: -5, duration: 2.5.seconds),
                      ],

                      if (data.type == SlideType.aiAnalysis) ...[
                        Positioned(
                          top: 16,
                          right: -16,
                          child: _GlassOverlay(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.psychology_rounded, color: AppColors.secondary, size: 20),
                                const Gap(8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'AI ANALYSIS',
                                      style: AppTypography.textTheme.labelSmall?.copyWith(
                                        color: AppColors.onSurfaceVariant,
                                        fontSize: 8,
                                        letterSpacing: 1,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    Text(
                                      'Scanning Results...',
                                      style: AppTypography.textTheme.labelSmall?.copyWith(
                                        color: AppColors.secondary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.1),
                        Positioned(
                          bottom: 32,
                          left: -16,
                          child: _GlassOverlay(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.biotech_rounded, color: AppColors.primaryContainer, size: 20),
                                const Gap(8),
                                Text(
                                  'Normal Parameters',
                                  style: AppTypography.textTheme.labelSmall?.copyWith(
                                    color: AppColors.onSurface,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ).animate().fadeIn(delay: 500.ms).slideX(begin: -0.1),
                      ]
                    ],
                  ),
                ),
              ),
            ),
          ).animate().fadeIn(duration: 400.ms).scale(begin: const Offset(0.95, 0.95)),
          
          Gap(tokens.spacingXl),
          
          // Typography Content
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: AppTypography.textTheme.headlineMedium?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
              height: 1.1,
            ),
          ).animate().fadeIn(delay: 150.ms).slideY(begin: 0.1),
          
          Gap(tokens.spacingMd),
          
          Text(
            data.subtitle,
            textAlign: TextAlign.center,
            style: AppTypography.textTheme.bodyMedium?.copyWith(
              color: AppColors.onSurfaceVariant,
              height: 1.5,
            ),
          ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.1),
        ],
      ),
    );
  }
}

class _GlassOverlay extends StatelessWidget {
  const _GlassOverlay({
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.5)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 12,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

