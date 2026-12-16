import 'package:go_router/go_router.dart';
import 'package:settla/features/auth/presentation/screen/login.dart';
import 'package:settla/features/auth/presentation/screen/sign_up.dart';

final GoRouter routers = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'signup',
      builder: (context, state) => SignUpScreen(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => LoginScreen(),
    ),
  ],
);
