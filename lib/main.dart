import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:healthify_me/app/app.dart';
import 'package:healthify_me/core/constants/hive_boxes.dart';
import 'package:healthify_me/core/di/injection_container.dart';
import 'package:healthify_me/features/profile/data/model/profile_model.dart';
import 'package:healthify_me/features/daily_log/data/model/food_log_model.dart';
import 'package:healthify_me/features/daily_log/data/model/weight_log_model.dart';
import 'package:healthify_me/features/daily_log/data/model/measurement_model.dart';
import 'package:healthify_me/features/daily_log/data/model/daily_entry_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register adapters
  Hive.registerAdapter(ProfileModelAdapter());
  Hive.registerAdapter(FoodLogModelAdapter());
  Hive.registerAdapter(WeightLogModelAdapter());
  Hive.registerAdapter(MeasurementModelAdapter());
  Hive.registerAdapter(DailyEntryModelAdapter());

  // Initialize dependencies
  await initializeDependencies();

  // Check if profile exists
  final profileBox = Hive.box<ProfileModel>(HiveBoxes.profile);
  final hasProfile = profileBox.isNotEmpty;

  runApp(BioTrackerApp(hasProfile: hasProfile));
}
