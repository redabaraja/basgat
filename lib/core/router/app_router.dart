import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/home/presentation/screens/main_screen.dart';
import '../../features/booking/presentation/screens/consultant_details_screen.dart';
import '../../features/booking/presentation/screens/booking_screen.dart';
import '../../features/payment/presentation/screens/payment_summary_screen.dart';
import '../../features/payment/presentation/screens/card_details_screen.dart';
import '../../features/payment/presentation/screens/payment_success_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/consultation/presentation/screens/consultations_screen.dart';
import '../../features/profile/presentation/screens/personal_info_screen.dart';
import '../../features/profile/presentation/screens/update_phone_number_screen.dart';
import '../../features/home/presentation/screens/course_details_screen.dart';
import '../../features/home/presentation/screens/favorites_screen.dart';

// Reminder: We need to implement SplashScreen and other screens for this to compile fully.
// For now, I'll refer to them, and we will create them in the next steps.

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(
      path: '/otp',
      builder: (context, state) {
        final phone = state.extra as String? ?? '';
        return OtpScreen(phoneNumber: phone);
      },
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) {
        final phone = state.extra as String? ?? '';
        return RegisterScreen(phoneNumber: phone);
      },
    ),
    GoRoute(path: '/home', builder: (context, state) => const MainScreen()),
    GoRoute(
      path: '/consultant-details',
      builder: (context, state) => const ConsultantDetailsScreen(),
    ),
    GoRoute(
      path: '/booking',
      builder: (context, state) => const BookingScreen(),
    ),
    GoRoute(
      path: '/payment-summary',
      builder: (context, state) => const PaymentSummaryScreen(),
    ),
    GoRoute(
      path: '/card-details',
      builder: (context, state) => const CardDetailsScreen(),
    ),
    GoRoute(
      path: '/payment-success',
      builder: (context, state) => const PaymentSuccessScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: '/consultations',
      builder: (context, state) => const ConsultationsScreen(),
    ),
    GoRoute(
      path: '/personal-info',
      builder: (context, state) => const PersonalInfoScreen(),
    ),
    GoRoute(
      path: '/update-phone',
      builder: (context, state) => const UpdatePhoneNumberScreen(),
    ),
    GoRoute(
      path: '/course-details',
      builder: (context, state) => const CourseDetailsScreen(),
    ),
    GoRoute(
      path: '/favorites',
      builder: (context, state) => const FavoritesScreen(),
    ),
  ],
);
