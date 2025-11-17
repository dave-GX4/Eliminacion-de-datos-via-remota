import 'package:notification_firebase/feature/notification/data/datasource/notification_remote_data_source.dart';
import 'package:notification_firebase/feature/notification/domain/repository/notification_repository.dart';
import 'package:notification_firebase/feature/security/domain/usecase/delete_all_data_use_case.dart';

class NotificationRepositoryImpl implements NotificationRepository{
  final NotificationRemoteDataSource remoteDataSource;

  final DeleteAllDataUseCase deleteAllData;

  NotificationRepositoryImpl({required this.remoteDataSource, required this.deleteAllData});

  @override
  Future<void> initialize() async{
    await remoteDataSource.initialize(deleteAllData);
  }

  @override
  Future<String?> getFcmToken() async{
    return await remoteDataSource.getFcmToken();
  }
}