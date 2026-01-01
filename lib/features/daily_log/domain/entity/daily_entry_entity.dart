import 'package:equatable/equatable.dart';

import 'package:healthify_me/core/constants/symptoms.dart';

/// Daily entry entity for domain layer
class DailyEntryEntity extends Equatable {
  final String? id;
  final DateTime? date;
  final double? sleepHours;
  final int? sleepQuality;
  final double? sedentaryHours;
  final int? waterGlasses;
  final int? steps;
  final List<Symptom>? symptoms;
  final int? mood;
  final String? notes;

  const DailyEntryEntity({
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

  @override
  List<Object?> get props => [id, date];

  bool get hasAnyData =>
      sleepHours != null ||
      sleepQuality != null ||
      sedentaryHours != null ||
      waterGlasses != null ||
      steps != null ||
      (symptoms?.isNotEmpty == true) ||
      mood != null;
}
