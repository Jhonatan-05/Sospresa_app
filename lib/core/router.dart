import 'package:go_router/go_router.dart';

import '../screens/coupons_screen.dart';
import '../screens/gallery_screen.dart';
import '../screens/home_screen.dart';
import '../screens/lock_screen.dart';
import '../screens/letter_screen.dart';
import '../screens/more_screen.dart';
import '../screens/music_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/result_screen.dart';
import '../screens/timeline_screen.dart';
import '../screens/welcome_screen.dart';
import '../widgets/main_shell.dart';
import 'store.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      redirect: (_, __) =>
          (store.accessCode.isEmpty || store.unlocked) ? '/welcome' : null,
      builder: (_, __) => const LockScreen(),
    ),
    GoRoute(path: '/welcome', builder: (_, __) => const WelcomeScreen()),
    ShellRoute(
      builder: (_, state, child) =>
          MainShell(location: state.uri.path, child: child),
      routes: [
        GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
        GoRoute(path: '/gallery', builder: (_, __) => const GalleryScreen()),
        GoRoute(path: '/letter', builder: (_, __) => const LetterScreen()),
        GoRoute(path: '/quiz', builder: (_, __) => const QuizIntroScreen()),
        GoRoute(path: '/more', builder: (_, __) => const MoreScreen()),
      ],
    ),
    GoRoute(path: '/music', builder: (_, __) => const MusicScreen()),
    GoRoute(path: '/quiz/play', builder: (_, __) => const QuizPlayScreen()),
    GoRoute(
      path: '/result',
      builder: (_, state) => ResultScreen(
        score: int.tryParse(state.uri.queryParameters['score'] ?? '') ?? 0,
        total: int.tryParse(state.uri.queryParameters['total'] ?? '') ?? 1,
      ),
    ),
    GoRoute(path: '/timeline', builder: (_, __) => const TimelineScreen()),
    GoRoute(path: '/coupons', builder: (_, __) => const CouponsScreen()),
  ],
);
