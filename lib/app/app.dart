import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:healthify_me/app/app_router.dart';
import 'package:healthify_me/core/di/injection_container.dart';
import 'package:healthify_me/core/theme/app_theme.dart';
import 'package:healthify_me/features/profile/presentation/cubit/profile_cubit.dart';

class BioTrackerApp extends StatelessWidget {
  final bool hasProfile;

  const BioTrackerApp({super.key, required this.hasProfile});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ProfileCubit>()..loadProfile(),
      child: MaterialApp(
        title: 'BioTracker',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        onGenerateRoute: AppRouter.generateRoute,
        initialRoute: hasProfile ? AppRoutes.home : AppRoutes.profileSetup,
      ),
    );
  }
}
