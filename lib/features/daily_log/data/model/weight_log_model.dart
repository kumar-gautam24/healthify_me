import 'package:hive/hive.dart';

import 'package:healthify_me/core/constants/hive_boxes.dart';

/// Weight log model for tracking body weight
class WeightLogModel extends HiveObject {
  final String? id;
  final double? weightKg;
  final DateTime? date;
  final String? notes;

  WeightLogModel({this.id, this.weightKg, this.date, this.notes});
}

/// Hive TypeAdapter for WeightLogModel
class WeightLogModelAdapter extends TypeAdapter<WeightLogModel> {
  @override
  final int typeId = HiveBoxes.weightLogTypeId;

  @override
  WeightLogModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WeightLogModel(
      id: fields[0] as String?,
      weightKg: fields[1] as double?,
      date: fields[2] as DateTime?,
      notes: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, WeightLogModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.weightKg)
      ..writeByte(2)
      ..write(obj.date)
      ..writeByte(3)
      ..write(obj.notes);
  }
}
