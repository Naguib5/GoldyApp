import 'package:flutter/material.dart';
import 'package:goldy/core/peresentaion/home_screen.dart';
import 'package:goldy/core/routing/app_routes.dart';
import 'package:goldy/features/gold/peresentation/screens/gold_screen.dart';
import 'package:goldy/features/silver/peresentation/screens/silver_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case AppRoutes.goldScreen:
        return MaterialPageRoute(builder: (_) => const GoldScreen());
      case AppRoutes.silverScreen:
        return MaterialPageRoute(builder: (_) => const SilverScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
