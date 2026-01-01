import 'package:equatable/equatable.dart';

import 'package:healthify_me/core/constants/symptoms.dart';

/// Profile entity for domain layer
class ProfileEntity extends Equatable {
  final String? id;
  final String? name;
  final int? age;
  final double? heightCm;
  final Gender? gender;
  final double? currentWeight;
  final double? goalWeight;
  final int? dailyCalorieGoal;
  final int? dailyProteinGoal;
  final int? dailyWaterGoal;
  final ActivityLevel? activityLevel;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProfileEntity({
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

  @override
  List<Object?> get props => [id, name, dailyCalorieGoal];

  ProfileEntity copyWith({
    String? name,
    int? age,
    double? heightCm,
    Gender? gender,
    double? currentWeight,
    double? goalWeight,
    int? dailyCalorieGoal,
    int? dailyProteinGoal,
    int? dailyWaterGoal,
    ActivityLevel? activityLevel,
  }) {
    return ProfileEntity(
      id: id,
      name: name ?? this.name,
      age: age ?? this.age,
      heightCm: heightCm ?? this.heightCm,
      gender: gender ?? this.gender,
      currentWeight: currentWeight ?? this.currentWeight,
      goalWeight: goalWeight ?? this.goalWeight,
      dailyCalorieGoal: dailyCalorieGoal ?? this.dailyCalorieGoal,
      dailyProteinGoal: dailyProteinGoal ?? this.dailyProteinGoal,
      dailyWaterGoal: dailyWaterGoal ?? this.dailyWaterGoal,
      activityLevel: activityLevel ?? this.activityLevel,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
}
