import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/screens/welcome_screen.dart';
import '../../features/calendar_agenda/presentation/screens/home_screen.dart';
import '../../features/calendar_agenda/presentation/screens/monthly_calendar_screen.dart';
import '../../features/event_management/presentation/screens/add_event_screen.dart';
import '../../features/event_management/presentation/screens/event_details_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/welcome',
    routes: [
      GoRoute(
        path: '/welcome',
        name: 'welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/add_event',
        name: 'add_event',
        builder: (context, state) => const AddEventScreen(),
      ),
      GoRoute(
        path: '/monthly_calendar',
        name: 'monthly_calendar',
        builder: (context, state) => const MonthlyCalendarScreen(),
      ),
      GoRoute(
        path: '/event_details',
        name: 'event_details',
        builder: (context, state) => const EventDetailsScreen(),
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
}
