import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';

import 'package:healthify_me/core/constants/food_categories.dart';
import 'package:healthify_me/core/constants/symptoms.dart';
import 'package:healthify_me/core/error/failures.dart';
import 'package:healthify_me/features/daily_log/data/datasource/daily_log_datasource.dart';
import 'package:healthify_me/features/daily_log/data/model/food_log_model.dart';
import 'package:healthify_me/features/daily_log/data/model/weight_log_model.dart';
import 'package:healthify_me/features/daily_log/data/model/measurement_model.dart';
import 'package:healthify_me/features/daily_log/data/model/daily_entry_model.dart';
import 'package:healthify_me/features/daily_log/domain/entity/food_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/weight_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/measurement_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/daily_entry_entity.dart';
import 'package:healthify_me/features/daily_log/domain/repository/i_daily_log_repository.dart';

class DailyLogRepositoryImpl implements IDailyLogRepository {
  final DailyLogDataSource _dataSource;
  final Uuid _uuid;

  DailyLogRepositoryImpl(this._dataSource, this._uuid);

  // Food logs
  @override
  Future<Either<Failure, FoodLogEntity>> saveFoodLog(
    FoodLogEntity entity,
  ) async {
    try {
      final model = FoodLogModel(
        id: entity.id ?? _uuid.v4(),
        foodName: entity.foodName,
        calories: entity.calories,
        proteinG: entity.proteinG,
        carbsG: entity.carbsG,
        fatG: entity.fatG,
        mealType: entity.mealType?.index,
        categories: entity.categories?.map((c) => c.index).toList(),
        timestamp: entity.timestamp ?? DateTime.now(),
        notes: entity.notes,
      );
      await _dataSource.saveFoodLog(model);
      return Right(_foodModelToEntity(model));
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to save food log: $e'));
    }
  }

  @override
  Future<Either<Failure, List<FoodLogEntity>>> getFoodLogs(
    DateTime date,
  ) async {
    try {
      final models = await _dataSource.getFoodLogs(date);
      return Right(models.map(_foodModelToEntity).toList());
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to get food logs: $e'));
    }
  }

  @override
  Future<Either<Failure, List<FoodLogEntity>>> getAllFoodLogs() async {
    try {
      final models = await _dataSource.getAllFoodLogs();
      return Right(models.map(_foodModelToEntity).toList());
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to get all food logs: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteFoodLog(String id) async {
    try {
      await _dataSource.deleteFoodLog(id);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to delete food log: $e'));
    }
  }

  // Weight logs
  @override
  Future<Either<Failure, WeightLogEntity>> saveWeightLog(
    WeightLogEntity entity,
  ) async {
    try {
      final model = WeightLogModel(
        id: entity.id ?? _uuid.v4(),
        weightKg: entity.weightKg,
        date: entity.date ?? DateTime.now(),
        notes: entity.notes,
      );
      await _dataSource.saveWeightLog(model);
      return Right(_weightModelToEntity(model));
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to save weight log: $e'));
    }
  }

  @override
  Future<Either<Failure, WeightLogEntity?>> getWeightLog(DateTime date) async {
    try {
      final model = await _dataSource.getWeightLog(date);
      return Right(model != null ? _weightModelToEntity(model) : null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to get weight log: $e'));
    }
  }

  @override
  Future<Either<Failure, List<WeightLogEntity>>> getWeightLogs({
    int limit = 30,
  }) async {
    try {
      final models = await _dataSource.getWeightLogs(limit: limit);
      return Right(models.map(_weightModelToEntity).toList());
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to get weight logs: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteWeightLog(String id) async {
    try {
      await _dataSource.deleteWeightLog(id);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to delete weight log: $e'));
    }
  }

  // Measurements
  @override
  Future<Either<Failure, MeasurementEntity>> saveMeasurement(
    MeasurementEntity entity,
  ) async {
    try {
      final model = MeasurementModel(
        id: entity.id ?? _uuid.v4(),
        waistCm: entity.waistCm,
        chestCm: entity.chestCm,
        hipsCm: entity.hipsCm,
        armsCm: entity.armsCm,
        thighsCm: entity.thighsCm,
        neckCm: entity.neckCm,
        date: entity.date ?? DateTime.now(),
        notes: entity.notes,
      );
      await _dataSource.saveMeasurement(model);
      return Right(_measurementModelToEntity(model));
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to save measurement: $e'));
    }
  }

  @override
  Future<Either<Failure, MeasurementEntity?>> getMeasurement(
    DateTime date,
  ) async {
    try {
      final model = await _dataSource.getMeasurement(date);
      return Right(model != null ? _measurementModelToEntity(model) : null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to get measurement: $e'));
    }
  }

  @override
  Future<Either<Failure, List<MeasurementEntity>>> getMeasurements({
    int limit = 30,
  }) async {
    try {
      final models = await _dataSource.getMeasurements(limit: limit);
      return Right(models.map(_measurementModelToEntity).toList());
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to get measurements: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMeasurement(String id) async {
    try {
      await _dataSource.deleteMeasurement(id);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to delete measurement: $e'));
    }
  }

  // Daily entries
  @override
  Future<Either<Failure, DailyEntryEntity>> saveDailyEntry(
    DailyEntryEntity entity,
  ) async {
    try {
      final model = DailyEntryModel(
        id: entity.id ?? _uuid.v4(),
        date: entity.date ?? DateTime.now(),
        sleepHours: entity.sleepHours,
        sleepQuality: entity.sleepQuality,
        sedentaryHours: entity.sedentaryHours,
        waterGlasses: entity.waterGlasses,
        steps: entity.steps,
        symptoms: entity.symptoms?.map((s) => s.index).toList(),
        mood: entity.mood,
        notes: entity.notes,
      );
      await _dataSource.saveDailyEntry(model);
      return Right(_dailyEntryModelToEntity(model));
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to save daily entry: $e'));
    }
  }

  @override
  Future<Either<Failure, DailyEntryEntity?>> getDailyEntry(
    DateTime date,
  ) async {
    try {
      final model = await _dataSource.getDailyEntry(date);
      return Right(model != null ? _dailyEntryModelToEntity(model) : null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to get daily entry: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteDailyEntry(String id) async {
    try {
      await _dataSource.deleteDailyEntry(id);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to delete daily entry: $e'));
    }
  }

  // Utility
  @override
  Future<Either<Failure, Set<DateTime>>> getDatesWithLogs() async {
    try {
      final dates = await _dataSource.getDatesWithLogs();
      return Right(dates);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to get dates: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> clearAllData() async {
    try {
      await _dataSource.clearAllData();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to clear data: $e'));
    }
  }

  // Converters
  FoodLogEntity _foodModelToEntity(FoodLogModel m) => FoodLogEntity(
    id: m.id,
    foodName: m.foodName,
    calories: m.calories,
    proteinG: m.proteinG,
    carbsG: m.carbsG,
    fatG: m.fatG,
    mealType: m.mealType != null ? MealType.values[m.mealType!] : null,
    categories: m.categories?.map((i) => FoodCategory.values[i]).toList(),
    timestamp: m.timestamp,
    notes: m.notes,
  );

  WeightLogEntity _weightModelToEntity(WeightLogModel m) => WeightLogEntity(
    id: m.id,
    weightKg: m.weightKg,
    date: m.date,
    notes: m.notes,
  );

  MeasurementEntity _measurementModelToEntity(MeasurementModel m) =>
      MeasurementEntity(
        id: m.id,
        waistCm: m.waistCm,
        chestCm: m.chestCm,
        hipsCm: m.hipsCm,
        armsCm: m.armsCm,
        thighsCm: m.thighsCm,
        neckCm: m.neckCm,
        date: m.date,
        notes: m.notes,
      );

  DailyEntryEntity _dailyEntryModelToEntity(DailyEntryModel m) =>
      DailyEntryEntity(
        id: m.id,
        date: m.date,
        sleepHours: m.sleepHours,
        sleepQuality: m.sleepQuality,
        sedentaryHours: m.sedentaryHours,
        waterGlasses: m.waterGlasses,
        steps: m.steps,
        symptoms: m.symptoms?.map((i) => Symptom.values[i]).toList(),
        mood: m.mood,
        notes: m.notes,
      );
}
