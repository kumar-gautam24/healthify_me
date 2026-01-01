import 'package:equatable/equatable.dart';

/// Body measurement entity for domain layer
class MeasurementEntity extends Equatable {
  final String? id;
  final double? waistCm;
  final double? chestCm;
  final double? hipsCm;
  final double? armsCm;
  final double? thighsCm;
  final double? neckCm;
  final DateTime? date;
  final String? notes;

  const MeasurementEntity({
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

  @override
  List<Object?> get props => [id, date];

  bool get hasAnyMeasurement =>
      waistCm != null ||
      chestCm != null ||
      hipsCm != null ||
      armsCm != null ||
      thighsCm != null ||
      neckCm != null;
}
