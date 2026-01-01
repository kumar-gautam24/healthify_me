import 'package:hive/hive.dart';

import 'package:healthify_me/features/profile/data/model/profile_model.dart';

/// Local datasource for user profile
abstract class ProfileDataSource {
  Future<void> saveProfile(ProfileModel profile);
  ProfileModel? getProfile();
  bool hasProfile();
  Future<void> clearProfile();
}

class ProfileDataSourceImpl implements ProfileDataSource {
  final Box<ProfileModel> _box;
  static const String _profileKey = 'user_profile';

  ProfileDataSourceImpl(this._box);

  @override
  Future<void> saveProfile(ProfileModel profile) async {
    await _box.put(_profileKey, profile);
  }

  @override
  ProfileModel? getProfile() {
    return _box.get(_profileKey);
  }

  @override
  bool hasProfile() {
    return _box.containsKey(_profileKey);
  }

  @override
  Future<void> clearProfile() async {
    await _box.clear();
  }
}
