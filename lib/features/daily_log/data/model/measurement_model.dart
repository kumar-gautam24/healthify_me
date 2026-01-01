import 'package:hive/hive.dart';

import 'package:healthify_me/core/constants/hive_boxes.dart';

/// Body measurement model - all fields optional
class MeasurementModel extends HiveObject {
  final String? id;
  final double? waistCm;
  final double? chestCm;
  final double? hipsCm;
  final double? armsCm;
  final double? thighsCm;
  final double? neckCm;
  final DateTime? date;
  final String? notes;

  MeasurementModel({
    this.id,
    this.waistCm,
    this.chestCm,
    this.hipsCm,
    this.armsCm,
    this.thighsCm,
    this.neckCm,
    this.date,
    this.notes,
  });

  bool get hasAnyMeasurement =>
      waistCm != null ||
      chestCm != null ||
      hipsCm != null ||
      armsCm != null ||
      thighsCm != null ||
      neckCm != null;
}

/// Hive TypeAdapter for MeasurementModel
class MeasurementModelAdapter extends TypeAdapter<MeasurementModel> {
  @override
  final int typeId = HiveBoxes.measurementTypeId;

  @override
  MeasurementModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MeasurementModel(
      id: fields[0] as String?,
      waistCm: fields[1] as double?,
      chestCm: fields[2] as double?,
      hipsCm: fields[3] as double?,
      armsCm: fields[4] as double?,
      thighsCm: fields[5] as double?,
      neckCm: fields[6] as double?,
      date: fields[7] as DateTime?,
      notes: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, MeasurementModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.waistCm)
      ..writeByte(2)
      ..write(obj.chestCm)
      ..writeByte(3)
      ..write(obj.hipsCm)
      ..writeByte(4)
      ..write(obj.armsCm)
      ..writeByte(5)
      ..write(obj.thighsCm)
      ..writeByte(6)
      ..write(obj.neckCm)
      ..writeByte(7)
      ..write(obj.date)
      ..writeByte(8)
      ..write(obj.notes);
  }
}
