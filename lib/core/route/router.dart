import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:teccod_task/core/dependency_injection.dart';
import 'package:teccod_task/core/route/routes_path.dart';
import 'package:teccod_task/src/pages/main/presentation/bloc/order_bloc.dart';
import 'package:teccod_task/src/pages/main/presentation/main_screen.dart';
import 'package:teccod_task/src/pages/splash/splash_screen.dart';

class AppRouter {
  AppRouter._();
  static final appRouter = GoRouter(
    initialLocation: RoutesPath.splash,

    routes: <GoRoute>[
      GoRoute(
        path: RoutesPath.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutesPath.main,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<OrderBloc>(),
          child: const MainScreen(),
        ),
      ),
    ],
  );
}
