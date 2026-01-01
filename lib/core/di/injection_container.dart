import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

import 'package:healthify_me/features/profile/data/datasource/profile_datasource.dart';
import 'package:healthify_me/features/profile/data/model/profile_model.dart';
import 'package:healthify_me/features/profile/presentation/cubit/profile_cubit.dart';

import 'package:healthify_me/features/daily_log/data/datasource/daily_log_datasource.dart';
import 'package:healthify_me/features/daily_log/data/model/food_log_model.dart';
import 'package:healthify_me/features/daily_log/data/model/weight_log_model.dart';
import 'package:healthify_me/features/daily_log/data/model/measurement_model.dart';
import 'package:healthify_me/features/daily_log/data/model/daily_entry_model.dart';
import 'package:healthify_me/features/daily_log/data/repository/daily_log_repository_impl.dart';
import 'package:healthify_me/features/daily_log/domain/repository/i_daily_log_repository.dart';
import 'package:healthify_me/features/daily_log/presentation/cubit/daily_log_cubit.dart';

import 'package:healthify_me/features/dashboard/presentation/cubit/dashboard_cubit.dart';

import 'package:healthify_me/core/constants/hive_boxes.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // Core
  sl.registerLazySingleton<Uuid>(() => const Uuid());

  // Open Hive boxes
  final profileBox = await Hive.openBox<ProfileModel>(HiveBoxes.profile);
  final foodLogBox = await Hive.openBox<FoodLogModel>(HiveBoxes.foodLogs);
  final weightLogBox = await Hive.openBox<WeightLogModel>(HiveBoxes.weightLogs);
  final measurementBox = await Hive.openBox<MeasurementModel>(HiveBoxes.measurements);
  final dailyEntryBox = await Hive.openBox<DailyEntryModel>(HiveBoxes.dailyEntries);

  // Profile DataSource
  sl.registerLazySingleton<ProfileDataSource>(
    () => ProfileDataSourceImpl(profileBox),
  );

  // Daily Log DataSource
  sl.registerLazySingleton<DailyLogDataSource>(
    () => DailyLogDataSourceImpl(
      foodBox: foodLogBox,
      weightBox: weightLogBox,
      measurementBox: measurementBox,
      dailyEntryBox: dailyEntryBox,
    ),
  );

  // Repositories
  sl.registerLazySingleton<IDailyLogRepository>(
    () => DailyLogRepositoryImpl(sl<DailyLogDataSource>(), sl<Uuid>()),
  );

  // Cubits
  sl.registerFactory<ProfileCubit>(
    () => ProfileCubit(sl<ProfileDataSource>(), sl<Uuid>()),
  );

  sl.registerFactory<DailyLogCubit>(
    () => DailyLogCubit(sl<IDailyLogRepository>()),
  );

  sl.registerFactory<DashboardCubit>(
    () => DashboardCubit(sl<IDailyLogRepository>(), sl<ProfileDataSource>()),
  );
}
