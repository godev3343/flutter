// lib/core/router/app_router.dart
//
// go_router с redirect-гардом (порт AuthGate + OnboardingGate из веба):
//   loading              → /splash;
//   нет сессии           → /login (кроме auth-роутов);
//   есть, но !onboarded  → /onboarding;
//   онбордед на auth/splash → /.
// ShellRoute(AppShell) оборачивает таб-роуты; auth/onboarding/splash — вне шелла.
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/application/auth_controller.dart';
import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/onboarding_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/reset_password_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/verify_email_screen.dart';
import '../../features/achievements/presentation/achievements_screen.dart';
import '../../features/chat/presentation/chat_screen.dart';
import '../../features/chat/presentation/chats_screen.dart';
import '../../features/events/presentation/event_detail_screen.dart';
import '../../features/events/presentation/events_screen.dart';
import '../../features/feed/presentation/feed_screen.dart';
import '../../features/friends/presentation/friends_screen.dart';
import '../../features/friends/presentation/user_profile_screen.dart';
import '../../features/leaderboard/presentation/leaderboard_screen.dart';
import '../../features/map/presentation/map_screen.dart';
import '../../features/points/presentation/points_history_screen.dart';
import '../../features/profile/presentation/partner_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/profile/presentation/subscription_screen.dart';
import '../widgets/app_shell.dart';

const _authRoutes = <String>{
  '/login',
  '/register',
  '/verify-email',
  '/forgot-password',
  '/reset-password',
};

final goRouterProvider = Provider<GoRouter>((ref) {
  final refresh = _AuthRefreshListenable(ref);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);
      final loc = state.matchedLocation;
      final isAuthRoute = _authRoutes.contains(loc);

      // 1) Идёт восстановление сессии — держим на сплэше.
      if (auth is AuthLoading) {
        return loc == '/splash' ? null : '/splash';
      }

      // 2) Нет сессии — пускаем только на auth-роуты.
      if (auth is AuthUnauthenticated) {
        return isAuthRoute ? null : '/login';
      }

      // 3) Авторизован.
      final user = (auth as AuthAuthenticated).user;
      if (!user.isOnboarded) {
        return loc == '/onboarding' ? null : '/onboarding';
      }

      // 4) Авторизован и онбордед — уводим с auth/onboarding/splash на главную.
      if (isAuthRoute || loc == '/onboarding' || loc == '/splash') {
        return '/';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/register', builder: (_, _) => const RegisterScreen()),
      GoRoute(
        path: '/verify-email',
        builder: (_, state) => VerifyEmailScreen(
          email: state.uri.queryParameters['email'] ?? '',
        ),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (_, _) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/reset-password',
        builder: (_, state) => ResetPasswordScreen(
          token: state.uri.queryParameters['token'] ?? '',
        ),
      ),
      GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingScreen()),
      // Чаты — полноэкранные (вне таб-шелла, как мессенджер): список и тред.
      GoRoute(path: '/chats', builder: (_, _) => const ChatsScreen()),
      GoRoute(
        path: '/chats/:id',
        builder: (_, state) =>
            ChatScreen(conversationId: state.pathParameters['id']!),
      ),
      ShellRoute(
        builder: (_, _, child) => AppShell(child: child),
        routes: [
          GoRoute(path: '/', builder: (_, _) => const MapScreen()),
          GoRoute(path: '/feed', builder: (_, _) => const FeedScreen()),
          GoRoute(path: '/events', builder: (_, _) => const EventsScreen()),
          GoRoute(
            path: '/events/:id',
            builder: (_, state) =>
                EventDetailScreen(id: state.pathParameters['id']!),
          ),
          GoRoute(path: '/friends', builder: (_, _) => const FriendsScreen()),
          GoRoute(
            path: '/users/:id',
            builder: (_, state) =>
                UserProfileScreen(id: state.pathParameters['id']!),
          ),
          GoRoute(path: '/profile', builder: (_, _) => const ProfileScreen()),
          GoRoute(
            path: '/profile/achievements',
            builder: (_, _) => const AchievementsScreen(),
          ),
          GoRoute(
            path: '/profile/points',
            builder: (_, _) => const PointsHistoryScreen(),
          ),
          GoRoute(
            path: '/profile/partner',
            builder: (_, _) => const PartnerScreen(),
          ),
          GoRoute(
            path: '/profile/subscription',
            builder: (_, _) => const SubscriptionScreen(),
          ),
          GoRoute(
            path: '/leaderboard',
            builder: (_, _) => const LeaderboardScreen(),
          ),
        ],
      ),
    ],
  );
});

/// Мостик: уведомляет go_router о смене auth-состояния → пересчёт redirect.
class _AuthRefreshListenable extends ChangeNotifier {
  _AuthRefreshListenable(Ref ref) {
    _sub = ref.listen<AuthState>(
      authControllerProvider,
      (_, _) => notifyListeners(),
    );
  }

  late final ProviderSubscription<AuthState> _sub;

  @override
  void dispose() {
    _sub.close();
    super.dispose();
  }
}
