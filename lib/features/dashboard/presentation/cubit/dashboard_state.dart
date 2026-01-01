import 'package:equatable/equatable.dart';

import 'package:healthify_me/features/daily_log/domain/entity/food_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/weight_log_entity.dart';
import 'package:healthify_me/features/profile/domain/entity/profile_entity.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final ProfileEntity? profile;
  final List<WeightLogEntity> weightHistory;
  final List<FoodLogEntity> todayFoodLogs;
  final List<FoodLogEntity> allFoodLogs;
  final int todayCalories;
  final int todayWater;

  const DashboardLoaded({
    this.profile,
    this.weightHistory = const [],
    this.todayFoodLogs = const [],
    this.allFoodLogs = const [],
    this.todayCalories = 0,
    this.todayWater = 0,
  });

  @override
  List<Object?> get props => [
        profile,
        weightHistory,
        todayFoodLogs,
        allFoodLogs,
        todayCalories,
        todayWater,
      ];

  // Food habit analysis
  int get junkFoodCount => allFoodLogs.where((f) => f.isJunk).length;
  int get healthyFoodCount => allFoodLogs.where((f) => f.isHealthy).length;
  int get totalFoodCount => allFoodLogs.length;

  double get junkFoodPercentage =>
      totalFoodCount > 0 ? (junkFoodCount / totalFoodCount) * 100 : 0;

  double get healthyFoodPercentage =>
      totalFoodCount > 0 ? (healthyFoodCount / totalFoodCount) * 100 : 0;

  // Weight trend
  double? get currentWeight => weightHistory.isNotEmpty 
      ? weightHistory.first.weightKg 
      : profile?.currentWeight;

  double? get weightChange {
    if (weightHistory.length < 2) return null;
    final latest = weightHistory.first.weightKg;
    final oldest = weightHistory.last.weightKg;
    if (latest == null || oldest == null) return null;
    return latest - oldest;
  }

  bool get isLosingWeight => (weightChange ?? 0) < 0;
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError(this.message);

  @override
  List<Object?> get props => [message];
}

