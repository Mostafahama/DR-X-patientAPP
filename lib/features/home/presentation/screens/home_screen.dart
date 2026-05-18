import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F4),
      body: CustomScrollView(
        slivers: [
          _HomeAppBar(),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(tokens.spacingLg, 24, tokens.spacingLg, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _GreetingRow().animate().fadeIn(duration: 400.ms).slideY(begin: 0.05),
                Gap(tokens.spacingXl),
                
                _NextAppointmentCard().animate().fadeIn(delay: 100.ms, duration: 400.ms).slideY(begin: 0.05),
                Gap(tokens.spacingXl),
                
                _QuickActionsGrid().animate().fadeIn(delay: 200.ms, duration: 400.ms).slideY(begin: 0.05),
                Gap(tokens.spacingXl),
                
                _SectionHeader(title: 'Recent', onSeeAll: () {}).animate().fadeIn(delay: 300.ms),
                const Gap(16),
                _RecentActivity().animate().fadeIn(delay: 350.ms, duration: 400.ms).slideY(begin: 0.05),
                Gap(tokens.spacingXl),
                
                _SectionHeader(title: 'Your Care Team', onSeeAll: null).animate().fadeIn(delay: 400.ms),
                const Gap(16),
                _CareTeamRow().animate().fadeIn(delay: 450.ms, duration: 400.ms).slideY(begin: 0.05),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      floating: true,
      snap: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.white.withOpacity(0.8),
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ColorFilter.mode(Colors.white.withOpacity(0.1), BlendMode.srcOver),
          child: Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade200, width: 1)),
            ),
          ),
        ),
      ),
      title: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const CircleAvatar(
              backgroundColor: AppColors.surfaceContainerHigh,
              child: Icon(Icons.person_rounded, size: 24, color: AppColors.outlineVariant),
            ),
          ),
          const Gap(12),
          Text(
            'Doctor X',
            style: AppTypography.textTheme.titleLarge?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Badge(
            backgroundColor: AppColors.secondary,
            smallSize: 8,
            child: Icon(Icons.notifications_none_rounded, color: AppColors.primary),
          ),
          onPressed: () {},
        ),
        const Gap(8),
      ],
      toolbarHeight: 72,
    );
  }
}

class _GreetingRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'OVERVIEW',
                style: AppTypography.textTheme.labelSmall?.copyWith(
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.0,
                  fontSize: 10,
                ),
              ),
              const Gap(4),
              Text(
                'Good morning,\nAhmed',
                style: AppTypography.textTheme.headlineMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          width: 88,
          height: 40,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                child: _OverlapAvatar(
                  child: const CircleAvatar(
                    backgroundColor: AppColors.secondaryContainer,
                    child: Icon(Icons.person, size: 20, color: AppColors.onSecondaryContainer),
                  ),
                ),
              ),
              Positioned(
                left: 24,
                child: _OverlapAvatar(
                  child: CircleAvatar(
                    backgroundColor: Colors.blue.shade100,
                    child: Icon(Icons.person, size: 20, color: Colors.blue.shade800),
                  ),
                ),
              ),
              Positioned(
                left: 48,
                child: _OverlapAvatar(
                  child: const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.add, size: 20, color: Colors.grey),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _OverlapAvatar extends StatelessWidget {
  final Widget child;
  const _OverlapAvatar({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFF8F7F4), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipOval(child: child),
    );
  }
}

class _NextAppointmentCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.5)),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Next Appointment',
                      style: AppTypography.textTheme.labelMedium?.copyWith(
                        color: Colors.grey.shade500,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const Gap(8),
                    Text(
                      'Dr. Dana Ashraf',
                      style: AppTypography.textTheme.headlineSmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Gap(4),
                    Text(
                      'Cardiologist • General Checkup',
                      style: AppTypography.textTheme.bodyMedium?.copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5EE),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'IN 2 DAYS',
                  style: AppTypography.textTheme.labelSmall?.copyWith(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w800,
                    fontSize: 10,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const Gap(20),
          Divider(color: Colors.grey.shade200, thickness: 1, height: 1),
          const Gap(16),
          Row(
            children: [
              _InfoChip(icon: Icons.calendar_today_rounded, label: 'Oct 24, 2023'),
              const Gap(24),
              _InfoChip(icon: Icons.schedule_rounded, label: '10:30 AM'),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});
  final IconData icon;
  final String label;
  
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const Gap(8),
        Text(
          label,
          style: AppTypography.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.onSurface,
          ),
        ),
      ],
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  static const _actions = [
    _Action(icon: Icons.event_available_rounded, label: 'Book Visit', primary: true, route: '/appointments/book'),
    _Action(icon: Icons.folder_shared_rounded, label: 'My Records', primary: false, route: '/records'),
    _Action(icon: Icons.medication_rounded, label: 'Prescriptions', primary: false, route: '/prescriptions'),
    _Action(icon: Icons.biotech_rounded, label: 'Lab Results', primary: false, route: '/records'),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.25,
      children: _actions.asMap().entries.map((e) => _ActionCard(action: e.value, delay: e.key * 50)).toList(),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({required this.action, required this.delay});
  final _Action action;
  final int delay;
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(action.route),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.6),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.4)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: action.primary ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: action.primary ? null : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                action.icon,
                color: action.primary ? Colors.white : AppColors.primary,
                size: 24,
              ),
            ),
            Text(
              action.label,
              style: AppTypography.textTheme.titleMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: delay.ms).fadeIn(duration: 300.ms).scale(begin: const Offset(0.95, 0.95), duration: 300.ms);
  }
}

class _Action {
  const _Action({required this.icon, required this.label, required this.primary, required this.route});
  final IconData icon;
  final String label;
  final bool primary;
  final String route;
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.onSeeAll});
  final String title;
  final VoidCallback? onSeeAll;
  
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTypography.textTheme.titleLarge?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              minimumSize: Size.zero,
            ),
            child: Text(
              'SEE ALL',
              style: AppTypography.textTheme.labelSmall?.copyWith(
                color: AppColors.secondary,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.0,
                fontSize: 10,
              ),
            ),
          ),
      ],
    );
  }
}

class _RecentActivity extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'icon': Icons.medication_rounded,
        'title': 'Lisinopril 10mg',
        'sub': 'Ready for pickup at Pharmacy',
        'bgColor': const Color(0xFFE8F5EE),
        'iconColor': AppColors.secondary,
      },
      {
        'icon': Icons.science_rounded,
        'title': 'Blood Panel Results',
        'sub': 'Completed yesterday',
        'bgColor': Colors.blue.shade50,
        'iconColor': AppColors.primary,
      },
    ];
    
    return Column(
      children: items.map((item) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: item['bgColor'] as Color,
                  shape: BoxShape.circle,
                ),
                child: Icon(item['icon'] as IconData, color: item['iconColor'] as Color, size: 20),
              ),
              const Gap(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'] as String,
                      style: AppTypography.textTheme.titleSmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      item['sub'] as String,
                      style: AppTypography.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: Colors.grey.shade300),
            ],
          ),
        ),
      )).toList(),
    );
  }
}

class _CareTeamRow extends StatelessWidget {
  static const _doctors = [
    {'name': 'Dr. Sara'},
    {'name': 'Dr. James'},
    {'name': 'Dr. Elena'},
    {'name': 'Dr. Marcus'},
  ];
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 104,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: _doctors.length + 1,
        separatorBuilder: (_, __) => const Gap(16),
        itemBuilder: (ctx, i) {
          if (i == _doctors.length) {
            return Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(Icons.add_rounded, color: Colors.grey.shade500, size: 28),
                ),
                const Gap(8),
                Text(
                  'Add',
                  style: AppTypography.textTheme.labelSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ).animate(delay: (i * 50).ms).fadeIn(duration: 300.ms).slideX(begin: 0.2);
          }
          
          return Column(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(Icons.person, color: AppColors.outlineVariant, size: 32),
              ),
              const Gap(8),
              Text(
                _doctors[i]['name']!,
                style: AppTypography.textTheme.labelSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ).animate(delay: (i * 50).ms).fadeIn(duration: 300.ms).slideX(begin: 0.2);
        },
      ),
    );
  }
}

