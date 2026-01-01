import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import 'package:healthify_me/core/constants/symptoms.dart';
import 'package:healthify_me/features/profile/data/datasource/profile_datasource.dart';
import 'package:healthify_me/features/profile/data/model/profile_model.dart';
import 'package:healthify_me/features/profile/domain/entity/profile_entity.dart';
import 'package:healthify_me/features/profile/presentation/cubit/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileDataSource _dataSource;
  final Uuid _uuid;

  ProfileCubit(this._dataSource, this._uuid) : super(ProfileInitial());

  void loadProfile() {
    emit(ProfileLoading());

    if (!_dataSource.hasProfile()) {
      emit(ProfileNotSet());
      return;
    }

    final model = _dataSource.getProfile();
    if (model == null) {
      emit(ProfileNotSet());
      return;
    }

    emit(ProfileLoaded(_toEntity(model)));
  }

  Future<void> saveProfile(ProfileEntity entity) async {
    try {
      final model = ProfileModel(
        id: entity.id ?? _uuid.v4(),
        name: entity.name,
        age: entity.age,
        heightCm: entity.heightCm,
        gender: entity.gender?.index,
        currentWeight: entity.currentWeight,
        goalWeight: entity.goalWeight,
        dailyCalorieGoal: entity.dailyCalorieGoal,
        dailyProteinGoal: entity.dailyProteinGoal,
        dailyWaterGoal: entity.dailyWaterGoal,
        activityLevel: entity.activityLevel?.index,
        createdAt: entity.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _dataSource.saveProfile(model);
      emit(ProfileSaved());
      emit(ProfileLoaded(_toEntity(model)));
    } catch (e) {
      emit(ProfileError('Failed to save profile: $e'));
    }
  }

  Future<void> clearProfile() async {
    try {
      await _dataSource.clearProfile();
      emit(ProfileCleared());
      emit(ProfileNotSet());
    } catch (e) {
      emit(ProfileError('Failed to clear profile: $e'));
    }
  }

  ProfileEntity _toEntity(ProfileModel model) {
    return ProfileEntity(
      id: model.id,
      name: model.name,
      age: model.age,
      heightCm: model.heightCm,
      gender: model.gender != null ? Gender.values[model.gender!] : null,
      currentWeight: model.currentWeight,
      goalWeight: model.goalWeight,
      dailyCalorieGoal: model.dailyCalorieGoal,
      dailyProteinGoal: model.dailyProteinGoal,
      dailyWaterGoal: model.dailyWaterGoal,
      activityLevel: model.activityLevel != null
          ? ActivityLevel.values[model.activityLevel!]
          : null,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }
}
