import 'package:go_router/go_router.dart';

import '../screens/coupons_screen.dart';
import '../screens/home_screen.dart';
import '../screens/letter_screen.dart';
import '../screens/lock_screen.dart';
import '../screens/memories_screen.dart';
import '../screens/music_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/result_screen.dart';
import '../screens/surprises_screen.dart';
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
        GoRoute(path: '/memories', builder: (_, __) => const MemoriesScreen()),
        GoRoute(path: '/letter', builder: (_, __) => const LetterScreen()),
        GoRoute(path: '/surprises', builder: (_, __) => const SurprisesScreen()),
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
