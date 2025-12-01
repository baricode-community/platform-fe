import 'package:go_router/go_router.dart';
import 'package:platform_fe/features/landing/presentation/pages/landing_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const LandingPage()),
      // Future routes will be added here
      // GoRoute(
      //   path: '/community',
      //   builder: (context, state) => const CommunityPage(),
      // ),
      // GoRoute(
      //   path: '/playground',
      //   builder: (context, state) => const PlaygroundPage(),
      // ),
      // GoRoute(
      //   path: '/hackathon',
      //   builder: (context, state) => const HackathonPage(),
      // ),
    ],
  );
}
