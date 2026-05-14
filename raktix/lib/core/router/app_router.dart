import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/booking/presentation/screens/provider_detail_screen.dart';
import '../../features/booking/presentation/screens/slot_selection_screen.dart';
import '../../features/booking/presentation/screens/booking_confirm_screen.dart';
import '../../features/booking/presentation/screens/booking_success_screen.dart';
import '../../features/appointments/presentation/screens/appointments_screen.dart';
import '../../features/appointments/presentation/screens/appointment_detail_screen.dart';
import '../../features/provider_dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/provider_dashboard/presentation/screens/analytics_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/payments/presentation/screens/payment_history_screen.dart';
import '../../features/subscription/presentation/screens/plans_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../widgets/main_shell.dart';

/// Route names
class Routes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const otp = '/otp';
  static const home = '/home';
  static const search = '/search';
  static const providerDetail = '/provider/:id';
  static const slotSelection = '/booking/slots';
  static const bookingConfirm = '/booking/confirm';
  static const bookingSuccess = '/booking/success';
  static const appointments = '/appointments';
  static const appointmentDetail = '/appointments/:id';
  static const dashboard = '/dashboard';
  static const analytics = '/dashboard/analytics';
  static const profile = '/profile';
  static const editProfile = '/profile/edit';
  static const paymentHistory = '/payments';
  static const plans = '/plans';
  static const notifications = '/notifications';
}

// Shell navigation key
final _shellNavigatorKey = GlobalKey<NavigatorState>();
final _rootNavigatorKey = GlobalKey<NavigatorState>();

/// GoRouter configuration
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: Routes.splash,
    routes: [
      // ─── Auth Routes ─────────────────────────────
      GoRoute(
        path: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: Routes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.otp,
        builder: (context, state) {
          final phoneNumber = state.extra as String? ?? '';
          return OtpScreen(phoneNumber: phoneNumber);
        },
      ),

      // ─── Main Shell (Bottom Nav) ─────────────────
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: Routes.home,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomeScreen(),
            ),
          ),
          GoRoute(
            path: Routes.appointments,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AppointmentsScreen(),
            ),
          ),
          GoRoute(
            path: Routes.dashboard,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProviderDashboardScreen(),
            ),
          ),
          GoRoute(
            path: Routes.profile,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProfileScreen(),
            ),
          ),
        ],
      ),

      // ─── Feature Routes ──────────────────────────
      GoRoute(
        path: Routes.search,
        builder: (context, state) {
          final category = state.extra as String?;
          return SearchScreen(initialCategory: category);
        },
      ),
      GoRoute(
        path: Routes.providerDetail,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ProviderDetailScreen(providerId: id);
        },
      ),
      GoRoute(
        path: Routes.slotSelection,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          return SlotSelectionScreen(bookingData: data);
        },
      ),
      GoRoute(
        path: Routes.bookingConfirm,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          return BookingConfirmScreen(bookingData: data);
        },
      ),
      GoRoute(
        path: Routes.bookingSuccess,
        builder: (context, state) {
          final bookingId = state.extra as String;
          return BookingSuccessScreen(bookingId: bookingId);
        },
      ),
      GoRoute(
        path: Routes.appointmentDetail,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return AppointmentDetailScreen(appointmentId: id);
        },
      ),
      GoRoute(
        path: Routes.analytics,
        builder: (context, state) => const AnalyticsScreen(),
      ),
      GoRoute(
        path: Routes.editProfile,
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: Routes.paymentHistory,
        builder: (context, state) => const PaymentHistoryScreen(),
      ),
      GoRoute(
        path: Routes.plans,
        builder: (context, state) => const PlansScreen(),
      ),
      GoRoute(
        path: Routes.notifications,
        builder: (context, state) => const NotificationsScreen(),
      ),
    ],
  );
});
