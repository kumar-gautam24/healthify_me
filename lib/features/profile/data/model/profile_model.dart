import 'package:hive/hive.dart';

import 'package:healthify_me/core/constants/hive_boxes.dart';

/// User profile model for local storage
class ProfileModel extends HiveObject {
  final String? id;
  final String? name;
  final int? age;
  final double? heightCm;
  final int? gender; // Gender enum index
  final double? currentWeight;
  final double? goalWeight;
  final int? dailyCalorieGoal;
  final int? dailyProteinGoal;
  final int? dailyWaterGoal;
  final int? activityLevel; // ActivityLevel enum index
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ProfileModel({
    this.id,
    this.name,
    this.age,
    this.heightCm,
    this.gender,
    this.currentWeight,
    this.goalWeight,
    this.dailyCalorieGoal,
    this.dailyProteinGoal,
    this.dailyWaterGoal,
    this.activityLevel,
    this.createdAt,
    this.updatedAt,
  });
}

/// Hive TypeAdapter for ProfileModel
class ProfileModelAdapter extends TypeAdapter<ProfileModel> {
  @override
  final int typeId = HiveBoxes.profileTypeId;

  @override
  ProfileModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProfileModel(
      id: fields[0] as String?,
      name: fields[1] as String?,
      age: _toInt(fields[2]),
      heightCm: _toDouble(fields[3]),
      gender: _toInt(fields[4]),
      currentWeight: _toDouble(fields[5]),
      goalWeight: _toDouble(fields[6]),
      dailyCalorieGoal: _toInt(fields[7]),
      dailyProteinGoal: _toInt(fields[8]),
      dailyWaterGoal: _toInt(fields[9]),
      activityLevel: _toInt(fields[10]),
      createdAt: fields[11] as DateTime?,
      updatedAt: fields[12] as DateTime?,
    );
  }

  // Handle type conversions gracefully for schema migrations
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
  void write(BinaryWriter writer, ProfileModel obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.age)
      ..writeByte(3)
      ..write(obj.heightCm)
      ..writeByte(4)
      ..write(obj.gender)
      ..writeByte(5)
      ..write(obj.currentWeight)
      ..writeByte(6)
      ..write(obj.goalWeight)
      ..writeByte(7)
      ..write(obj.dailyCalorieGoal)
      ..writeByte(8)
      ..write(obj.dailyProteinGoal)
      ..writeByte(9)
      ..write(obj.dailyWaterGoal)
      ..writeByte(10)
      ..write(obj.activityLevel)
      ..writeByte(11)
      ..write(obj.createdAt)
      ..writeByte(12)
      ..write(obj.updatedAt);
  }
}
