import 'package:get_it/get_it.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;

import 'core/network/network_info.dart';
import 'core/firebase_service.dart';
import 'data/models/user_model.dart';
import 'data/models/student_profile_model.dart';
import 'data/models/skill_model.dart';
import 'data/models/opportunity_model.dart';
import 'data/models/application_model.dart';
import 'data/models/sync_queue_item_model.dart';
import 'data/datasources/local/user_local_datasource.dart';
import 'data/datasources/local_remote/profile_datasource.dart';
import 'data/datasources/local_remote/opportunity_datasource.dart';
import 'data/datasources/local_remote/sync_service.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/profile_repository.dart';
import 'domain/repositories/opportunity_repository.dart';
import 'domain/repositories/sync_repository.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/profile_repository_impl.dart';
import 'data/repositories/opportunity_repository_impl.dart';
import 'data/repositories/sync_repository_impl.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/bloc/profile/profile_bloc.dart';
import 'presentation/bloc/opportunities/opportunities_bloc.dart';
import 'presentation/bloc/sync/sync_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // External
  await Hive.initFlutter();

  // Register Hive adapters
  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(StudentProfileModelAdapter());
  Hive.registerAdapter(SkillModelAdapter());
  Hive.registerAdapter(OpportunityModelAdapter());
  Hive.registerAdapter(ApplicationModelAdapter());
  Hive.registerAdapter(SyncQueueItemModelAdapter());

  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => http.Client());

  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  await FirebaseService.instance.initialize();
  sl.registerLazySingleton(() => FirebaseService.instance);

  // Hive Boxes
  final userBox = await Hive.openBox<UserModel>('users');
  final profileBox = await Hive.openBox<StudentProfileModel>('profiles');
  final skillsBox = await Hive.openBox<SkillModel>('skills');
  final opportunitiesBox =
      await Hive.openBox<OpportunityModel>('opportunities');
  final applicationsBox = await Hive.openBox<ApplicationModel>('applications');
  final syncBox = await Hive.openBox<SyncQueueItemModel>('sync_queue');

  sl.registerLazySingleton<Box<UserModel>>(() => userBox);
  sl.registerLazySingleton<Box<StudentProfileModel>>(() => profileBox);
  sl.registerLazySingleton<Box<SkillModel>>(() => skillsBox);
  sl.registerLazySingleton<Box<OpportunityModel>>(() => opportunitiesBox);
  sl.registerLazySingleton<Box<ApplicationModel>>(() => applicationsBox);
  sl.registerLazySingleton<Box<SyncQueueItemModel>>(() => syncBox);

  // Data Sources - Local
  sl.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSourceImpl(sl<Box<UserModel>>()),
  );

  sl.registerLazySingleton<ProfileLocalDataSource>(
    () => ProfileLocalDataSourceImpl(
        sl<Box<StudentProfileModel>>(), sl<Box<SkillModel>>()),
  );

  sl.registerLazySingleton<OpportunityLocalDataSource>(
    () => OpportunityLocalDataSourceImpl(sl<Box<OpportunityModel>>()),
  );

  // Services
  sl.registerLazySingleton<SyncService>(() => SyncService(sl(), sl()));

  // Repositories - Use local data sources only (no Firebase)
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: null,
      firebaseAuth: null,
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: null,
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<OpportunityRepository>(
    () => OpportunityRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: null,
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<SyncRepository>(
    () => SyncRepositoryImpl(syncService: sl(), networkInfo: sl()),
  );

  // BLoCs
  sl.registerFactory(() => AuthBloc(authRepository: sl()));
  sl.registerFactory(() => ProfileBloc(profileRepository: sl()));
  sl.registerFactory(() => OpportunitiesBloc(opportunityRepository: sl()));
  sl.registerFactory(() => SyncBloc(syncRepository: sl(), networkInfo: sl()));
}
