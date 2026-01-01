import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:healthify_me/core/theme/app_colors.dart';
import 'package:healthify_me/core/theme/app_dimensions.dart';
import 'package:healthify_me/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:healthify_me/features/dashboard/presentation/cubit/dashboard_state.dart';
import 'package:healthify_me/features/dashboard/presentation/widgets/bmi_card.dart';
import 'package:healthify_me/features/dashboard/presentation/widgets/weight_chart.dart';
import 'package:healthify_me/features/dashboard/presentation/widgets/food_habits_chart.dart';
import 'package:healthify_me/features/dashboard/presentation/widgets/today_summary_card.dart';
import 'package:healthify_me/features/dashboard/presentation/widgets/alerts_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DashboardCubit>().loadDashboard();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          if (state is DashboardLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DashboardLoaded) {
            return _DashboardContent(state: state);
          }

          if (state is DashboardError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.error_outline, size: 48, color: AppColors.error),
                  const SizedBox(height: 16),
                  Text(state.message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<DashboardCubit>().refresh(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  final DashboardLoaded state;

  const _DashboardContent({required this.state});

  @override
  Widget build(BuildContext context) {
    final profile = state.profile;
    final greeting = _getGreeting();
    final name = profile?.name ?? 'there';

    return RefreshIndicator(
      onRefresh: () async {
        context.read<DashboardCubit>().refresh();
      },
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            automaticallyImplyLeading: false,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryLight],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '$greeting, $name! 👋',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          _getMotivationalText(),
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppDimensions.paddingMd),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                TodaySummaryCard(
                  calories: state.todayCalories,
                  calorieGoal: profile?.dailyCalorieGoal ?? 2000,
                  water: state.todayWater,
                  waterGoal: profile?.dailyWaterGoal ?? 8,
                  foodCount: state.todayFoodLogs.length,
                ),
                const SizedBox(height: 16),
                BMICard(
                  currentWeight: state.currentWeight,
                  heightCm: profile?.heightCm,
                  goalWeight: profile?.goalWeight,
                ),
                const SizedBox(height: 16),
                AlertsCard(
                  todayCalories: state.todayCalories,
                  calorieGoal: profile?.dailyCalorieGoal ?? 2000,
                  weightChange: state.weightChange,
                  todayFoodCount: state.todayFoodLogs.length,
                ),
                const SizedBox(height: 16),
                WeightChart(weightLogs: state.weightHistory),
                const SizedBox(height: 16),
                FoodHabitsChart(
                  junkCount: state.junkFoodCount,
                  healthyCount: state.healthyFoodCount,
                  otherCount:
                      state.totalFoodCount -
                      state.junkFoodCount -
                      state.healthyFoodCount,
                ),
                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _getMotivationalText() {
    if (state.isLosingWeight) {
      return "Great progress! Keep up the good work! 💪";
    }
    if (state.todayFoodLogs.isEmpty) {
      return "Don't forget to log your meals today!";
    }
    return "Let's make today count!";
  }
}
