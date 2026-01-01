import 'package:dartz/dartz.dart';

import 'package:healthify_me/core/error/failures.dart';
import 'package:healthify_me/features/daily_log/domain/entity/food_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/weight_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/measurement_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/daily_entry_entity.dart';

/// Repository interface for daily logs
abstract class IDailyLogRepository {
  // Food logs
  Future<Either<Failure, FoodLogEntity>> saveFoodLog(FoodLogEntity entity);
  Future<Either<Failure, List<FoodLogEntity>>> getFoodLogs(DateTime date);
  Future<Either<Failure, List<FoodLogEntity>>> getAllFoodLogs();
  Future<Either<Failure, void>> deleteFoodLog(String id);

  // Weight logs
  Future<Either<Failure, WeightLogEntity>> saveWeightLog(
    WeightLogEntity entity,
  );
  Future<Either<Failure, WeightLogEntity?>> getWeightLog(DateTime date);
  Future<Either<Failure, List<WeightLogEntity>>> getWeightLogs({
    int limit = 30,
  });
  Future<Either<Failure, void>> deleteWeightLog(String id);

  // Measurements
  Future<Either<Failure, MeasurementEntity>> saveMeasurement(
    MeasurementEntity entity,
  );
  Future<Either<Failure, MeasurementEntity?>> getMeasurement(DateTime date);
  Future<Either<Failure, List<MeasurementEntity>>> getMeasurements({
    int limit = 30,
  });
  Future<Either<Failure, void>> deleteMeasurement(String id);

  // Daily entries
  Future<Either<Failure, DailyEntryEntity>> saveDailyEntry(
    DailyEntryEntity entity,
  );
  Future<Either<Failure, DailyEntryEntity?>> getDailyEntry(DateTime date);
  Future<Either<Failure, void>> deleteDailyEntry(String id);

  // Utility
  Future<Either<Failure, Set<DateTime>>> getDatesWithLogs();
  Future<Either<Failure, void>> clearAllData();
}
