import 'package:hive/hive.dart';

import 'package:healthify_me/features/daily_log/data/model/food_log_model.dart';
import 'package:healthify_me/features/daily_log/data/model/weight_log_model.dart';
import 'package:healthify_me/features/daily_log/data/model/measurement_model.dart';
import 'package:healthify_me/features/daily_log/data/model/daily_entry_model.dart';

/// Local datasource for all daily logs
abstract class DailyLogDataSource {
  // Food logs
  Future<void> saveFoodLog(FoodLogModel log);
  Future<List<FoodLogModel>> getFoodLogs(DateTime date);
  Future<List<FoodLogModel>> getAllFoodLogs();
  Future<void> deleteFoodLog(String id);

  // Weight logs
  Future<void> saveWeightLog(WeightLogModel log);
  Future<WeightLogModel?> getWeightLog(DateTime date);
  Future<List<WeightLogModel>> getWeightLogs({int limit = 30});
  Future<void> deleteWeightLog(String id);

  // Measurements
  Future<void> saveMeasurement(MeasurementModel measurement);
  Future<MeasurementModel?> getMeasurement(DateTime date);
  Future<List<MeasurementModel>> getMeasurements({int limit = 30});
  Future<void> deleteMeasurement(String id);

  // Daily entries
  Future<void> saveDailyEntry(DailyEntryModel entry);
  Future<DailyEntryModel?> getDailyEntry(DateTime date);
  Future<void> deleteDailyEntry(String id);

  // Utility
  Future<Set<DateTime>> getDatesWithLogs();
  Future<void> clearAllData();
}

class DailyLogDataSourceImpl implements DailyLogDataSource {
  final Box<FoodLogModel> _foodBox;
  final Box<WeightLogModel> _weightBox;
  final Box<MeasurementModel> _measurementBox;
  final Box<DailyEntryModel> _dailyEntryBox;

  DailyLogDataSourceImpl({
    required Box<FoodLogModel> foodBox,
    required Box<WeightLogModel> weightBox,
    required Box<MeasurementModel> measurementBox,
    required Box<DailyEntryModel> dailyEntryBox,
  }) : _foodBox = foodBox,
       _weightBox = weightBox,
       _measurementBox = measurementBox,
       _dailyEntryBox = dailyEntryBox;

  // Food logs implementation
  @override
  Future<void> saveFoodLog(FoodLogModel log) async {
    await _foodBox.put(log.id, log);
  }

  @override
  Future<List<FoodLogModel>> getFoodLogs(DateTime date) async {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));

    return _foodBox.values.where((log) {
      final ts = log.timestamp;
      if (ts == null) return false;
      return ts.isAfter(start.subtract(const Duration(seconds: 1))) &&
          ts.isBefore(end);
    }).toList()..sort(
      (a, b) => (a.timestamp ?? DateTime.now()).compareTo(
        b.timestamp ?? DateTime.now(),
      ),
    );
  }

  @override
  Future<List<FoodLogModel>> getAllFoodLogs() async {
    return _foodBox.values.toList()..sort(
      (a, b) => (b.timestamp ?? DateTime.now()).compareTo(
        a.timestamp ?? DateTime.now(),
      ),
    );
  }

  @override
  Future<void> deleteFoodLog(String id) async {
    await _foodBox.delete(id);
  }

  // Weight logs implementation
  @override
  Future<void> saveWeightLog(WeightLogModel log) async {
    await _weightBox.put(log.id, log);
  }

  @override
  Future<WeightLogModel?> getWeightLog(DateTime date) async {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));

    try {
      return _weightBox.values.firstWhere((log) {
        final d = log.date;
        if (d == null) return false;
        return d.isAfter(start.subtract(const Duration(seconds: 1))) &&
            d.isBefore(end);
      });
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<WeightLogModel>> getWeightLogs({int limit = 30}) async {
    final logs = _weightBox.values.toList()
      ..sort(
        (a, b) =>
            (b.date ?? DateTime.now()).compareTo(a.date ?? DateTime.now()),
      );
    return logs.take(limit).toList();
  }

  @override
  Future<void> deleteWeightLog(String id) async {
    await _weightBox.delete(id);
  }

  // Measurements implementation
  @override
  Future<void> saveMeasurement(MeasurementModel measurement) async {
    await _measurementBox.put(measurement.id, measurement);
  }

  @override
  Future<MeasurementModel?> getMeasurement(DateTime date) async {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));

    try {
      return _measurementBox.values.firstWhere((m) {
        final d = m.date;
        if (d == null) return false;
        return d.isAfter(start.subtract(const Duration(seconds: 1))) &&
            d.isBefore(end);
      });
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<MeasurementModel>> getMeasurements({int limit = 30}) async {
    final logs = _measurementBox.values.toList()
      ..sort(
        (a, b) =>
            (b.date ?? DateTime.now()).compareTo(a.date ?? DateTime.now()),
      );
    return logs.take(limit).toList();
  }

  @override
  Future<void> deleteMeasurement(String id) async {
    await _measurementBox.delete(id);
  }

  // Daily entries implementation
  @override
  Future<void> saveDailyEntry(DailyEntryModel entry) async {
    await _dailyEntryBox.put(entry.id, entry);
  }

  @override
  Future<DailyEntryModel?> getDailyEntry(DateTime date) async {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));

    try {
      return _dailyEntryBox.values.firstWhere((e) {
        final d = e.date;
        if (d == null) return false;
        return d.isAfter(start.subtract(const Duration(seconds: 1))) &&
            d.isBefore(end);
      });
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> deleteDailyEntry(String id) async {
    await _dailyEntryBox.delete(id);
  }

  // Utility implementation
  @override
  Future<Set<DateTime>> getDatesWithLogs() async {
    final dates = <DateTime>{};

    for (final log in _foodBox.values) {
      if (log.timestamp != null) {
        final d = log.timestamp!;
        dates.add(DateTime(d.year, d.month, d.day));
      }
    }

    for (final log in _weightBox.values) {
      if (log.date != null) {
        final d = log.date!;
        dates.add(DateTime(d.year, d.month, d.day));
      }
    }

    for (final log in _measurementBox.values) {
      if (log.date != null) {
        final d = log.date!;
        dates.add(DateTime(d.year, d.month, d.day));
      }
    }

    for (final entry in _dailyEntryBox.values) {
      if (entry.date != null) {
        final d = entry.date!;
        dates.add(DateTime(d.year, d.month, d.day));
      }
    }

    return dates;
  }

  @override
  Future<void> clearAllData() async {
    await _foodBox.clear();
    await _weightBox.clear();
    await _measurementBox.clear();
    await _dailyEntryBox.clear();
  }
}
