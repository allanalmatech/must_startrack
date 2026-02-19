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
import 'data/datasources/remote/user_remote_datasource.dart';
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
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => http.Client());

  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerLazySingleton(() => FirebaseService.instance);

  // Hive Boxes
  final userBox = await Hive.openBox<UserModel>('users');
  final profileBox = await Hive.openBox<StudentProfileModel>('profiles');
  final skillsBox = await Hive.openBox<SkillModel>('skills');
  final opportunitiesBox = await Hive.openBox<OpportunityModel>(
    'opportunities',
  );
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
    () => UserLocalDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<ProfileLocalDataSource>(
    () => ProfileLocalDataSourceImpl(sl(), sl()),
  );

  sl.registerLazySingleton<OpportunityLocalDataSource>(
    () => OpportunityLocalDataSourceImpl(sl()),
  );

  // Data Sources - Remote
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(FirebaseService.instance.firestore),
  );

  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(FirebaseService.instance.firestore),
  );

  sl.registerLazySingleton<OpportunityRemoteDataSource>(
    () => OpportunityRemoteDataSourceImpl(
      FirebaseService.instance.firestore,
      sl(),
      null, // Gemini API key - should be from environment/config
    ),
  );

  // Services
  sl.registerLazySingleton<SyncService>(() => SyncService(sl(), sl()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
      firebaseAuth: FirebaseService.instance.auth,
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<OpportunityRepository>(
    () => OpportunityRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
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
