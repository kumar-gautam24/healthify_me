import 'package:hive/hive.dart';

import 'package:healthify_me/core/constants/hive_boxes.dart';

/// Food log model for tracking meals
class FoodLogModel extends HiveObject {
  final String? id;
  final String? foodName;
  final int? calories;
  final double? proteinG;
  final double? carbsG;
  final double? fatG;
  final int? mealType; // MealType enum index
  final List<int>? categories; // FoodCategory enum indices
  final DateTime? timestamp;
  final String? notes;

  FoodLogModel({
    this.id,
    this.foodName,
    this.calories,
    this.proteinG,
    this.carbsG,
    this.fatG,
    this.mealType,
    this.categories,
    this.timestamp,
    this.notes,
  });
}

/// Hive TypeAdapter for FoodLogModel
class FoodLogModelAdapter extends TypeAdapter<FoodLogModel> {
  @override
  final int typeId = HiveBoxes.foodLogTypeId;

  @override
  FoodLogModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FoodLogModel(
      id: fields[0] as String?,
      foodName: fields[1] as String?,
      calories: fields[2] as int?,
      proteinG: fields[3] as double?,
      carbsG: fields[4] as double?,
      fatG: fields[5] as double?,
      mealType: fields[6] as int?,
      categories: (fields[7] as List?)?.cast<int>(),
      timestamp: fields[8] as DateTime?,
      notes: fields[9] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, FoodLogModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.foodName)
      ..writeByte(2)
      ..write(obj.calories)
      ..writeByte(3)
      ..write(obj.proteinG)
      ..writeByte(4)
      ..write(obj.carbsG)
      ..writeByte(5)
      ..write(obj.fatG)
      ..writeByte(6)
      ..write(obj.mealType)
      ..writeByte(7)
      ..write(obj.categories)
      ..writeByte(8)
      ..write(obj.timestamp)
      ..writeByte(9)
      ..write(obj.notes);
  }
}
