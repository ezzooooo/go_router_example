import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_example/presentation/detail_detail_page.dart';
import 'package:go_router_example/presentation/detail_page.dart';
import 'package:go_router_example/presentation/home_page.dart';
import 'package:go_router_example/presentation/setting_page.dart';
import 'package:go_router_example/routes/app_routes.dart';
import 'package:go_router_example/widgets/app_bottom_navigation_bar.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);
final GlobalKey<NavigatorState> _bottomNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'bottomNavigation',
);

// GoRouter configuration
final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  redirect: (context, state) {
    print(state.fullPath);
    return null;
  },
  errorBuilder: (context, state) {
    return Scaffold(body: Center(child: Text('Error: ${state.error}')));
  },
  routes: [
    ShellRoute(
      navigatorKey: _bottomNavigatorKey,
      builder: (context, state, child) {
        return Scaffold(
          body: child,
          bottomNavigationBar: AppBottomNavigationBar(),
        );
      },
      routes: [
        GoRoute(
          parentNavigatorKey: _bottomNavigatorKey,
          path: AppRoutes.HomePage.path,
          name: AppRoutes.HomePage.name,
          pageBuilder: (context, state) => NoTransitionPage(child: HomePage()),
          routes: [
            GoRoute(
              parentNavigatorKey: _rootNavigatorKey,
              path: AppRoutes.DetailPage.path,
              name: AppRoutes.DetailPage.name,
              builder: (context, state) {
                return DetailPage(id: state.pathParameters['id'] ?? '0');
              },
              routes: [
                GoRoute(
                  parentNavigatorKey: _rootNavigatorKey,
                  path: AppRoutes.DetailDetailPage.path,
                  name: AppRoutes.DetailDetailPage.name,
                  builder: (context, state) {
                    return DetailDetailPage(
                      id: state.pathParameters['id2'] ?? '0',
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          parentNavigatorKey: _bottomNavigatorKey,
          path: AppRoutes.SettingPage.path,
          name: AppRoutes.SettingPage.name,
          pageBuilder: (context, state) => CustomTransitionPage(
            child: SettingPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: Offset(0, 1),
                      end: Offset(0, 0),
                    ).animate(animation),
                    child: child,
                  );
                },
          ),
        ),
      ],
    ),
  ],
);
