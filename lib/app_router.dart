import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/otp_screen.dart';
import '../features/auth/presentation/screens/onboarding_screen.dart';
import '../features/auth/presentation/screens/register_screen.dart';
import '../features/auth/presentation/screens/register_success_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/appointments/presentation/screens/appointments_list_screen.dart';
import '../features/appointments/presentation/screens/book_appointment_screen.dart';
import '../features/appointments/presentation/screens/appointment_detail_screen.dart';
import '../features/prescriptions/presentation/screens/prescriptions_list_screen.dart';
import '../features/prescriptions/presentation/screens/prescription_detail_screen.dart';
import '../features/medical_records/presentation/screens/medical_records_screen.dart';
import '../features/medical_records/presentation/screens/medical_record_detail_screen.dart';
import '../features/reminders/presentation/screens/reminders_screen.dart';
import '../features/profile/presentation/screens/profile_screen.dart';
import '../features/pharmacy/presentation/screens/pharmacy_search_screen.dart';
import '../features/chat/presentation/screens/chat_screen.dart';
import '../core/widgets/main_shell.dart';

/// GoRouter navigation configuration
final GoRouter appRouter = GoRouter(
  initialLocation: '/onboarding',
  debugLogDiagnostics: false,
  routes: [
    // ─── Auth ──────────────────────────────────────────────────────────────
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      pageBuilder: (ctx, state) => _slide(state, const OnboardingScreen()),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      pageBuilder: (ctx, state) => _slide(state, const LoginScreen()),
    ),
    GoRoute(
      path: '/otp',
      name: 'otp',
      pageBuilder: (ctx, state) {
        final phone = state.uri.queryParameters['phone'] ?? '';
        return _slide(state, OtpScreen(phone: phone));
      },
    ),
    GoRoute(
      path: '/register',
      name: 'register',
      pageBuilder: (ctx, state) => _slide(state, const RegisterScreen()),
    ),
    GoRoute(
      path: '/register-success',
      name: 'register-success',
      pageBuilder: (ctx, state) => _slide(state, const RegisterSuccessScreen()),
    ),

    // ─── Main Shell with BottomNav ─────────────────────────────────────────
    StatefulShellRoute.indexedStack(
      builder: (ctx, state, shell) => MainShell(shell: shell),
      branches: [
        // Home
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              name: 'home',
              pageBuilder: (ctx, state) => _fade(state, const HomeScreen()),
            ),
          ],
        ),
        // Appointments
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/appointments',
              name: 'appointments',
              pageBuilder: (ctx, state) =>
                  _fade(state, const AppointmentsListScreen()),
              routes: [
                GoRoute(
                  path: 'book',
                  name: 'book-appointment',
                  pageBuilder: (ctx, state) =>
                      _slide(state, const BookAppointmentScreen()),
                ),
                GoRoute(
                  path: ':id',
                  name: 'appointment-detail',
                  pageBuilder: (ctx, state) {
                    final id = state.pathParameters['id']!;
                    return _slide(state, AppointmentDetailScreen(id: id));
                  },
                ),
              ],
            ),
          ],
        ),

        // Medical Records
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/records',
              name: 'records',
              pageBuilder: (ctx, state) =>
                  _fade(state, const MedicalRecordsScreen()),
              routes: [
                GoRoute(
                  path: ':id',
                  name: 'record-detail',
                  pageBuilder: (ctx, state) {
                    final id = state.pathParameters['id']!;
                    return _slide(state, MedicalRecordDetailScreen(id: id));
                  },
                ),
              ],
            ),
          ],
        ),
        // Profile
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              name: 'profile',
              pageBuilder: (ctx, state) =>
                  _fade(state, const ProfileScreen()),
            ),
          ],
        ),
      ],
    ),

    // ─── Standalone Routes ─────────────────────────────────────────────────
    GoRoute(
      path: '/prescriptions',
      name: 'prescriptions',
      pageBuilder: (ctx, state) =>
          _slide(state, const PrescriptionsListScreen()),
      routes: [
        GoRoute(
          path: ':id',
          name: 'prescription-detail',
          pageBuilder: (ctx, state) {
            final id = state.pathParameters['id']!;
            return _slide(state, PrescriptionDetailScreen(id: id));
          },
        ),
      ],
    ),
    GoRoute(
      path: '/pharmacy',
      name: 'pharmacy',
      pageBuilder: (ctx, state) =>
          _slide(state, const PharmacySearchScreen()),
    ),
    GoRoute(
      path: '/reminders',
      name: 'reminders',
      pageBuilder: (ctx, state) => _slide(state, const RemindersScreen()),
    ),
    GoRoute(
      path: '/chat/:doctorId',
      name: 'chat',
      pageBuilder: (ctx, state) {
        final id = state.pathParameters['doctorId']!;
        return _slide(state, ChatScreen(doctorId: id));
      },
    ),
  ],
);

// ─── Transition Helpers ─────────────────────────────────────────────────────
CustomTransitionPage<void> _slide<T>(GoRouterState state, Widget child) =>
    CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 320),
      transitionsBuilder: (ctx, anim, secAnim, child) => SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.06),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.fastOutSlowIn)).animate(anim),
        child: FadeTransition(opacity: anim, child: child),
      ),
    );

CustomTransitionPage<void> _fade<T>(GoRouterState state, Widget child) =>
    CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 250),
      transitionsBuilder: (ctx, anim, secAnim, child) =>
          FadeTransition(opacity: anim, child: child),
    );
