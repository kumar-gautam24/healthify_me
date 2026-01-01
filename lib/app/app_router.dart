import 'package:flutter/material.dart';

import 'package:healthify_me/app/home_shell.dart';
import 'package:healthify_me/features/profile/presentation/screens/profile_setup_screen.dart';

/// Route names
class AppRoutes {
  AppRoutes._();

  static const String profileSetup = '/profile-setup';
  static const String home = '/home';
}

/// Route generator
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeShell());
      case AppRoutes.profileSetup:
        return MaterialPageRoute(builder: (_) => const ProfileSetupScreen());
      default:
        return MaterialPageRoute(builder: (_) => const ProfileSetupScreen());
    }
  }
}
