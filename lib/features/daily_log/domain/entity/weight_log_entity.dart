import 'package:equatable/equatable.dart';

/// Weight log entity for domain layer
class WeightLogEntity extends Equatable {
  final String? id;
  final double? weightKg;
  final DateTime? date;
  final String? notes;

  const WeightLogEntity({this.id, this.weightKg, this.date, this.notes});

  @override
  List<Object?> get props => [id, weightKg, date];
}
