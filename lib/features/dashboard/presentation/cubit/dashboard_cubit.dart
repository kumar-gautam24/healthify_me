import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:healthify_me/core/utils/date_utils.dart';
import 'package:healthify_me/features/daily_log/domain/repository/i_daily_log_repository.dart';
import 'package:healthify_me/features/daily_log/domain/entity/food_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/weight_log_entity.dart';
import 'package:healthify_me/features/profile/data/datasource/profile_datasource.dart';
import 'package:healthify_me/features/profile/domain/entity/profile_entity.dart';
import 'package:healthify_me/core/constants/symptoms.dart';
import 'package:healthify_me/features/daily_log/domain/entity/daily_entry_entity.dart';
import 'package:healthify_me/features/dashboard/presentation/cubit/dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final IDailyLogRepository _logRepository;
  final ProfileDataSource _profileDataSource;

  DashboardCubit(this._logRepository, this._profileDataSource)
      : super(DashboardInitial());

  Future<void> loadDashboard() async {
    emit(DashboardLoading());

    try {
      // Load profile
      final profileModel = _profileDataSource.getProfile();
      ProfileEntity? profile;
      if (profileModel != null) {
        profile = ProfileEntity(
          id: profileModel.id,
          name: profileModel.name,
          age: profileModel.age,
          heightCm: profileModel.heightCm,
          gender: profileModel.gender != null
              ? Gender.values[profileModel.gender!]
              : null,
          currentWeight: profileModel.currentWeight,
          goalWeight: profileModel.goalWeight,
          dailyCalorieGoal: profileModel.dailyCalorieGoal,
          dailyProteinGoal: profileModel.dailyProteinGoal,
          dailyWaterGoal: profileModel.dailyWaterGoal,
          activityLevel: profileModel.activityLevel != null
              ? ActivityLevel.values[profileModel.activityLevel!]
              : null,
          createdAt: profileModel.createdAt,
          updatedAt: profileModel.updatedAt,
        );
      }

      // Load data in parallel
      final today = AppDateUtils.startOfDay(DateTime.now());
      final results = await Future.wait([
        _logRepository.getWeightLogs(limit: 30),
        _logRepository.getFoodLogs(today),
        _logRepository.getAllFoodLogs(),
        _logRepository.getDailyEntry(today),
      ]);

      final weightHistory = results[0].fold(
        (l) => <WeightLogEntity>[],
        (r) => r as List<WeightLogEntity>,
      );
      final todayFoodLogs = results[1].fold(
        (l) => <FoodLogEntity>[],
        (r) => r as List<FoodLogEntity>,
      );
      final allFoodLogs = results[2].fold(
        (l) => <FoodLogEntity>[],
        (r) => r as List<FoodLogEntity>,
      );
      final todayEntry = results[3].fold(
        (l) => null,
        (r) => r as DailyEntryEntity?,
      );

      final todayCalories = todayFoodLogs.fold<int>(
        0,
        (sum, log) => sum + (log.calories ?? 0),
      );

      emit(DashboardLoaded(
        profile: profile,
        weightHistory: weightHistory,
        todayFoodLogs: todayFoodLogs,
        allFoodLogs: allFoodLogs,
        todayCalories: todayCalories,
        todayWater: todayEntry?.waterGlasses ?? 0,
      ));
    } catch (e) {
      emit(DashboardError('Failed to load dashboard: $e'));
    }
  }

  void refresh() {
    loadDashboard();
  }
}
