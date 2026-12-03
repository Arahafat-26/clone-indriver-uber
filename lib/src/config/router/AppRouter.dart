import 'package:flutter_app_uber/src/config/router/GoRouterRefreshNotifier.dart';
import 'package:flutter_app_uber/src/core/di/ProviderContainer.dart';
import 'package:flutter_app_uber/src/views/pages/admin/home/AdminHome.dart';
import 'package:flutter_app_uber/src/views/pages/auth/home/HomePage.dart';
import 'package:flutter_app_uber/src/views/pages/auth/login/LoginPage.dart';
import 'package:flutter_app_uber/src/views/pages/auth/register/RegisterPage.dart';
import 'package:flutter_app_uber/src/views/pages/client/home/ClientHome.dart';
import 'package:flutter_app_uber/src/views/pages/driver/home/DriverHome.dart';
import 'package:flutter_app_uber/src/views/pages/main/MainPage.dart';
import 'package:flutter_app_uber/src/views/pages/profile/info/ProfileInfoPage.dart';
import 'package:flutter_app_uber/src/views/pages/profile/update/ProfileUpdatePage.dart';
import 'package:flutter_app_uber/src/views/pages/roles/RolesPage.dart';
import 'package:flutter_app_uber/src/views/providers/AuthSessionProvider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final goRouterProvider = Provider<GoRouter>((ref){

  final refreshNotifier = GoRouterRefreshNotifier(ref);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: refreshNotifier,
    redirect: (context, state){
      final session = container.read(authSessionProvider);
      final isLogged = session != null;
      final path = state.uri.path;

      final publicRoutes = ['/', '/login', '/register'];

      if(!isLogged && !publicRoutes.contains(path)){
        return '/';
      }

      if(isLogged && (path == '/' || path == '/login')){
        return '/roles';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage()
        ),
        GoRoute(
        path: '/login',
        builder: (context, state) => const Loginpage()
        ),
        GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage()
        ),
        GoRoute(
        path: '/main',
        builder: (context, state) => const MainPage()
        ),
        GoRoute(
        path: '/roles',
        builder: (context, state) => const RolesPage()
        ),
        GoRoute(
        path: '/client/home',
        builder: (context, state) => const ClientHomePage()
        ),
        GoRoute(
        path: '/admin/home',
        builder: (context, state) => const AdminHomePage()
        ),
        GoRoute(
        path: '/driver/home',
        builder: (context, state) => const DriverHomePage()
        ),
        GoRoute(
        path: '/profile/info',
        builder: (context, state) => const ProfileInfoPage()
        ),
        GoRoute(
        path: '/profile/update',
        builder: (context, state) => const ProfileUpdatePage()
        ),        
    ]
  );
});

