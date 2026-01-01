import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:healthify_me/core/utils/date_utils.dart';
import 'package:healthify_me/features/daily_log/domain/entity/food_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/weight_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/measurement_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/daily_entry_entity.dart';
import 'package:healthify_me/features/daily_log/domain/repository/i_daily_log_repository.dart';
import 'package:healthify_me/features/daily_log/presentation/cubit/daily_log_state.dart';

class DailyLogCubit extends Cubit<DailyLogState> {
  final IDailyLogRepository _repository;

  DailyLogCubit(this._repository) : super(DailyLogInitial());

  Future<void> init() async {
    final now = DateTime.now();
    final today = AppDateUtils.startOfDay(now);

    emit(DailyLogLoading());

    final datesResult = await _repository.getDatesWithLogs();
    final dates = datesResult.fold((l) => <DateTime>{}, (r) => r);

    emit(
      DailyLogLoaded(
        selectedDate: today,
        displayedMonth: today,
        datesWithLogs: dates,
      ),
    );

    await loadDayData(today);
  }

  Future<void> selectDate(DateTime date) async {
    if (state is! DailyLogLoaded) return;

    final current = state as DailyLogLoaded;
    emit(current.copyWith(selectedDate: date));
    await loadDayData(date);
  }

  void changeMonth(DateTime month) {
    if (state is! DailyLogLoaded) return;

    final current = state as DailyLogLoaded;
    emit(current.copyWith(displayedMonth: month));
  }

  Future<void> loadDayData(DateTime date) async {
    if (state is! DailyLogLoaded) return;

    final current = state as DailyLogLoaded;
    final normalizedDate = AppDateUtils.startOfDay(date);

    // Load all data for the day in parallel
    final results = await Future.wait([
      _repository.getFoodLogs(normalizedDate),
      _repository.getWeightLog(normalizedDate),
      _repository.getMeasurement(normalizedDate),
      _repository.getDailyEntry(normalizedDate),
    ]);

    final foodLogs = results[0].fold(
      (l) => <FoodLogEntity>[],
      (r) => r as List<FoodLogEntity>,
    );

    final weightLog = results[1].fold(
      (l) => null,
      (r) => r as WeightLogEntity?,
    );

    final measurement = results[2].fold(
      (l) => null,
      (r) => r as MeasurementEntity?,
    );

    final dailyEntry = results[3].fold(
      (l) => null,
      (r) => r as DailyEntryEntity?,
    );

    emit(
      current.copyWith(
        selectedDate: normalizedDate,
        foodLogs: foodLogs,
        weightLog: weightLog,
        measurement: measurement,
        dailyEntry: dailyEntry,
        clearWeightLog: weightLog == null,
        clearMeasurement: measurement == null,
        clearDailyEntry: dailyEntry == null,
      ),
    );
  }

  Future<void> saveFoodLog(FoodLogEntity entity) async {
    final result = await _repository.saveFoodLog(entity);
    result.fold(
      (l) => emit(DailyLogError(l.message ?? 'Failed to save food log')),
      (r) async {
        await _refreshDatesWithLogs();
        if (state is DailyLogLoaded) {
          await loadDayData((state as DailyLogLoaded).selectedDate);
        }
      },
    );
  }

  Future<void> deleteFoodLog(String id) async {
    final result = await _repository.deleteFoodLog(id);
    result.fold(
      (l) => emit(DailyLogError(l.message ?? 'Failed to delete food log')),
      (r) async {
        await _refreshDatesWithLogs();
        if (state is DailyLogLoaded) {
          await loadDayData((state as DailyLogLoaded).selectedDate);
        }
      },
    );
  }

  Future<void> saveWeightLog(WeightLogEntity entity) async {
    final result = await _repository.saveWeightLog(entity);
    result.fold(
      (l) => emit(DailyLogError(l.message ?? 'Failed to save weight log')),
      (r) async {
        await _refreshDatesWithLogs();
        if (state is DailyLogLoaded) {
          await loadDayData((state as DailyLogLoaded).selectedDate);
        }
      },
    );
  }

  Future<void> saveMeasurement(MeasurementEntity entity) async {
    final result = await _repository.saveMeasurement(entity);
    result.fold(
      (l) => emit(DailyLogError(l.message ?? 'Failed to save measurement')),
      (r) async {
        await _refreshDatesWithLogs();
        if (state is DailyLogLoaded) {
          await loadDayData((state as DailyLogLoaded).selectedDate);
        }
      },
    );
  }

  Future<void> saveDailyEntry(DailyEntryEntity entity) async {
    final result = await _repository.saveDailyEntry(entity);
    result.fold(
      (l) => emit(DailyLogError(l.message ?? 'Failed to save daily entry')),
      (r) async {
        await _refreshDatesWithLogs();
        if (state is DailyLogLoaded) {
          await loadDayData((state as DailyLogLoaded).selectedDate);
        }
      },
    );
  }

  Future<void> _refreshDatesWithLogs() async {
    if (state is! DailyLogLoaded) return;

    final current = state as DailyLogLoaded;
    final datesResult = await _repository.getDatesWithLogs();
    final dates = datesResult.fold((l) => current.datesWithLogs, (r) => r);

    emit(current.copyWith(datesWithLogs: dates));
  }
}
