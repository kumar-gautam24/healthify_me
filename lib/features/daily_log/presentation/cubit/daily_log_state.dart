import 'package:equatable/equatable.dart';

import 'package:healthify_me/features/daily_log/domain/entity/food_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/weight_log_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/measurement_entity.dart';
import 'package:healthify_me/features/daily_log/domain/entity/daily_entry_entity.dart';

abstract class DailyLogState extends Equatable {
  const DailyLogState();

  @override
  List<Object?> get props => [];
}

class DailyLogInitial extends DailyLogState {}

class DailyLogLoading extends DailyLogState {}

class DailyLogLoaded extends DailyLogState {
  final DateTime selectedDate;
  final List<FoodLogEntity> foodLogs;
  final WeightLogEntity? weightLog;
  final MeasurementEntity? measurement;
  final DailyEntryEntity? dailyEntry;
  final Set<DateTime> datesWithLogs;
  final DateTime displayedMonth;

  const DailyLogLoaded({
    required this.selectedDate,
    this.foodLogs = const [],
    this.weightLog,
    this.measurement,
    this.dailyEntry,
    this.datesWithLogs = const {},
    required this.displayedMonth,
  });

  @override
  List<Object?> get props => [
    selectedDate,
    foodLogs,
    weightLog,
    measurement,
    dailyEntry,
    datesWithLogs,
    displayedMonth,
  ];

  int get totalCalories =>
      foodLogs.fold(0, (sum, log) => sum + (log.calories ?? 0));

  double get totalProtein =>
      foodLogs.fold(0.0, (sum, log) => sum + (log.proteinG ?? 0));

  int get junkFoodCount => foodLogs.where((f) => f.isJunk).length;

  int get healthyFoodCount => foodLogs.where((f) => f.isHealthy).length;

  DailyLogLoaded copyWith({
    DateTime? selectedDate,
    List<FoodLogEntity>? foodLogs,
    WeightLogEntity? weightLog,
    MeasurementEntity? measurement,
    DailyEntryEntity? dailyEntry,
    Set<DateTime>? datesWithLogs,
    DateTime? displayedMonth,
    bool clearWeightLog = false,
    bool clearMeasurement = false,
    bool clearDailyEntry = false,
  }) {
    return DailyLogLoaded(
      selectedDate: selectedDate ?? this.selectedDate,
      foodLogs: foodLogs ?? this.foodLogs,
      weightLog: clearWeightLog ? null : (weightLog ?? this.weightLog),
      measurement: clearMeasurement ? null : (measurement ?? this.measurement),
      dailyEntry: clearDailyEntry ? null : (dailyEntry ?? this.dailyEntry),
      datesWithLogs: datesWithLogs ?? this.datesWithLogs,
      displayedMonth: displayedMonth ?? this.displayedMonth,
    );
  }
}

class DailyLogError extends DailyLogState {
  final String message;

  const DailyLogError(this.message);

  @override
  List<Object?> get props => [message];
}
