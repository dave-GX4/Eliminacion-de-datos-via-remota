import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

import 'package:notification_firebase/feature/notification/data/datasource/notification_remote_data_source.dart';
import 'package:notification_firebase/feature/notification/data/repository/notification_repository_impl.dart';
import 'package:notification_firebase/feature/notification/domain/repository/notification_repository.dart';
import 'package:notification_firebase/feature/notification/domain/usecase/get_fcm_token_use_case.dart';
import 'package:notification_firebase/feature/notification/domain/usecase/initialize_fcm_listener_use_case.dart';
import 'package:notification_firebase/feature/notification/presentation/providers/notification_provider.dart';

import 'package:notification_firebase/feature/security/data/datasource/security_local_data_source.dart';
import 'package:notification_firebase/feature/security/data/repository/security_repository_impl.dart';
import 'package:notification_firebase/feature/security/domain/repository/user_repository.dart';
import 'package:notification_firebase/feature/security/domain/usecase/delete_all_data_use_case.dart';
import 'package:notification_firebase/feature/security/domain/usecase/get_user_data_usecase.dart';
import 'package:notification_firebase/feature/security/domain/usecase/save_user_data_usecase.dart';
import 'package:notification_firebase/feature/security/presentation/provider/security_provider.dart';

final sl = GetIt.instance;

void initServiceLocator(){

  // Providers
  sl.registerFactory(() => NotificationProvider(
    getUserDataUsecase: sl(),
    initializeFcmListenerUseCase: sl(),
    getFcmTokenUseCase: sl(),
  ));

  sl.registerFactory(() => SecurityProvider(
    saveUserData: sl(),
  ));

  // Use Cases (Casos de Uso)
  sl.registerLazySingleton(() => SaveUserDataUsecase(sl()));
  sl.registerLazySingleton(() => GetUserDataUsecase(sl()));
  sl.registerLazySingleton(() => DeleteAllDataUseCase(sl()));
  sl.registerLazySingleton(() => InitializeFcmListenerUseCase(sl()));
  sl.registerLazySingleton(() => GetFcmTokenUseCase(sl()));

  // Repositories (Repositorios)
  sl.registerLazySingleton<UserRepository>(
  () => SecurityRepositoryImpl(localDataSource: sl()),
);
sl.registerLazySingleton<NotificationRepository>( // <-- TIPO ABSTRACTO
  () => NotificationRepositoryImpl(remoteDataSource: sl(), deleteAllData: sl()),
);
  // Data Sources (Fuentes de Datos)
  sl.registerLazySingleton<SecurityLocalDataSource>(
    () => SecurityLocalDataSourceImpl(secureStorage: sl()),
  );
  sl.registerLazySingleton<NotificationRemoteDataSource>(
    () => NotificationRemoteDataSourceImpl(firebaseMessaging: sl()),
  );
  
  // CORE & EXTERNAL
  sl.registerLazySingleton(() => FlutterSecureStorage());
  sl.registerLazySingleton(() => FirebaseMessaging.instance);

}