import 'package:go_router/go_router.dart';
import 'package:hello_app/presentations/animated/animated_screen.dart';
import 'package:hello_app/presentations/progress/progress_screen.dart';
import 'package:hello_app/presentations/home/home_screen.dart';
import 'package:hello_app/presentations/riverpod/riverpod_screen.dart';
import 'package:hello_app/presentations/snackbar/snackbar_screen.dart';
import 'package:hello_app/presentations/themeChange/theme_changer_screen.dart';
import 'package:hello_app/presentations/tutorial/tutorial_screen.dart';

import '../../presentations/buttons/buttons_screen.dart';
import '../../presentations/cards/cards_screen.dart';

final appRouter = GoRouter(
  
  initialLocation: '/',
  
  routes: [
    GoRoute(
      path: '/',
      name: HomeScreen.name,
      builder: (context, state) => const HomeScreen(),
    ),

    GoRoute(
      path: '/buttons',
      name: ButtonsScreen.name,
      builder: (context, state) => const ButtonsScreen(),
    ),
    GoRoute(
      path: '/cards',
      name: CardsScreen.name,
      builder: (context, state) => const CardsScreen(),
    ),
    GoRoute(
      path: '/progress',
      name: ProgressScreen.name,
      builder: (context, state) => const ProgressScreen(),
    ),
    GoRoute(
      path: '/snackbar',
      name: SnackbarScreen.name,
      builder: (context, state) => const SnackbarScreen(),
    ),
    GoRoute(
      path: '/animated',
      name: AnimatedScreen.name,
      builder: (context, state) => const AnimatedScreen(),
    ),
    GoRoute(
      path: '/tutorial',
      name: TutorialScreen.name,
      builder: (context, state) => const TutorialScreen(),
    ),
    GoRoute(
      path: '/theme-changer',
      name: ThemeChangerScreen.name,
      builder: (context, state) => const ThemeChangerScreen(),
    ),
    GoRoute(
      path: '/riverpod',
      name: RiverpodScreen.name,
      builder: (context, state) => const RiverpodScreen(),
    ),
  ],
);

//! git commit -m "Proyecto inicial con la configuracion de GoRouter, Temas y Botones Iniciales"