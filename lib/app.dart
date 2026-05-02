import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/chapter_screen.dart';
import 'screens/bookmark_screen.dart';
import 'theme/app_theme.dart';

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (_, __) => const HomeScreen(),
    ),
    GoRoute(
      path: '/chapter/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return ChapterScreen(chapterId: id);
      },
    ),
    GoRoute(
      path: '/bookmarks',
      builder: (_, __) => const BookmarkScreen(),
    ),
  ],
);

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'QC2 Study Guide',
      theme: AppTheme.theme,
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}
