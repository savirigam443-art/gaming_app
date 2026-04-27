import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/main_menu_screen.dart';
import 'screens/category_screen.dart';
import 'screens/quiz_screen.dart';
import 'models/category.dart';

class CyberQuizApp extends StatelessWidget {
  const CyberQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CyberQuiz',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/',
      onGenerateRoute: _generateRoute,
    );
  }

  Route<dynamic>? _generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return _pageRoute(const SplashScreen(), settings);

      case '/menu':
        return _pageRoute(const MainMenuScreen(), settings);

      case '/categories':
        return _pageRoute(const CategoryScreen(), settings);

      case '/quiz':
        final category = settings.arguments as QuizCategory;
        return _pageRoute(QuizScreen(category: category), settings);

      default:
        return _pageRoute(const MainMenuScreen(), settings);
    }
  }

  PageRoute _pageRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, animation, __) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.05, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 350),
    );
  }
}
