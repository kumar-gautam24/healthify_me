import 'package:hive/hive.dart';

import 'package:healthify_me/core/constants/hive_boxes.dart';

/// Daily entry model for non-food daily tracking
class DailyEntryModel extends HiveObject {
  final String? id;
  final DateTime? date;
  final double? sleepHours;
  final int? sleepQuality; // 1-5 scale
  final double? sedentaryHours;
  final int? waterGlasses;
  final int? steps;
  final List<int>? symptoms; // Symptom enum indices
  final int? mood; // 1-5 scale
  final String? notes;

  DailyEntryModel({
    this.id,
    this.date,
    this.sleepHours,
    this.sleepQuality,
    this.sedentaryHours,
    this.waterGlasses,
    this.steps,
    this.symptoms,
    this.mood,
    this.notes,
  });
}

/// Hive TypeAdapter for DailyEntryModel
class DailyEntryModelAdapter extends TypeAdapter<DailyEntryModel> {
  @override
  final int typeId = HiveBoxes.dailyEntryTypeId;

  @override
  DailyEntryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DailyEntryModel(
      id: fields[0] as String?,
      date: fields[1] as DateTime?,
      sleepHours: _toDouble(fields[2]),
      sleepQuality: _toInt(fields[3]),
      sedentaryHours: _toDouble(fields[4]),
      waterGlasses: _toInt(fields[5]),
      steps: _toInt(fields[9]),
      symptoms: (fields[6] as List?)?.cast<int>(),
      mood: _toInt(fields[7]),
      notes: fields[8] as String?,
    );
  }

  int? _toInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    return null;
  }

  double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return null;
  }

  @override
  void write(BinaryWriter writer, DailyEntryModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.sleepHours)
      ..writeByte(3)
      ..write(obj.sleepQuality)
      ..writeByte(4)
      ..write(obj.sedentaryHours)
      ..writeByte(5)
      ..write(obj.waterGlasses)
      ..writeByte(6)
      ..write(obj.symptoms)
      ..writeByte(7)
      ..write(obj.mood)
      ..writeByte(8)
      ..write(obj.notes)
      ..writeByte(9)
      ..write(obj.steps);
  }
}
