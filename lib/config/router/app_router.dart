import 'package:go_router/go_router.dart';
import 'package:hello_app/presentations/progress/progress_screen.dart';
import 'package:hello_app/presentations/screens/home/home_screen.dart';

import '../../presentations/screens/buttons/buttons_screen.dart';
import '../../presentations/screens/cards/cards_screen.dart';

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
  ],
);

//! git commit -m "Proyecto inicial con la configuracion de GoRouter, Temas y Botones Iniciales"